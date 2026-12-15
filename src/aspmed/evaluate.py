"""Evaluate the program on a random sample of the extracted question-answer pairs.

Each question is translated to a query and run. An LLM judge then compares the returned terms to
the gold answer in groups of 10 and labels each CORRECT, INCORRECT or NO_ANSWER (the query ran
and returned nothing, or failed). Rows are written to `data/eval/<title>-<n>.jsonl`.
"""

from __future__ import annotations

import argparse
import json
import random
import re
from collections import Counter
from pathlib import Path

from aspmed.asp import unscale
from aspmed.llm import complete
from aspmed.query import (
    QueryResult,
    answer,
    load_roles,
    query_prompt,
    retry_rejected,
    terms_polarity,
    verbalize,
)

JUDGE = """You grade answers from a knowledge base. For each item, compare RESULT (terms returned
by a query, snake_case names; may be empty) with GOLD (the reference answer). Label:
- CORRECT: RESULT contains the information in GOLD (extra related terms are fine).
- INCORRECT: RESULT is non-empty but misses or contradicts GOLD.
Do not label empty results; they are handled separately.
Reply with ONLY a JSON list: [{{"i": <item number>, "label": "CORRECT"|"INCORRECT"}}]

{items}
"""


JUDGE_TEXT = """You grade answers to medical questions. For each item, compare ANSWER with GOLD (the
reference answer). Label:
- CORRECT: ANSWER states the information in GOLD (extra related detail is fine).
- INCORRECT: ANSWER misses, contradicts or only partly gives what GOLD says.
A yes/no question is graded on the yes or no alone. When GOLD begins with "Yes" or "No":
- CORRECT: ANSWER gives the same yes or no as GOLD. Supporting detail that GOLD adds is not
  required. An answer that something may, can or possibly does happen counts as yes.
- INCORRECT: ANSWER gives the opposite, gives both yes and no, or gives neither.
Do not label answers that say the knowledge base has no answer; they are handled separately.
Reply with ONLY a JSON list: [{{"i": <item number>, "label": "CORRECT"|"INCORRECT"}}]

{items}
"""

_YES_NO_RE = re.compile(r"^\s*(yes|no)\s*([,.;:!]|$)", re.IGNORECASE)


def yes_no_gold(answer: str) -> str | None:
    """`yes` or `no` when a reference answer is a yes/no answer ("Yes, ...", "No."), else None.

    The word must be followed by punctuation or stand alone, so "No evidence of benefit" and
    "Normal blood sugar" are not yes/no answers.
    """
    m = _YES_NO_RE.match(answer)
    return m.group(1).lower() if m else None




def _grade(rows: list[dict], workdir: Path, *, field: str, label_key: str, prompt: str, tag: str) -> None:
    todo = [r for r in rows if r["terms"]]
    for start in range(0, len(todo), 10):
        grp = todo[start:start + 10]
        items = "\n\n".join(
            f"Item {i}\nQUESTION: {r['question']}\nGOLD: {r['answer']}\n"
            f"{'ANSWER' if field == 'text' else 'RESULT'}: "
            f"{r[field] if field == 'text' else '; '.join(unscale(t) for t in r['terms'][:40])}"
            for i, r in enumerate(grp)
        )
        res = complete(prompt.format(items=items), workdir, label=f"{tag}-{start}")
        m = re.search(r"\[.*\]", res.text, re.DOTALL)
        labels = {}
        if res.ok and m:
            try:
                labels = {d["i"]: d["label"] for d in json.loads(m.group(0))}
            except (json.JSONDecodeError, KeyError, TypeError):
                pass
        for i, r in enumerate(grp):
            r[label_key] = labels.get(i, "JUDGE_FAILED")
    for r in rows:
        if not r["terms"]:
            r[label_key] = "NO_ANSWER"


def judge(rows: list[dict], workdir: Path) -> None:
    """Label the raw terms; writes `label_terms`.

    A yes/no question is labelled in code: the returned yes or no must equal the reference
    answer's. Other questions go to the LLM judge.
    """
    open_rows = []
    for r in rows:
        gold = yes_no_gold(r["answer"])
        if gold is None:
            open_rows.append(r)
        elif not r["terms"]:
            r["label_terms"] = "NO_ANSWER"
        else:
            r["label_terms"] = "CORRECT" if terms_polarity(r["terms"]) == gold else "INCORRECT"
    _grade(open_rows, workdir, field="terms", label_key="label_terms", prompt=JUDGE, tag="judge")


def judge_text(rows: list[dict], workdir: Path) -> None:
    """Judge the verbalized sentence; writes `label`. Yes/no questions are graded on the yes or
    no alone (see JUDGE_TEXT)."""
    _grade(rows, workdir, field="text", label_key="label", prompt=JUDGE_TEXT, tag="judge-text")


