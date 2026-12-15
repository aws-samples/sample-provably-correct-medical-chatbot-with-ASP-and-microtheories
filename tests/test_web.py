import json

import pytest

pytest.importorskip("fastapi")
pytest.importorskip("httpx")

from fastapi.testclient import TestClient

from aspmed import query
from aspmed.agent import AgentUnavailable, ReactResult
from aspmed.kiro import KiroResult
from aspmed.web import app as web
from aspmed.web import security as web_security

PROGRAM = """% s0: Metformin treats type 2 diabetes.
treats(metformin,type_2_diabetes).
% s1: Insulin may treat it too.
{ treats(insulin,type_2_diabetes) }.
"""


@pytest.fixture
def client(monkeypatch, tmp_path):
    asp, qa, sentences = tmp_path / "asp", tmp_path / "qa", tmp_path / "sentences"
    asp.mkdir()
    qa.mkdir()
    sentences.mkdir()
    (asp / "diabetes.lp").write_text(PROGRAM)
    (asp / "diabetes.build.json").write_text(json.dumps({
        "costs": {"kiro_credits": 2.5, "kiro_usd": 0.1,
                  "bedrock_input_tokens": 10, "bedrock_output_tokens": 2,
                  "bedrock_estimated_usd": 0.00002}}))
    (asp / "diabetes.quality.json").write_text(json.dumps({
        "questions_generated": 2, "statements_rejected": 0, "quantity_findings": 1,
        "answer_evaluation": {"questions": 2, "correct": 1, "incorrect": 1,
                              "no_answer": 0, "accuracy": 0.5},
        "yesno_evaluation": None, "faithfulness": {"claim_coverage": 0.8,
        "statement_soundness": 0.9}, "note": "Not held out."}))
    (asp / "diabetes.v3.lp").write_text("old(build).\n")          # a kept build: not a tab
    (asp / "hypertension.lp").write_text("% s0: Salt raises it.\nraises(salt,blood_pressure).\n")
    (qa / "diabetes.jsonl").write_text("\n".join([
        json.dumps({"sid": 0, "question": "What treats type 2 diabetes?"}),
        json.dumps({"sid": 1, "question": "Might insulin treat it too?"}),
    ]) + "\n")
    (sentences / "diabetes.decontext.jsonl").write_text("\n".join([
        json.dumps({"sid": 0, "original": "Metformin treats it.",
                    "text": "Metformin treats type 2 diabetes.", "status": "decontextualized"}),
        json.dumps({"sid": 1, "original": "Insulin may too.",
                    "text": "Insulin may treat type 2 diabetes too.", "status": "decontextualized"}),
        json.dumps({"sid": 2, "original": "Nothing more was encoded.",
                    "text": "Nothing more was encoded.", "status": "unchanged"}),
    ]) + "\n")
    monkeypatch.setenv("ASPMED_ASP_DIR", str(asp))
    monkeypatch.setenv("ASPMED_QA_DIR", str(qa))
    monkeypatch.setenv("ASPMED_SENTENCES_DIR", str(sentences))
    monkeypatch.setenv("ASPMED_PAGE_CATALOG", str(tmp_path / "no-catalog.json"))
    monkeypatch.setenv("ASPMED_AUTH_DISABLED", "1")
    monkeypatch.setenv("ASPMED_ENV", "local")
    monkeypatch.setenv("ASPMED_EMBEDDINGS_DISABLED", "1")
    monkeypatch.setattr(web, "bedrock_totals", lambda **kw: {
        "input_tokens": 100, "output_tokens": 20, "estimated_usd": 0.0002})
    return TestClient(web.app)


def _llm(monkeypatch, *replies):
    prompts, queue = [], list(replies)

    def fake(prompt, cwd, *, label):
        prompts.append(prompt)
        return KiroResult(text=queue.pop(0), credits=0.0, ok=True)

    monkeypatch.setattr(query, "complete", fake)
    return prompts


