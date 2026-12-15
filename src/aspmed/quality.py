"""Summarize the available quality measurements for theory information cards."""

from __future__ import annotations

import argparse
import json
from collections import Counter
from pathlib import Path


def count_lines(path: Path) -> int:
    return sum(1 for line in path.read_text(encoding="utf-8").splitlines() if line)


def evaluation(path: Path | None) -> dict | None:
    if path is None or not path.exists():
        return None
    rows = [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines() if line]
    labels = Counter(row.get("label", "NO_ANSWER") for row in rows)
    return {
        "questions": len(rows),
        "correct": labels["CORRECT"],
        "incorrect": labels["INCORRECT"],
        "no_answer": labels["NO_ANSWER"],
        "accuracy": round(labels["CORRECT"] / len(rows), 4) if rows else 0.0,
        "file": str(path),
    }


def preferred_evaluation(title: str) -> Path | None:
    candidates = [
        Path("data/eval", f"{title}-50.freq.jsonl"),
        Path("data/eval", f"{title}-20.top10.jsonl"),
    ]
    return next((path for path in candidates if path.exists()), None)


def preferred_yesno(title: str) -> Path | None:
    candidates = sorted(Path("data/eval").glob(f"{title}-*.yesno-freq.jsonl"))
    return candidates[-1] if candidates else None


def summarize(title: str) -> dict:
    quantity_path = Path("asp", f"{title}.quantity_report.json")
    quantity = json.loads(quantity_path.read_text()) if quantity_path.exists() else {"findings": []}
    faith_path = Path("data/faithfulness", f"{title}.summary.json")
    faith = json.loads(faith_path.read_text()) if faith_path.exists() else None
    qa_path = Path("data/qa", f"{title}.jsonl")
    rejects_path = Path("asp", f"{title}.rejects.txt")
    return {
        "id": title,
        "questions_generated": count_lines(qa_path) if qa_path.exists() else 0,
        "statements_rejected": count_lines(rejects_path) if rejects_path.exists() else 0,
        "quantity_findings": len(quantity.get("findings", [])),
        "answer_evaluation": evaluation(preferred_evaluation(title)),
        "yesno_evaluation": evaluation(preferred_yesno(title)),
        "faithfulness": None if faith is None else {
            "claim_coverage": faith.get("claim_coverage"),
            "sentence_full_coverage": faith.get("sentence_full_coverage"),
            "statement_soundness": faith.get("statement_soundness"),
        },
        "note": "Evaluation questions were generated from the same source sentences as the theory; they are not a held-out set.",
    }


def write_summary(title: str) -> Path:
    out = Path("asp", f"{title}.quality.json")
    out.write_text(json.dumps(summarize(title), indent=1) + "\n")
    return out


def main() -> None:
    parser = argparse.ArgumentParser(description="Write quality summaries for theory info cards.")
    parser.add_argument("--title", action="append", help="theory id (repeatable)")
    parser.add_argument("--catalog", type=Path, default=Path("data/medicine_pages.json"))
    args = parser.parse_args()
    titles = args.title
    if not titles:
        data = json.loads(args.catalog.read_text())
        titles = [row["id"] for row in data["pages"]]
    for title in titles:
        out = write_summary(title)
        print(f"{title} -> {out}")


if __name__ == "__main__":
    main()