def refresh(rows: list[dict], args: argparse.Namespace, work: Path) -> list[dict]:
    """Retry the rejected queries of saved rows and write the sentence again where it can change.

    A row whose query was rejected (`error` set) gets one retry, as `answer` now does. The
    sentence is written again for retried rows and for yes/no rows. Returns the rows to label
    again; every other row is left exactly as it was.
    """
    program_path = Path(args.program or f"asp/{args.title}.lp")
    program = program_path.read_text()
    roles = load_roles(program_path)
    changed: list[dict] = []
    for k, r in enumerate(rows):
        rejected = bool(r.get("error")) and r["error"] != "llm failed"
        if rejected:
            prompt = query_prompt(r["question"], program, roles, not args.constant_list)
            qr = retry_rejected(prompt, QueryResult(r["query"], [], r["error"]), program, work,
                                f"q-{k}-retry")
            r.update(query=qr.query, terms=qr.terms, error=qr.error, retried=True,
                     first_query=qr.first_query, first_error=qr.first_error)
            print(f"{k}: retried after [{qr.first_error}] -> terms={len(qr.terms)} err={qr.error}",
                  flush=True)
        if rejected or yes_no_gold(r["answer"]):
            r["text"] = verbalize(
                r["question"], QueryResult(r["query"], r["terms"], r["error"]), work, f"v-{k}",
                include_disclaimer=False,
            )
            changed.append(r)
    return changed


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--title", required=True)
    ap.add_argument("--n", type=int, default=50)
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--program", help="ASP file to query (default asp/<title>.lp)")
    ap.add_argument("--tag", default="", help="suffix for the output file name")
    ap.add_argument("--yesno", action="store_true", help="evaluate every yes/no pair instead")
    ap.add_argument("--constant-list", action="store_true",
                    help="show the constant list in the query prompt instead of the whole program")
    ap.add_argument("--rejudge", metavar="FILE",
                    help="label the yes/no rows of an existing result file again instead of "
                         "answering; other rows keep their labels (with --yesno, keep only yes/no rows)")
    ap.add_argument("--refresh", metavar="FILE",
                    help="update an existing result file without answering every question again: "
                         "retry the queries that were rejected, write the sentence again for those "
                         "and for yes/no rows, and label those rows again")
    args = ap.parse_args()
    work = Path("data/work")
    work.mkdir(parents=True, exist_ok=True)
    if args.yesno:
        args.tag = args.tag or ".yesno"
    if args.rejudge or args.refresh:
        rows = [json.loads(ln) for ln in Path(args.rejudge or args.refresh).read_text().splitlines()]
        if args.yesno:
            rows = [r for r in rows if yes_no_gold(r["answer"])]
        todo = [r for r in rows if yes_no_gold(r["answer"])]
        if args.refresh:
            todo = refresh(rows, args, work)
        print(f"judging {len(todo)} rows of {len(rows)} again", flush=True)
        judge(todo, work)
        judge_text(todo, work)
        args.n = len(rows)
    else:
        pairs = [json.loads(ln) for ln in Path(f"data/qa/{args.title}.jsonl").read_text().splitlines()]
        if args.yesno:
            sample = [p for p in pairs if yes_no_gold(p["answer"])]
            args.n = len(sample)
        else:
            sample = random.Random(args.seed).sample(pairs, args.n)
        program_path = Path(args.program or f"asp/{args.title}.lp")
        program = program_path.read_text()
        roles = load_roles(program_path)
        print(f"roles: {len(roles) if roles else 0} predicates described", flush=True)
        rows = []
        for k, p in enumerate(sample):
            qr = answer(p["question"], program, work, label=f"q-{k}", roles=roles,
                        full_program=not args.constant_list)
            text = verbalize(
                p["question"], qr, work, label=f"v-{k}", include_disclaimer=False
            )
            rows.append({**p, "query": qr.query, "terms": qr.terms, "error": qr.error, "text": text,
                         "retried": qr.retried, "first_query": qr.first_query,
                         "first_error": qr.first_error})
            print(f"{k}: terms={len(qr.terms)} err={qr.error}"
                  + (f" (retried after: {qr.first_error})" if qr.retried else ""), flush=True)
        judge(rows, work)
        judge_text(rows, work)
    out = Path(f"data/eval/{args.title}-{args.n}{args.tag}.jsonl")
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text("".join(json.dumps(r, ensure_ascii=False) + "\n" for r in rows))
    print("terms judge:", Counter(r["label_terms"] for r in rows))
    print("text judge: ", Counter(r["label"] for r in rows), f"-> {out}")


if __name__ == "__main__":
    main()