def test_model_cost_includes_kiro_bedrock_and_total(monkeypatch):
    monkeypatch.setattr(web, "bedrock_totals", lambda **kwargs: {
        "input_tokens": 100, "output_tokens": 20, "estimated_usd": 0.002,
    })
    monkeypatch.setattr(web, "ledger_total_for", lambda marker: 0.25)
    monkeypatch.setattr(web.time, "perf_counter", lambda: 12.5)

    cost = web.model_cost("request-tool-1", 10.0)

    assert cost == {
        "wall_seconds": 2.5,
        "kiro_credits": 0.25,
        "kiro_usd": 0.01,
        "bedrock_input_tokens": 100,
        "bedrock_output_tokens": 20,
        "bedrock_estimated_usd": 0.002,
        "total_estimated_usd": 0.012,
    }


def test_agentic_tool_records_cost_for_each_tool_call(monkeypatch, tmp_path):
    calls = []

    def fake_route(question, request_id, work, *, label_prefix):
        calls.append((question, request_id, label_prefix))
        return {"answer": question, "tried": []}

    monkeypatch.setattr(web, "route_question", fake_route)
    monkeypatch.setattr(web, "model_cost", lambda marker, started: {"marker": marker})
    tool = web._agentic_tool("request", tmp_path)

    first = tool("first question")
    second = tool("second question")
    for index in range(3, 11):
        tool(f"question {index}")

    assert calls[:2] == [
        ("first question", "request-tool-0001", "agentic-tool"),
        ("second question", "request-tool-0002", "agentic-tool"),
    ]
    assert calls[-1][1] == "request-tool-0010"
    assert first["cost"] == {"marker": "request-tool-0001"}
    assert second["cost"] == {"marker": "request-tool-0002"}


def test_each_theory_file_is_a_tab_and_kept_builds_are_not(client):
    listed = client.get("/api/theories").json()
    assert [o["id"] for o in listed] == ["diabetes", "hypertension"]
    assert listed[0] == {"id": "diabetes", "title": "Diabetes", "sentences": 2, "statements": 2,
                         "predicates": 1, "mortality_rank": None, "mortality_cause": None,
                         "questions": ["What treats type 2 diabetes?",
                                                         "Might insulin treat it too?"]}
    assert listed[1]["questions"] == []


def test_theory_statistics_sum_recorded_build_costs(client):
    body = client.get("/api/statistics").json()
    assert body == {"theories": 2, "costs_recorded": 1, "mean_build_usd": 0.10002,
                    "stddev_build_usd": 0.0, "total_build_usd": 0.10002}


def test_the_theory_view_gives_each_sentence_with_its_statements(client):
    body = client.get("/api/theories/diabetes").json()
    assert body["sentences"][1] == {"sid": 1, "text": "Insulin may treat type 2 diabetes too.",
                                    "statements": ["{ treats(insulin,type_2_diabetes) }."]}
    assert body["sentences"][2] == {"sid": 2, "text": "Nothing more was encoded.",
                                    "statements": []}
    assert body["build"]["costs"]["kiro_credits"] == 2.5
    assert body["quality"]["answer_evaluation"]["correct"] == 1
    assert client.get("/api/theories/unknown").status_code == 404
    assert client.get("/api/theories/diabetes.v3").status_code == 404


def test_the_source_document_pairs_original_and_decontextualized_sentences(client):
    body = client.get("/api/theories/diabetes/source").json()
    assert body["sentences"] == [
        {"sid": 0, "original": "Metformin treats it.",
         "decontextualized": "Metformin treats type 2 diabetes."},
        {"sid": 1, "original": "Insulin may too.",
         "decontextualized": "Insulin may treat type 2 diabetes too."},
        {"sid": 2, "original": "Nothing more was encoded.",
         "decontextualized": "Nothing more was encoded."},
    ]
    assert client.get("/api/theories/hypertension/source").status_code == 404
    assert client.get("/api/theories/unknown/source").status_code == 404


