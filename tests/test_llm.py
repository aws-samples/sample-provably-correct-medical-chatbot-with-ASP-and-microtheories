import json
import sys
from types import SimpleNamespace

from aspmed import llm


def test_bedrock_ledger_records_tokens_and_estimated_cost(monkeypatch, tmp_path):
    path = tmp_path / "bedrock.json"
    monkeypatch.setenv("ASPMED_BEDROCK_INPUT_USD_PER_MILLION", "1")
    monkeypatch.setenv("ASPMED_BEDROCK_OUTPUT_USD_PER_MILLION", "5")
    llm._record_bedrock("a", "model", {"inputTokens": 1_000_000, "outputTokens": 10}, path)
    llm._record_bedrock("b", "model", {"inputTokens": 5, "outputTokens": 200_000}, path)
    data = json.loads(path.read_text())
    assert data["input_tokens"] == 1_000_005
    assert data["output_tokens"] == 200_010
    assert data["estimated_usd"] == 2.000055
    assert [call["label"] for call in data["calls"]] == ["a", "b"]
    assert llm.bedrock_totals(path) == {
        "input_tokens": 1_000_005, "output_tokens": 200_010, "estimated_usd": 2.000055}
    assert llm.bedrock_totals(path, label_prefix="a") == {
        "input_tokens": 1_000_000, "output_tokens": 10, "estimated_usd": 1.00005}
    assert llm.bedrock_totals(path, label_contains="b") == {
        "input_tokens": 5, "output_tokens": 200_000, "estimated_usd": 1.000005}


def test_bedrock_ledger_trims_calls_and_ignores_invalid_limit(monkeypatch, tmp_path):
    path = tmp_path / "bedrock.json"
    monkeypatch.setenv("ASPMED_BEDROCK_LEDGER_MAX_CALLS", "2")
    for label in ("a", "b", "c"):
        llm._record_bedrock(label, "model", {"inputTokens": 1, "outputTokens": 1}, path)
    assert [call["label"] for call in json.loads(path.read_text())["calls"]] == ["b", "c"]
    monkeypatch.setenv("ASPMED_BEDROCK_LEDGER_MAX_CALLS", "not-an-integer")
    llm._record_bedrock("d", "model", {"inputTokens": 1, "outputTokens": 1}, path)
    assert json.loads(path.read_text())["calls"][-1]["label"] == "d"


def test_missing_bedrock_ledger_has_zero_totals(tmp_path):
    assert llm.bedrock_totals(tmp_path / "none.json") == {
        "input_tokens": 0, "output_tokens": 0, "estimated_usd": 0.0}


def test_bedrock_converse_does_not_attach_a_guardrail(monkeypatch):
    calls = []

    class Client:
        def converse(self, **kwargs):
            calls.append(kwargs)
            return {
                "output": {"message": {"content": [{"text": "answer"}]}},
                "usage": {"inputTokens": 1, "outputTokens": 1},
            }

    monkeypatch.setitem(sys.modules, "boto3", SimpleNamespace(client=lambda *args, **kwargs: Client()))
    monkeypatch.setattr(llm, "_record_bedrock", lambda *args, **kwargs: None)

    result = llm._bedrock("prompt", "label")

    assert result.ok and result.text == "answer"
    assert calls[0]["messages"][0]["content"] == [{"text": "prompt"}]
    assert "guardrailConfig" not in calls[0]


def test_bedrock_client_errors_are_logged_without_prompt_text(monkeypatch, caplog):
    class Error(RuntimeError):
        def __init__(self):
            super().__init__("prompt contents must stay private")
            self.response = {"Error": {"Code": "AccessDeniedException"}}

    class Client:
        def converse(self, **kwargs):
            raise Error()

    monkeypatch.setitem(sys.modules, "boto3", SimpleNamespace(client=lambda *args, **kwargs: Client()))

    result = llm._bedrock("sensitive prompt", "request-label")

    assert not result.ok and result.text == ""
    assert "AccessDeniedException" in caplog.text
    assert "sensitive prompt" not in caplog.text
    assert "prompt contents must stay private" not in caplog.text
