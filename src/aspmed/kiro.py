"""Run `kiro-cli` headless and meter its credits against a hard budget."""

from __future__ import annotations

import fcntl
import json
import os
import shutil
import subprocess
from collections.abc import Iterator
from contextlib import contextmanager
from dataclasses import dataclass
from pathlib import Path

LEDGER = Path(__file__).resolve().parents[2] / "data" / "work" / "credits.json"
DEFAULT_BUDGET = 1850.0


class BudgetExceeded(RuntimeError):
    pass


@dataclass
class KiroResult:
    text: str
    credits: float
    ok: bool


@contextmanager
def _locked(path: Path) -> Iterator[None]:
    """Hold an exclusive lock for the ledger at `path`. Several pipeline steps run at once and
    all record their calls; without the lock two of them can read the same ledger and the
    second write drops the first one's entry."""
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path.with_suffix(".lock"), "w") as handle:
        fcntl.flock(handle, fcntl.LOCK_EX)
        try:
            yield
        finally:
            fcntl.flock(handle, fcntl.LOCK_UN)


def ledger_total(path: Path = LEDGER) -> float:
    if not path.exists():
        return 0.0
    with _locked(path):
        return float(json.loads(path.read_text())["total"])


def ledger_total_for(page_id: str, path: Path = LEDGER) -> float:
    """Credits of calls whose label carries `-<page_id>`, for per-page build accounting."""
    if not path.exists():
        return 0.0
    with _locked(path):
        calls = json.loads(path.read_text()).get("calls", [])
    marker = f"-{page_id}"
    return sum(float(call.get("credits", 0.0)) for call in calls if marker in call.get("label", ""))


def _record(label: str, credits: float, path: Path = LEDGER) -> None:
    with _locked(path):
        data = json.loads(path.read_text()) if path.exists() else {"total": 0.0, "calls": []}
        data["total"] = round(data["total"] + credits, 6)
        data["calls"].append({"label": label, "credits": round(credits, 6)})
        # Written to a second file and moved into place, so that a reader never finds the
        # ledger half written.
        scratch = path.with_suffix(".tmp")
        scratch.write_text(json.dumps(data, indent=1))
        os.replace(scratch, path)


def parse_stream(stdout: str) -> KiroResult:
    """Extract final text and metered credits from `--output-format stream-json` lines."""
    credits = 0.0
    text = ""
    ok = False
    for line in stdout.splitlines():
        try:
            event = json.loads(line)
        except json.JSONDecodeError:
            continue
        data = event.get("data", {})
        if event.get("type") == "metadata":
            credits += sum(u.get("value", 0.0) for u in data.get("meteringUsage", []))
        elif event.get("type") == "runFinished":
            text = data.get("finalText", "")
            ok = data.get("status") == "success"
    return KiroResult(text=text, credits=credits, ok=ok)


def run_kiro(
    prompt: str,
    cwd: str | Path,
    *,
    label: str,
    trust_tools: str = "",
    model: str | None = None,
    budget: float = DEFAULT_BUDGET,
    timeout: int = 1800,
) -> KiroResult:
    """Run one headless kiro-cli turn. Refuses to start when the budget is already spent."""
    spent = ledger_total()
    if spent >= budget:
        raise BudgetExceeded(f"{spent:.2f} of {budget:.2f} credits already spent")
    # The prompt goes on stdin: a command-line argument is capped at 128 KiB on Linux, and a
    # prompt carrying a whole program exceeds that.
    if not shutil.which("kiro-cli"):
        raise FileNotFoundError("kiro-cli is not available on PATH")
    try:
        # Literal argument arrays keep all prompt/model values out of shell parsing.
        if model:
            proc = subprocess.run(
                [
                    "kiro-cli", "chat", "--output-format", "stream-json", "--no-interactive",
                    f"--trust-tools={trust_tools}", "--model", model,
                ],
                cwd=cwd, input=prompt, capture_output=True, text=True, timeout=timeout, check=False,
            )
        else:
            proc = subprocess.run(
                [
                    "kiro-cli", "chat", "--output-format", "stream-json", "--no-interactive",
                    f"--trust-tools={trust_tools}",
                ],
                cwd=cwd, input=prompt, capture_output=True, text=True, timeout=timeout, check=False,
            )
        stdout = proc.stdout
    except subprocess.TimeoutExpired as exc:
        stdout = exc.stdout.decode() if isinstance(exc.stdout, bytes) else (exc.stdout or "")
    result = parse_stream(stdout)
    _record(label, result.credits)
    return result