def test_an_answer_comes_with_the_question_and_the_answer_in_clingo(client, monkeypatch):
    prompts = _llm(monkeypatch, "ans(D) :- treats(D,type_2_diabetes).", "Metformin treats type 2 diabetes.")
    body = client.post("/api/theories/diabetes/ask", json={"question": " What treats type 2 diabetes? "}).json()
    assert body["answer"] == "Metformin treats type 2 diabetes."
    assert body["medical_disclaimer"] == web.MEDICAL_DISCLAIMER
    assert body["query"] == "ans(D) :- treats(D,type_2_diabetes)."          # the question in clingo
    assert body["answer_atoms"] == [{"atom": "ans(metformin).", "certain": True}]  # the answer in clingo
    assert [(s["atom"], s["certain"]) for s in body["support"]] == [
        ("treats(insulin,type_2_diabetes)", False), ("treats(metformin,type_2_diabetes)", True)]
    assert body["support"][1]["statements"][0]["sentence"] == "Metformin treats type 2 diabetes."
    assert body["error"] is None and not body["retried"]
    assert body["cost"]["wall_seconds"] >= 0
    assert body["cost"]["bedrock_estimated_usd"] == 0.0002
    assert body["cost"]["total_estimated_usd"] == 0.0002
    # The query writer saw this theory, and only this one.
    assert "treats(metformin,type_2_diabetes)." in prompts[0] and "raises(salt" not in prompts[0]


def test_simple_chat_tries_micro_theories_in_similarity_order(client, monkeypatch):
    class Index:
        def rank(self, question, label):
            assert question == "What treats type 2 diabetes?"
            assert label.startswith("embed-question-")
            return [("hypertension", 0.8), ("diabetes", 0.7)]

    monkeypatch.setattr(web.state, "embeddings", Index())
    _llm(
        monkeypatch,
        "ans(X) :- raises(blood_pressure,X).",             # valid, but no Hypertension answer
        "ans(D) :- treats(D,type_2_diabetes).",            # Diabetes answers
        "Metformin treats type 2 diabetes.",               # verbalize
    )
    body = client.post("/api/ask", json={"question": "What treats type 2 diabetes?"}).json()
    assert body["answer"] == "Metformin treats type 2 diabetes."
    assert body["medical_disclaimer"] == web.MEDICAL_DISCLAIMER
    assert body["micro_theory"] == {"id": "diabetes", "title": "Diabetes", "similarity": 0.7}
    assert body["tried"] == [
        {"id": "hypertension", "title": "Hypertension", "similarity": 0.8, "answered": False},
        {"id": "diabetes", "title": "Diabetes", "similarity": 0.7, "answered": True},
    ]
    assert body["answer_atoms"] == [{"atom": "ans(metformin).", "certain": True}]
    assert body["cost"]["wall_seconds"] >= 0


def test_agentic_chat_runs_one_react_tool_cycle(client, monkeypatch):
    class Index:
        def rank(self, question, label):
            assert question == "What treats type 2 diabetes?"
            assert label.startswith("embed-question-")
            return [("diabetes", 0.9)]

    def fake_react(question, tool, *, label):
        assert label.startswith("agentic-")
        payload = tool(question)
        payload["agent_question"] = question
        payload["agent_turn"] = 1
        return ReactResult(
            tool_result=payload,
            tool_results=[payload],
            steps=[
                {"action": f"Tool call 1: {question}", "status": "completed"},
                {"observation": "Tool call 1: answer found", "status": "completed"},
                {
                    "action": "Finally: the agent combined all tool results into the answer",
                    "status": "completed",
                },
            ],
            final_response="Synthesized: Metformin treats type 2 diabetes.",
        )

    monkeypatch.setattr(web.state, "embeddings", Index())
    monkeypatch.setattr(web, "run_react", fake_react)
    _llm(
        monkeypatch,
        "ans(D) :- treats(D,type_2_diabetes).",
        "Metformin treats type 2 diabetes.",
    )
    body = client.post(
        "/api/agentic/ask", json={"question": "What treats type 2 diabetes?"}
    ).json()
    assert body["answer"] == "Synthesized: Metformin treats type 2 diabetes."
    assert body["agent_tool_results"][0]["answer"] == "Metformin treats type 2 diabetes."
    assert body["micro_theory"] == {
        "id": "diabetes", "title": "Diabetes", "similarity": 0.9,
    }
    assert body["agent_steps"][0]["action"] == (
        "Tool call 1: What treats type 2 diabetes?"
    )
    assert body["agent_steps"][-1] == {
        "action": "Finally: the agent combined all tool results into the answer",
        "status": "completed",
    }
    assert body["medical_disclaimer"] == web.MEDICAL_DISCLAIMER


