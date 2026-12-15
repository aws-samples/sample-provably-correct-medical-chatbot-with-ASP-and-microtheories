import json
from concurrent.futures import ProcessPoolExecutor

from aspmed import kiro


def _record_many(args):
    path, worker, n = args
    for i in range(n):
        kiro._record(f"w{worker}-{i}", 0.01, path)
        kiro.ledger_total(path)  # a reader between writes must never find a half-written file
    return n


def test_the_ledger_keeps_every_entry_when_several_processes_record(tmp_path):
    path = tmp_path / "work" / "credits.json"
    with ProcessPoolExecutor(max_workers=6) as pool:
        done = list(pool.map(_record_many, [(path, w, 40) for w in range(6)]))
    data = json.loads(path.read_text())
    assert sum(done) == 240 and len(data["calls"]) == 240
    assert len({c["label"] for c in data["calls"]}) == 240
    assert abs(data["total"] - 2.4) < 1e-6 and kiro.ledger_total(path) == data["total"]


def test_ledger_total_for_a_page_reads_page_specific_labels(tmp_path):
    path = tmp_path / "credits.json"
    kiro._record("qa-stroke-0", 0.2, path)
    kiro._record("reconcile-stroke-a2-0", 0.1, path)
    kiro._record("qa-diabetes-0", 0.4, path)
    assert abs(kiro.ledger_total_for("stroke", path) - 0.3) < 1e-6
    assert kiro.ledger_total_for("missing", path) == 0


def test_ledger_total_of_a_missing_ledger_is_zero(tmp_path):
    assert kiro.ledger_total(tmp_path / "none.json") == 0.0


def test_run_kiro_uses_a_literal_shell_free_argument_vector(monkeypatch, tmp_path):
    calls = []

    class Completed:
        stdout = '{"type":"runFinished","data":{"status":"success","finalText":"ok"}}\n'

    monkeypatch.setattr(kiro.shutil, "which", lambda name: "/usr/bin/kiro-cli")
    monkeypatch.setattr(kiro, "ledger_total", lambda: 0.0)
    monkeypatch.setattr(kiro, "_record", lambda *args, **kwargs: None)
    monkeypatch.setattr(
        kiro.subprocess,
        "run",
        lambda args, **kwargs: calls.append((args, kwargs)) or Completed(),
    )

    result = kiro.run_kiro("prompt", tmp_path, label="test", model="model-id")
    assert result.ok and result.text == "ok"
    assert calls[0][0] == [
        "kiro-cli", "chat", "--output-format", "stream-json", "--no-interactive",
        "--trust-tools=", "--model", "model-id",
    ]
    assert "shell" not in calls[0][1]
