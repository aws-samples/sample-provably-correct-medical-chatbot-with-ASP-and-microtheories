# Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
# SPDX-License-Identifier: MIT-0

import copy

import pytest

from aspmed import agent


class FakeClient:
    def __init__(self, *responses):
        self.responses = list(responses)
        self.calls = []

    def converse(self, **request):
        self.calls.append(copy.deepcopy(request))
        response = self.responses.pop(0)
        if isinstance(response, Exception):
            raise response
        return response


def response(content, *, tokens=1):
    return {
        "output": {"message": {"role": "assistant", "content": content}},
        "usage": {"inputTokens": tokens, "outputTokens": tokens},
    }


def tool_use(identifier, question="A focused sub-question", *, name=agent.TOOL_NAME):
    return {"toolUse": {
        "toolUseId": identifier,
        "name": name,
        "input": {"question": question},
    }}


def local_agent(monkeypatch):
    recorded = []
    monkeypatch.setattr(agent, "_record_bedrock", lambda *args, **kwargs: recorded.append(args))
    monkeypatch.setenv("ASPMED_ENV", "local")
    return recorded


def tool_answer(answer, theory):
    return {
        "answer": answer,
        "micro_theory": {"id": theory, "title": theory.title(), "similarity": 0.8},
        "tried": [{"id": theory, "answered": True}],
    }


def test_react_lets_the_model_choose_the_first_sub_question(monkeypatch):
    client = FakeClient(
        response([tool_use("tool-1", "Which therapies treat type 2 diabetes?")]),
        response([{"text": "Metformin treats type 2 diabetes."}]),
    )
    recorded = local_agent(monkeypatch)
    seen = []
    result_payload = tool_answer("Metformin treats type 2 diabetes.", "diabetes")

    result = agent.run_react(
        "Explain type 2 diabetes treatment and monitoring.",
        lambda question: seen.append(question) or result_payload,
        label="request",
        client=client,
        model="model",
    )

    assert seen == ["Which therapies treat type 2 diabetes?"]
    assert result.tool_result["agent_question"] == seen[0]
    assert result.tool_result["agent_turn"] == 1
    assert result.tool_results == [result.tool_result]
    assert result.final_response == "Metformin treats type 2 diabetes."
    assert result.steps == [
        {"action": f"Tool call 1: {seen[0]}", "status": "completed"},
        {"observation": "Tool call 1: answer found", "status": "completed"},
        {
            "action": "Finally: the agent combined all tool results into the answer",
            "status": "completed",
        },
    ]
    assert all(call["toolConfig"] == agent.TOOL_CONFIG for call in client.calls)
    assert "Use concise Markdown" in client.calls[0]["system"][0]["text"]
    observation = client.calls[1]["messages"][-1]["content"][0]["toolResult"]
    assert observation["content"][0]["json"]["sub_question"] == seen[0]
    assert len(recorded) == 2


def test_react_can_fan_out_and_derive_a_sub_sub_question(monkeypatch):
    questions = [
        "Which treatments are supported?",
        "Which monitoring is supported?",
        "How do the supported treatment and monitoring findings relate?",
    ]
    client = FakeClient(
        response([
            tool_use("tool-1", questions[0]),
            tool_use("tool-2", questions[1]),
        ]),
        response([tool_use("tool-3", questions[2])]),
        response([{"text": "Use treatment A with monitoring B."}]),
    )
    recorded = local_agent(monkeypatch)
    seen = []
    started = []
    emitted = []
    results = [
        tool_answer("Treatment A is supported.", "treatment"),
        tool_answer("Monitoring B is supported.", "monitoring"),
        tool_answer("Treatment A and monitoring B are complementary.", "coordination"),
    ]

    def use_tool(question):
        seen.append(question)
        return results[len(seen) - 1]

    result = agent.run_react(
        "What treatment and monitoring should be used?",
        use_tool,
        label="request",
        client=client,
        model="model",
        on_tool_start=lambda *args: started.append(args),
        on_tool_result=lambda *args: emitted.append(args),
    )
    assert seen == questions
    assert started == [
        (1, questions[0], 1),
        (2, questions[1], 1),
        (3, questions[2], 2),
    ]
    assert [item["agent_question"] for item in result.tool_results] == questions
    assert [item["agent_turn"] for item in result.tool_results] == [1, 1, 2]
    assert result.tool_result["micro_theory"]["id"] == "coordination"
    assert result.primary_tool_call == 3
    assert result.final_response == "Use treatment A with monitoring B."
    assert [step.get("action") for step in result.steps if "action" in step] == [
        f"Tool call 1: {questions[0]}",
        f"Tool call 2: {questions[1]}",
        f"Tool call 3: {questions[2]}",
        "Finally: the agent combined all tool results into the answer",
    ]
    assert [(call, question, turn) for call, question, _, turn in emitted] == [
        (1, questions[0], 1),
        (2, questions[1], 1),
        (3, questions[2], 2),
    ]
    assert [item[2]["agent_question"] for item in emitted] == questions
    assert all(call["toolConfig"] == agent.TOOL_CONFIG for call in client.calls)
    assert len(recorded) == 3


def test_react_fails_closed_if_the_model_finishes_without_searching(monkeypatch):
    local_agent(monkeypatch)
    client = FakeClient(response([{"text": "I can answer directly."}]))
    with pytest.raises(agent.AgentUnavailable, match="without searching"):
        agent.run_react("Question?", lambda _: {}, label="request", client=client, model="model")


def test_react_rejects_an_unpermitted_tool(monkeypatch):
    local_agent(monkeypatch)
    client = FakeClient(response([tool_use("tool-1", name="other_tool")]))
    with pytest.raises(agent.AgentUnavailable, match="unpermitted tool"):
        agent.run_react("Question?", lambda _: {}, label="request", client=client, model="model")


@pytest.mark.parametrize("tool_input", [None, {}, {"question": ""}, {"question": "x" * 501}])
def test_react_rejects_invalid_sub_questions(monkeypatch, tool_input):
    local_agent(monkeypatch)
    client = FakeClient(response([{"toolUse": {
        "toolUseId": "tool-1",
        "name": agent.TOOL_NAME,
        "input": tool_input,
    }}]))
    with pytest.raises(agent.AgentUnavailable, match="valid input|valid sub-question|empty or too long"):
        agent.run_react("Question?", lambda _: {}, label="request", client=client, model="model")


def test_react_rejects_a_reused_tool_use_id(monkeypatch):
    local_agent(monkeypatch)
    client = FakeClient(
        response([tool_use("tool-1", "First sub-question")]),
        response([tool_use("tool-1", "Second sub-question")]),
    )
    with pytest.raises(agent.AgentUnavailable, match="unique valid identifier"):
        agent.run_react("Question?", lambda _: {"tried": []}, label="request", client=client, model="model")


def test_react_turns_bedrock_errors_into_agent_unavailable(monkeypatch):
    monkeypatch.setenv("ASPMED_ENV", "local")
    client = FakeClient(RuntimeError("network"))
    with pytest.raises(agent.AgentUnavailable, match="Converse failed"):
        agent.run_react("Question?", lambda _: {}, label="request", client=client, model="model")


def test_react_stops_at_the_operational_deadline(monkeypatch):
    local_agent(monkeypatch)
    ticks = iter([0.0, 51.0])
    monkeypatch.setattr(agent.time, "monotonic", lambda: next(ticks))
    with pytest.raises(agent.AgentUnavailable, match="request deadline"):
        agent.run_react(
            "Question?", lambda _: {}, label="request", client=FakeClient(), model="model",
            deadline_seconds=50,
        )