def test_agentic_chat_returns_a_synthesis_of_every_tool_result(client, monkeypatch):
    first = {
        "question": "What should be done?",
        "answer": "Treatment A is supported.",
        "agent_question": "Which treatments are supported?",
        "agent_turn": 1,
        "medical_disclaimer": web.MEDICAL_DISCLAIMER,
        "query": "ans(treatment_a).",
        "answer_atoms": [{"atom": "ans(treatment_a).", "certain": True}],
        "support": [],
        "error": None,
        "retried": False,
        "micro_theory": {"id": "treatment", "title": "Treatment", "similarity": 0.9},
        "tried": [{"id": "treatment", "answered": True}],
    }
    second = {
        **first,
        "answer": "Monitoring B is supported.",
        "agent_question": "Which monitoring is supported?",
        "agent_turn": 2,
        "micro_theory": {"id": "monitoring", "title": "Monitoring", "similarity": 0.8},
        "tried": [{"id": "monitoring", "answered": True}],
    }
    monkeypatch.setattr(
        web,
        "run_react",
        lambda *args, **kwargs: ReactResult(
            tool_result=second,
            tool_results=[first, second],
            steps=[{
                "action": "Finally: the agent combined all tool results into the answer",
                "status": "completed",
            }],
            final_response="Use treatment A and monitoring B.",
            primary_tool_call=2,
        ),
    )

    body = client.post(
        "/api/agentic/ask", json={"question": "What should be done?"}
    ).json()

    assert body["answer"] == "Use treatment A and monitoring B."
    assert [item["answer"] for item in body["agent_tool_results"]] == [
        "Treatment A is supported.",
        "Monitoring B is supported.",
    ]
    assert [item["agent_question"] for item in body["agent_tool_results"]] == [
        "Which treatments are supported?",
        "Which monitoring is supported?",
    ]
    assert [item["agent_turn"] for item in body["agent_tool_results"]] == [1, 2]
    assert body["micro_theory"]["id"] == "monitoring"
    assert body["agent_primary_tool_call"] == 2


def test_agentic_stream_emits_each_tool_result_before_the_final_answer(client, monkeypatch):
    results = [
        {
            "question": "Which treatments are supported?",
            "answer": "Treatment A is supported.",
            "medical_disclaimer": web.MEDICAL_DISCLAIMER,
            "query": "ans(treatment_a).",
            "answer_atoms": [{"atom": "ans(treatment_a).", "certain": True}],
            "support": [], "error": None, "retried": False,
            "micro_theory": {"id": "treatment", "title": "Treatment", "similarity": 0.9},
            "tried": [{"id": "treatment", "answered": True}],
            "agent_question": "Which treatments are supported?", "agent_turn": 1,
        },
        {
            "question": "Which monitoring is supported?",
            "answer": "Monitoring B is supported.",
            "medical_disclaimer": web.MEDICAL_DISCLAIMER,
            "query": "ans(monitoring_b).",
            "answer_atoms": [{"atom": "ans(monitoring_b).", "certain": True}],
            "support": [], "error": None, "retried": False,
            "micro_theory": {"id": "monitoring", "title": "Monitoring", "similarity": 0.8},
            "tried": [{"id": "monitoring", "answered": True}],
            "agent_question": "Which monitoring is supported?", "agent_turn": 2,
        },
    ]

    def fake_react(question, tool, *, label, on_tool_start, on_tool_result):
        on_tool_start(1, results[0]["agent_question"], 1)
        on_tool_result(1, results[0]["agent_question"], results[0], 1)
        on_tool_start(2, results[1]["agent_question"], 2)
        on_tool_result(2, results[1]["agent_question"], results[1], 2)
        return ReactResult(
            tool_result=results[1], tool_results=results,
            steps=[{"action": "Finally: the agent combined all tool results into the answer",
                    "status": "completed"}],
            final_response="Use treatment A and monitoring B.", primary_tool_call=2,
        )

    monkeypatch.setattr(web, "run_react", fake_react)
    with client.stream(
        "POST", "/api/agentic/stream", json={"question": "What should be done?"}
    ) as response:
        events = [json.loads(line) for line in response.iter_lines() if line]

    assert response.status_code == 200
    assert response.headers["content-type"].startswith("application/x-ndjson")
    assert [event["type"] for event in events] == [
        "tool_start", "tool_result", "tool_start", "tool_result", "final",
    ]
    assert [event["tool_call"] for event in events[:4]] == [1, 1, 2, 2]
    assert events[0]["result"]["agent_question"] == "Which treatments are supported?"
    assert events[1]["result"]["answer"] == "Treatment A is supported."
    assert events[2]["result"]["agent_question"] == "Which monitoring is supported?"
    assert events[3]["result"]["answer"] == "Monitoring B is supported."
    assert events[4]["payload"]["answer"] == "Use treatment A and monitoring B."


