"""One-shot LLM completion for the question-answerer's parse and verbalize steps.

The backend is chosen with `ASPMED_LLM`: `kiro` (default, headless kiro-cli, credit-metered) or
`bedrock` (Amazon Bedrock Converse, used by the web service). `ASPMED_BEDROCK_MODEL` sets the model
or inference-profile ID for `bedrock`.
"""

from __future__ import annotations

import json
import logging
import os
from pathlib import Path

from aspmed.kiro import KiroResult, _locked, run_kiro

DEFAULT_BEDROCK_MODEL = "us.anthropic.claude-haiku-4-5-20251001-v1:0"
BEDROCK_LEDGER = Path(__file__).resolve().parents[2] / "data" / "work" / "bedrock.json"
DEFAULT_INPUT_USD_PER_MILLION = 1.0
DEFAULT_OUTPUT_USD_PER_MILLION = 5.0
logger = logging.getLogger(__name__)


def bedrock_totals(path: Path = BEDROCK_LEDGER, label_prefix: str | None = None,
                   label_contains: str | None = None) -> dict:
    """Token totals and estimated USD for Bedrock calls made by this checkout."""
    if not path.exists():
        return {"input_tokens": 0, "output_tokens": 0, "estimated_usd": 0.0}
    with _locked(path):
        data = json.loads(path.read_text())
    if label_prefix is None and label_contains is None:
        return {key: data.get(key, 0) for key in
                ("input_tokens", "output_tokens", "estimated_usd")}
    calls = [call for call in data.get("calls", [])
             if (label_prefix is None or call.get("label", "").startswith(label_prefix))
             and (label_contains is None or label_contains in call.get("label", ""))]
    return {
        "input_tokens": sum(call.get("input_tokens", 0) for call in calls),
        "output_tokens": sum(call.get("output_tokens", 0) for call in calls),
        "estimated_usd": round(sum(call.get("estimated_usd", 0.0) for call in calls), 8),
    }


def _record_bedrock(
    label: str, model: str, usage: dict, path: Path = BEDROCK_LEDGER,
    *, input_rate: float | None = None, output_rate: float | None = None,
) -> None:
    input_tokens = int(usage.get("inputTokens", 0))
    output_tokens = int(usage.get("outputTokens", 0))
    input_rate = input_rate if input_rate is not None else float(os.environ.get(
        "ASPMED_BEDROCK_INPUT_USD_PER_MILLION", DEFAULT_INPUT_USD_PER_MILLION))
    output_rate = output_rate if output_rate is not None else float(os.environ.get(
        "ASPMED_BEDROCK_OUTPUT_USD_PER_MILLION", DEFAULT_OUTPUT_USD_PER_MILLION))
    cost = (input_tokens * input_rate + output_tokens * output_rate) / 1_000_000
    with _locked(path):
        data = json.loads(path.read_text()) if path.exists() else {
            "input_tokens": 0, "output_tokens": 0, "estimated_usd": 0.0, "calls": []}
        data["input_tokens"] += input_tokens
        data["output_tokens"] += output_tokens
        data["estimated_usd"] = round(data["estimated_usd"] + cost, 8)
        data["calls"].append({"label": label, "model": model, "input_tokens": input_tokens,
                              "output_tokens": output_tokens, "estimated_usd": round(cost, 8),
                              "input_usd_per_million": input_rate,
                              "output_usd_per_million": output_rate})
        try:
            max_calls = max(1, int(os.environ.get("ASPMED_BEDROCK_LEDGER_MAX_CALLS", "2000")))
        except ValueError:
            max_calls = 2000
        data["calls"] = data["calls"][-max_calls:]
        scratch = path.with_suffix(".tmp")
        scratch.write_text(json.dumps(data, indent=1))
        os.replace(scratch, path)


def _bedrock(prompt: str, label: str) -> KiroResult:
    import boto3

    model = os.environ.get("ASPMED_BEDROCK_MODEL", DEFAULT_BEDROCK_MODEL)
    client = boto3.client("bedrock-runtime", region_name=os.environ.get("AWS_REGION"))
    request = {
        "modelId": model,
        "messages": [{"role": "user", "content": [{"text": prompt}]}],
        "inferenceConfig": {"maxTokens": 600, "temperature": 0.0},
    }
    try:
        resp = client.converse(**request)
    except Exception as exc:  # noqa: BLE001 - callers degrade to a public no-LLM response
        code = getattr(exc, "response", {}).get("Error", {}).get("Code", type(exc).__name__)
        logger.warning("Bedrock Converse failed for %s: %s", label, code)
        return KiroResult(text="", credits=0.0, ok=False)
    parts = resp["output"]["message"]["content"]
    _record_bedrock(label, model, resp.get("usage", {}))
    return KiroResult(text="".join(p.get("text", "") for p in parts), credits=0.0, ok=True)


def complete(prompt: str, cwd: str | Path, *, label: str) -> KiroResult:
    if os.environ.get("ASPMED_LLM", "kiro") == "bedrock":
        return _bedrock(prompt, label)
    return run_kiro(prompt, cwd, label=label)
