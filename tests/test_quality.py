import json
from pathlib import Path

from aspmed import quality


def test_evaluation_tallies_judge_labels(tmp_path):
    path = tmp_path / "eval.jsonl"
    path.write_text("\n".join(json.dumps({"label": label})
                              for label in ["CORRECT", "CORRECT", "INCORRECT", "NO_ANSWER"]) + "\n")
    assert quality.evaluation(path) == {
        "questions": 4, "correct": 2, "incorrect": 1, "no_answer": 1,
        "accuracy": 0.5, "file": str(path)}


def test_summary_reports_structural_quality_and_optional_measurements(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    Path("asp").mkdir()
    Path("data/qa").mkdir(parents=True)
    Path("data/eval").mkdir()
    Path("data/faithfulness").mkdir()
    Path("data/qa/x.jsonl").write_text("{}\n{}\n")
    Path("asp/x.rejects.txt").write_text("")
    Path("asp/x.quantity_report.json").write_text(json.dumps({"findings": [{}, {}]}))
    Path("data/eval/x-20.top10.jsonl").write_text(
        json.dumps({"label": "CORRECT"}) + "\n" + json.dumps({"label": "INCORRECT"}) + "\n")
    Path("data/faithfulness/x.summary.json").write_text(json.dumps({
        "claim_coverage": 0.8, "sentence_full_coverage": 0.6, "statement_soundness": 0.9}))
    got = quality.summarize("x")
    assert got["questions_generated"] == 2
    assert got["statements_rejected"] == 0 and got["quantity_findings"] == 2
    assert got["answer_evaluation"]["correct"] == 1
    assert got["faithfulness"]["statement_soundness"] == 0.9


def test_summary_has_not_measured_when_evaluations_are_absent(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    Path("asp").mkdir()
    Path("data/qa").mkdir(parents=True)
    got = quality.summarize("new_page")
    assert got["answer_evaluation"] is None
    assert got["yesno_evaluation"] is None
    assert got["faithfulness"] is None