def test_agentic_chat_fails_closed_when_the_react_loop_fails(client, monkeypatch):
    monkeypatch.setattr(
        web, "run_react", lambda *args, **kwargs: (_ for _ in ()).throw(
            AgentUnavailable("failed")
        ),
    )
    response = client.post("/api/agentic/ask", json={"question": "What?"})
    assert response.status_code == 503
    assert response.json()["detail"] == "agentic chat is unavailable"


def test_simple_chat_reports_when_embedding_router_is_unavailable(client, monkeypatch):
    monkeypatch.setattr(web.state, "embeddings", None)
    monkeypatch.setattr(web.state, "embedding_error", "no model access")
    response = client.post("/api/ask", json={"question": "What?"})
    assert response.status_code == 503
    assert response.json()["detail"] == "semantic router is unavailable"


def test_no_answer_and_a_rejected_query_are_said_without_a_second_llm_call(client, monkeypatch):
    prompts = _llm(monkeypatch, "ans(D) :- treats(D,insulin).")
    body = client.post("/api/theories/diabetes/ask", json={"question": "What does insulin get treated by?"}).json()
    assert body["answer"] == web.NO_ANSWER and body["answer_atoms"] == [] and body["support"] == []
    assert body["medical_disclaimer"] == web.MEDICAL_DISCLAIMER
    assert len(prompts) == 1
    prompts = _llm(monkeypatch, "ans(D) :- cures(D,x).", "ans(D) :- cures(D,x).")   # the retry fails too
    body = client.post("/api/theories/diabetes/ask", json={"question": "What cures it?"}).json()
    assert body["answer"] == web.NO_QUERY and body["error"] == "query unavailable"
    assert body["query"] == "" and body["retried"] and len(prompts) == 2


