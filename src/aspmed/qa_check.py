"""Check that each question-answer pair uses nothing that is not in its source sentence.

The extractor is told the page topic and must otherwise stay inside the one sentence, but it also
sees neighboring sentences, so a question can still borrow a condition, place or quantity from
them. Each pair goes through:

1. A lexical pass: if every content word of the question and answer appears in the sentence or
   names the page topic (`--topic`, default the title), the pair is kept without an LLM call
   (`status: lexical`).
2. An LLM check of the rest. The judge sees only the sentence, the question, the answer and the
   page topic, and labels the pair GROUNDED (`status: ok`) or EXTERNAL with the phrases that are
   not in the sentence. EXTERNAL pairs are dropped. A pair the judge did not answer for is kept as
   `status: unchecked`.

Reads `data/qa/<title>.raw.jsonl`, writes the kept pairs to `data/qa/<title>.jsonl` and the
dropped ones, with the phrases that are not in the sentence, to `data/qa/<title>.dropped.jsonl`.
"""

from __future__ import annotations

import argparse
import json
import re
import shutil
from pathlib import Path

from aspmed.llm import complete

BATCH = 15

_STOP_WORDS = (
    "what which who whom whose when where why how is are was were do does did can could may "
    "might should would will shall the and or not yes also any some many much most more less "
    "such into over under about between during after before among per has have had having while "
    "than then there their they them been being its this that these those with from for of in "
    "on at to by as it be an a if so but"
)
STOP = frozenset(_STOP_WORDS.split())

CHECK_PROMPT = """You check question-answer pairs against the one sentence they came from. The
sentences come from a page about: {topic}. A question or answer may name the page topic (or an
ordinary synonym of it) even when the sentence does not, because the sentence is read in the
context of that page. Nothing else may come from outside the sentence.

For each item, decide whether the QUESTION and the ANSWER use only information that is in the
SENTENCE. Label it:
- GROUNDED: every entity, condition, place, time, number and qualifier in the question and answer
  is stated in the sentence or is the page topic named below. Rewording, a different word order, expanding "type 1" to "type 1
  diabetes" when the sentence itself speaks of diabetes, and generic words (what, which, percentage)
  are fine.
- EXTERNAL: the question or answer names something the sentence does not say, for example a
  disease, setting, population, year or number taken from elsewhere. Do not use outside knowledge
  to excuse it.

Reply with ONLY a JSON list: [{{"i": <item number>, "verdict": "GROUNDED" | "EXTERNAL",
"extra": "<the phrases not in the sentence, or empty>"}}]

{items}
"""

def _stems(text: str) -> set[str]:
    out = set()
    for tok in re.findall(r"[a-z0-9]+", text.lower()):
        if tok in STOP or (len(tok) < 3 and not tok.isdigit()):
            continue
        out.add(tok if tok.isdigit() else tok[:5])
    return out


def lexically_grounded(row: dict, topic: str = "") -> bool:
    """True if every content word of the question and answer is in the sentence or the topic."""
    have = _stems(row["sentence"]) | _stems(topic)
    return (_stems(row["question"]) | _stems(row["answer"])) <= have


def _json_list(text: str) -> list[dict]:
    m = re.search(r"\[.*\]", text, re.DOTALL)
    if not m:
        return []
    try:
        data = json.loads(m.group(0))
    except json.JSONDecodeError:
        return []
    return [d for d in data if isinstance(d, dict) and isinstance(d.get("i"), int)]


def _ask(prompt: str, workdir: Path, label: str) -> list[dict]:
    for attempt in range(2):
        res = complete(prompt, workdir, label=f"{label}-{attempt}")
        items = _json_list(res.text) if res.ok else []
        if items:
            return items
    return []


def verify(rows: list[dict], topic: str, workdir: Path, label: str) -> list[dict]:
    """Return one {'verdict', 'extra'} per row; verdict is UNCHECKED if the judge gave none."""
    out = [{"verdict": "UNCHECKED", "extra": ""} for _ in rows]
    for start in range(0, len(rows), BATCH):
        grp = rows[start:start + BATCH]
        items = "\n\n".join(
            f"Item {i}\nSENTENCE: {r['sentence']}\nQUESTION: {r['question']}\nANSWER: {r['answer']}"
            for i, r in enumerate(grp)
        )
        for d in _ask(CHECK_PROMPT.format(topic=topic, items=items), workdir, f"{label}-{start}"):
            if 0 <= d["i"] < len(grp) and d.get("verdict") in {"GROUNDED", "EXTERNAL"}:
                out[start + d["i"]] = {"verdict": d["verdict"], "extra": str(d.get("extra", ""))}
    return out


def check_rows(
    rows: list[dict], topic: str, workdir: Path, label: str = "qa-check"
) -> tuple[list[dict], list[dict]]:
    kept: list[dict] = []
    dropped: list[dict] = []
    todo: list[dict] = []
    for r in rows:
        if lexically_grounded(r, topic):
            kept.append({**r, "status": "lexical"})
        else:
            todo.append(r)
    print(f"{len(kept)} pairs pass the lexical check; {len(todo)} go to the LLM", flush=True)
    for r, v in zip(todo, verify(todo, topic, workdir, label), strict=True):
        if v["verdict"] == "GROUNDED":
            kept.append({**r, "status": "ok"})
        elif v["verdict"] == "EXTERNAL":
            dropped.append({**r, "reason": "uses information not in the sentence", "extra": v["extra"]})
        else:
            kept.append({**r, "status": "unchecked"})
    kept.sort(key=lambda r: (r["sid"], r["question"]))
    return kept, dropped


def check_title(title: str, workdir: Path, topic: str | None = None) -> None:
    qa = Path("data/qa")
    raw = qa / f"{title}.raw.jsonl"
    final = qa / f"{title}.jsonl"
    if not raw.exists():
        shutil.copy(final, raw)
    rows = [json.loads(ln) for ln in raw.read_text(encoding="utf-8").splitlines() if ln.strip()]
    topic = topic or title.replace("_", " ")
    kept, dropped = check_rows(rows, topic, workdir, f"qa-check-{title}")
    final.write_text("".join(json.dumps(r, ensure_ascii=False) + "\n" for r in kept), "utf-8")
    (qa / f"{title}.dropped.jsonl").write_text(
        "".join(json.dumps(r, ensure_ascii=False) + "\n" for r in dropped), "utf-8"
    )
    by_status: dict[str, int] = {}
    for r in kept:
        by_status[r["status"]] = by_status.get(r["status"], 0) + 1
    print(f"{len(rows)} pairs in; {len(kept)} kept {by_status}; {len(dropped)} dropped -> {final}")


def main() -> None:
    ap = argparse.ArgumentParser(description="Check QA pairs against their source sentence.")
    ap.add_argument("--title", required=True)
    ap.add_argument("--topic", help="what the page is about (default: the title)")
    args = ap.parse_args()
    work = Path("data/work")
    work.mkdir(parents=True, exist_ok=True)
    check_title(args.title, work, args.topic)


if __name__ == "__main__":
    main()