def test_questions_are_checked_and_the_api_needs_a_token(client, monkeypatch):
    assert client.post("/api/theories/diabetes/ask", json={"question": ""}).status_code == 422
    assert client.post("/api/theories/diabetes/ask", json={"question": "x" * 501}).status_code == 422
    assert client.post("/api/theories/unknown/ask", json={"question": "What?"}).status_code == 404
    monkeypatch.delenv("ASPMED_AUTH_DISABLED")
    assert client.get("/api/theories").status_code == 401
    assert client.get("/api/statistics").status_code == 401
    assert client.get("/api/theories/diabetes").status_code == 401
    assert client.get("/api/theories/diabetes/source").status_code == 401
    assert client.post("/api/theories/diabetes/ask", json={"question": "What?"}).status_code == 401
    assert client.post("/api/ask", json={"question": "What?"}).status_code == 401
    assert client.post("/api/agentic/ask", json={"question": "What?"}).status_code == 401
    assert client.post("/api/agentic/stream", json={"question": "What?"}).status_code == 401
    assert client.get("/healthz").json() == {"ok": True}                     # public
    assert client.get("/config.json").json() == {
        "region": None, "clientId": None, "hostedUiDomain": None, "redirectUri": None,
    }  # public
    page = client.get("/").text
    assert "A provably-correct medical knowledge demo based on Answer Set Programming and micro-theories" in page
    assert "A traceable medical knowledge demo based on Answer Set Programming (Clingo)" not in page
    assert 'id="loginButton"' in page and "code_challenge_method: \"S256\"" in page
    assert "/oauth2/authorize" in page and "/oauth2/token" in page
    assert "crypto.subtle.digest" in page and "aspmed-pkce-verifier" in page
    assert "USER_PASSWORD_AUTH" not in page and "InitiateAuth" not in page
    assert 'type="password"' not in page and 'id="loginForm"' not in page
    assert 'id="showSource"' in page and 'id="sourceDoc"' in page
    assert 'id="aboutOpen"' in page and 'id="aboutDialog"' in page
    assert 'About medical micro-theories in clingo' in page
    assert 'About medical theories in clingo' not in page
    assert 'orchestrate potentially thousands of topic-specific micro-theories' in page
    assert 'id: "uber", title: "Simple Chat"' in page
    assert 'id: "agentic", title: "Agentic Chat"' in page
    assert page.index('id: "agentic"') < page.index('id: "uber"')
    assert 'selectTab("agentic")' in page
    assert 'fetch("/api/agentic/stream"' in page
    assert 'event.type === "tool_start"' in page
    assert 'event.type === "tool_result"' in page
    assert 'id="statisticsOpen"' in page and 'id="statisticsDialog"' in page
    assert 'id="statisticsBody"' in page and 'id="uberStats"' not in page
    assert 'id="statisticsCopy"' in page and '>Copy to clipboard</button>' in page
    assert 'await copyToClipboard($("statisticsBody").textContent)' in page
    assert page.index('id="statisticsOpen"') < page.index('id="who"')
    assert '${statistics.theories} micro-theories, construction cost/micro-theory' in page
    assert 'Theory statistics: ${statistics.theories} theories, construction cost/theory' not in page
    assert 'className: "uber-tab"' in page and '.uber-wrap:not(.active) > .uber-tab' in page
    assert '.tab-wrap.active::before' in page and '.tab-wrap.active::after' in page
    assert '.uber-wrap.active > .uber-tab' in page and 'uber-tab[aria-selected=true]' not in page
    assert '.uber-tab::before' not in page and 'content:"✦"' not in page
    assert '.uber-wrap:not(.active) > .uber-tab { padding:5px 4px 5px 14px; border:0' in page
    assert 'className: "uber-info", textContent: "ⓘ"' in page
    assert 'About Simple Chat' in page
    assert 'About Agentic Chat' in page
    assert 'aria-controls", "metricInfoDialog"' in page
    assert 'topic-specific micro-theories (formal knowledge sources)' in page
    assert 'vector database--a meaning-based search index--to rank' in page
    assert 'Agentic Chat decomposes a question into smaller questions and combines the results' in page
    assert 'chooses its own sub-questions' in page
    assert 'can ask follow-up questions based on earlier searches' in page
    assert 'combined answer must use only facts in those search results' in page
    assert 'may stop early if a question takes too long' in page
    assert 'stops when one produces an answer' in page
    assert 'You do not need to choose one yourself' in page
    assert 'id="routedModeHint"' in page
    assert 'Need a more thorough answer? Try Agentic Chat' in page
    assert '$("routedModeHint").classList.toggle("hidden", !t.info.uber)' in page
    assert 'Agentic Chat breaks your question into smaller questions, searches for each and combines the results.' not in page
    assert '.uber-wrap.active { margin-right:10px; border-color:transparent; }' in page
    assert 'body { margin:0; min-height:100vh; min-height:100dvh; display:flex; flex-direction:column;' in page
    assert '#app { width:100%; min-height:100vh; min-height:100dvh; display:flex; flex-direction:column; }' in page
    assert 'main { width:100%; max-width:1200px; flex:1 1 auto; min-height:0; display:flex; flex-direction:column;' in page
    assert 'margin:0 auto; padding:8px 20px 24px;' in page
    assert '.bar { display:flex; gap:12px; align-items:center; flex-wrap:wrap; margin-bottom:6px; }' in page
    assert '#view-chat { flex:1 1 auto; min-height:0; display:flex; flex-direction:column; }' in page
    assert '#log { height:auto; min-height:240px; flex:1 1 auto;' in page
    assert 'form.ask { display:flex; flex:0 0 auto;' in page
    assert 'height:56vh' not in page
    assert 'className: "tab-close"' in page and 'className: "tab-add"' in page
    assert 'id="addTheoryDialog"' in page and 'function closeTab' in page
    assert 'showModal()' in page and 'Answer Set Programming' in page
    assert page.index('id="send"') < page.index('id="lucky"')
    assert 'requestSubmit($("send"))' in page
    assert 'width:min(calc(15vw + 2em),calc(150px + 2em))' in page and 'background-position:right 1em center' in page
    assert '<span class="hint">View:</span>' not in page
    assert 'id="facts"' not in page and 'id="theoryInfo"' in page
    assert 'Answer evaluation' in page and 'Statements supported' in page
    assert 'id="metricInfoDialog"' in page and 'Quantity findings to review' in page
    assert 'textContent: "View in theory"' in page
    assert '2023 global mortality rank' not in page
    assert ".switch button + button" in page
    assert 'className: "copy-bubble"' in page
    assert 'return [trace.bubble, answer.bubble]' in page
    assert '`## Question\\n${r.question}\\n## Answer\\n${r.answer}\\n`' in page
    assert '`## Question\\n${r.question}\\n## Answer\\n${r.answer}\\n## Safety notice' not in page
    assert 'className: "note warn", textContent: r.medical_disclaimer' in page
    assert "not medical advice" in page and "clinical decisions" in page
    assert 'Internal workings: how this answer was found' in page
    assert '${toolCallCount} tool ${toolCallCount === 1 ? "call" : "calls"}' in page
    assert ': "Internal workings"' in page
    assert 'className: "trace-details"' in page
    assert 'answerCostLines' in page and 'Time and cost' in page
    assert 'Total time and cost' in page
    assert 'kiro-cli:' in page and 'credits ($' in page
    assert 'Total model cost:' in page
    assert '.msg.trace { margin-left:10em' in page
    assert 'textContent: "Order of steps"' not in page
    assert 'Tool call ${index + 1} details' in page
    assert 'function toolCallDetailsMarkdown' in page
    assert '() => toolCallDetailsMarkdown(result, index)' in page
    assert '`## Tool call ${index + 1} details`' not in page
    assert 'The details below show each tool call' in page
    assert '!r.agent_tool_results?.length && r.agent_steps?.length' in page
    assert 'markPendingToolCallsFailed(liveToolCalls)' in page
    assert 'Tool call ${toolCall} did not finish' in page
    assert 'Clingo input' in page and 'Clingo output' in page
    assert 'textContent: "Answer:"' in page
    assert 'firstBlock?.tagName === "P"' in page
    assert 'firstBlock.prepend(label, document.createTextNode(" "))' in page
    assert 'agent-search-answer-line' not in page
    assert 'pending ? "Running..." : result.answer' in page
    assert 'Running Tool call' not in page
    assert '"agent-search pending"' in page
    assert 'onToolStart(event.result, event.tool_call)' in page
    assert 'The final answer combines all tool results.' in page
    assert 'without repeating its question and answer' in page
    assert 'none (this tool call found no answer)' in page
    assert 'Answer (combined from all tool calls)' not in page
    assert 'if (!r.agent_tool_results?.length)' in page
    assert 'agent may split it into several searches, so answers can take longer.' in page
    assert 'The agent is breaking the question into searches and deciding when it has enough results' not in page
    assert '$("send").textContent = "Working…"' in page
    assert '$("askForm").setAttribute("aria-busy", "true")' in page
    assert 'Something went wrong. Please try again.' in page
    assert '"Error: " + err.message' not in page
    assert 'function agentToolCallBubble' in page
    assert 'Agentic tool-call bubbles remain above Internal workings.' in page
    assert 'liveAgentTrace' not in page
    assert 'agent-search-timeline' not in page
    assert 'agent-tool-call-bubble' in page
    assert 'Tool question unavailable' in page
    assert 'Micro-theory:' in page
    assert 'Micro-theories checked' in page
    assert 'Question written by the agent' not in page
    assert 'Follow-up: the agent asked this after reading earlier results' not in page
    assert '.agent-search-meta' not in page
    assert 'className: "agent-search-question"' in page
    assert 'className: "agent-search-answer"' in page
    assert 'className: "agent-search-answer-label"' in page
    assert '${step.action || step.observation}: ${step.status}' not in page
    assert 'className: "msg bot trace status"' in page
    assert 'bubble("bot", "Writing a query' not in page
    assert 'function internalMarkdown' in page and '"```clingo"' in page
    assert 'function renderMarkdown' in page and 'function appendInlineMarkdown' in page
    assert 'className: "answer-markdown"' in page
    assert 'target: "_blank", rel: "noopener noreferrer"' in page
    assert 'Opens ${host} in a new tab' in page
    assert '.answer-markdown h1, .answer-markdown h2' in page
    assert 'const ICON_PATHS' in page and 'M0 6.75C0 5.784' in page
    assert 'innerHTML' not in page
    assert 'ariaLabel: `Copy ${copyLabel}`' in page


def test_api_access_audit_covers_success_validation_not_found_and_auth(client, monkeypatch):
    events = []
    monkeypatch.setattr(web, "audit", lambda event, **fields: events.append((event, fields)))

    success = client.get("/api/theories")
    invalid = client.post("/api/theories/diabetes/ask", json={"question": ""})
    missing = client.get("/api/not-a-route")
    assert [success.status_code, invalid.status_code, missing.status_code] == [200, 422, 404]
    assert success.headers["X-Request-ID"]

    access = [fields for event, fields in events if event == "api_access"]
    assert [row["status"] for row in access] == [200, 422, 404]
    assert all(row["request_id"] and "question" not in row for row in access)
    assert all(row["user"] == "local-dev" for row in access)

    monkeypatch.delenv("ASPMED_AUTH_DISABLED")
    unauthorized = client.get("/api/theories")
    assert unauthorized.status_code == 401
    last = [fields for event, fields in events if event == "api_access"][-1]
    assert last["status"] == 401 and last["user"] == "unauthenticated"


def test_ask_cost_and_access_events_share_request_id(client, monkeypatch):
    events = []
    monkeypatch.setattr(web, "audit", lambda event, **fields: events.append((event, fields)))
    _llm(monkeypatch, "ans(D) :- treats(D,type_2_diabetes).", "Metformin treats it.")
    response = client.post(
        "/api/theories/diabetes/ask", json={"question": "What treats type 2 diabetes?"}
    )
    assert response.status_code == 200
    request_ids = {
        fields["request_id"] for event, fields in events
        if event in {"api_request", "api_access"}
    }
    assert request_ids == {response.headers["X-Request-ID"]}


def test_finish_request_is_idempotent(client, monkeypatch):
    events = []
    guard = web_security.UsageGuard()
    monkeypatch.setattr(web, "usage_guard", guard)
    monkeypatch.setattr(web, "request_cost", lambda request_id, started: {
        "wall_seconds": 0.1, "kiro_credits": 0, "kiro_usd": 0,
        "bedrock_input_tokens": 10, "bedrock_output_tokens": 2,
        "bedrock_estimated_usd": 0.01,
    })
    monkeypatch.setattr(web, "audit", lambda event, **fields: events.append((event, fields)))
    reservation = guard.check("user", request_id="request")
    web.finish_request("user", reservation, "theory_ask", "request", 0, outcome="completed")
    web.finish_request("user", reservation, "theory_ask", "request", 0, outcome="failed")
    assert guard._users["user"].daily_bedrock_usd == 0.01
    assert len(events) == 1 and events[0][1]["outcome"] == "completed"


def test_web_app_refuses_auth_disabled_outside_local_mode(monkeypatch):
    monkeypatch.setenv("ASPMED_AUTH_DISABLED", "1")
    monkeypatch.setenv("ASPMED_ENV", "production")
    monkeypatch.setenv("ASPMED_EMBEDDINGS_DISABLED", "1")
    with pytest.raises(RuntimeError, match="allowed only"), TestClient(web.app):
        pass
