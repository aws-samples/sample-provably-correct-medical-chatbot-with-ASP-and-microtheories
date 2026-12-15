"""Measure whether the ASP program reflects the meaning of each source sentence.

For every sentence the judge sees the sentence and the ASP statements derived from it: the lines
under its `% s<sid>` comment in `asp/<title>.lp`, and the statements it shares with an earlier
sentence, which the program stores under that sentence (`asp/<title>.shared.json`). It reports:

- Coverage: the sentence's claims, and for each whether the statements capture it (yes, partial,
  no) and, if not, how it was lost (negation, qualifier, quantity, list item, relation, other).
- Soundness: statements that assert something the sentence does not say or that contradict it,
  with the kind of error.

Rows go to `data/faithfulness/<title>.jsonl`, one per sentence; the summary is printed and saved
to `data/faithfulness/<title>.summary.json`. The judge is an LLM and is not audited here.
"""

from __future__ import annotations

import argparse
import json
import re
from collections import Counter
from pathlib import Path

from aspmed.llm import complete
from aspmed.sentences import load_page

BATCH = 12
MISS_TYPES = ["negation", "qualifier", "quantity", "list_item", "relation", "other"]
ERROR_KINDS = ["overreach", "wrong_arguments", "wrong_predicate", "contradiction", "other"]

PROMPT = """You audit a translation of sentences into Answer Set Programming (clingo syntax).

Read the ASP statements literally. A fact like `treats(metformin,type_2_diabetes).` says metformin
treats type 2 diabetes, with the first argument as the subject. A leading minus (`-p(a).`) means
"p(a) is explicitly false". `A :- B.` means "A if B". `not` inside a rule body means "unless it is
known". A choice rule `{{ p(a,b) }}.` says p(a,b) is POSSIBLE but not certain (a hedge such as
"may" or "can"). A rule `p(a,b) :- not -p(a,b).` says p(a,b) holds BY DEFAULT unless it is
explicitly denied (a hedge such as "usually" or "typically"). Predicate names carry their meaning,
so `mimics(a,b)` says only that a mimics b, as a certainty. ASP has integers only, so a decimal is
a scaled integer with the scale in its unit: `prevalence(d,adults,88,tenth_percent)` says 8.8
percent, `between,78,111,tenth_mmol_per_l` says 7.8 to 11.1 mmol/L, and `28,tenths` says 2.8.
That is the exact number, not a loss or a change.

For each item, compare the SENTENCE with its STATEMENTS.

1. COVERAGE. List the medical claims the sentence makes (split compound sentences; skip text with
   no medical claim, and give an empty list for it). For each claim say whether the statements
   capture it: "yes" (same meaning), "partial" (part of it, or weaker or vaguer), or "no". For
   "partial" and "no" give a miss type: {miss_types}.
   - negation: the sentence denies or negates something and the statements do not.
   - qualifier: a condition, hedge, frequency, scope or exception was lost ("usually", "if left
     untreated", "in children").
   - quantity: a number, range or comparison was lost.
   - list_item: one of several listed items is missing.
   - relation: the relationship between entities is missing or is a different relationship.
2. SOUNDNESS. List statements that assert something the sentence does not say or that contradict
   it, with a kind: {error_kinds}.
   - overreach: says more than the sentence does.
   - wrong_arguments: right predicate but arguments swapped or wrong.
   - wrong_predicate: a predicate whose meaning differs from the claim.
   - contradiction: says the opposite of the sentence.
   Do not flag a statement only because it is a reasonable restatement or uses a different name.

Reply with ONLY a JSON list, one object per item:
[{{"i": <item number>, "claims": [{{"claim": "...", "covered": "yes"|"partial"|"no",
"miss": "<miss type or empty>"}}], "unsupported": [{{"statement": "...", "kind": "<kind>",
"why": "..."}}]}}]

{items}
"""


def statements_by_sentence(path: Path) -> dict[int, list[str]]:
    out: dict[int, list[str]] = {}
    cur: int | None = None
    for line in path.read_text(encoding="utf-8").splitlines():
        m = re.match(r"% s(\d+):", line)
        if m:
            cur = int(m.group(1))
            out.setdefault(cur, [])
        elif line.strip() and cur is not None:
            out[cur].append(line.strip())
    return out


def shared_by_sentence(path: Path) -> dict[int, list[str]]:
    """Statements a sentence makes that the program stores under an earlier sentence.

    Read from the `.shared.json` file the formalizer writes next to the program. A program
    without that file has none.
    """
    if not path.exists():
        return {}
    data = json.loads(path.read_text(encoding="utf-8"))
    return {int(sid): [e["stmt"] for e in entries] for sid, entries in data.items()}


def judge_batch(items: list[tuple[str, list[str]]], workdir: Path, label: str) -> dict[int, dict]:
    text = "\n\n".join(
        f"Item {i}\nSENTENCE: {s}\nSTATEMENTS:\n" + ("\n".join(st) if st else "(none)")
        for i, (s, st) in enumerate(items)
    )
    prompt = PROMPT.format(
        miss_types=", ".join(MISS_TYPES), error_kinds=", ".join(ERROR_KINDS), items=text
    )
    for attempt in range(2):
        res = complete(prompt, workdir, label=f"{label}-{attempt}")
        m = re.search(r"\[.*\]", res.text, re.DOTALL) if res.ok else None
        if not m:
            continue
        try:
            data = json.loads(m.group(0))
        except json.JSONDecodeError:
            continue
        got = {
            d["i"]: d for d in data
            if isinstance(d, dict) and isinstance(d.get("i"), int) and 0 <= d["i"] < len(items)
            and isinstance(d.get("claims"), list)
        }
        if got:
            return got
    return {}


def summarize(rows: list[dict]) -> dict:
    judged = [r for r in rows if r["judged"]]
    with_claims = [r for r in judged if r["claims"]]
    claims = [c for r in with_claims for c in r["claims"]]
    cov = Counter(c.get("covered") for c in claims)
    full = [r for r in with_claims if all(c.get("covered") == "yes" for c in r["claims"])]
    stmts = sum(len(r["statements"]) for r in judged)
    bad = [u for r in judged for u in r["unsupported"]]
    flagged = {r["sid"] for r in judged if r["unsupported"]}
    return {
        "sentences": len(rows),
        "judged": len(judged),
        "sentences_with_claims": len(with_claims),
        "claims": len(claims),
        "claims_covered_yes": cov.get("yes", 0),
        "claims_covered_partial": cov.get("partial", 0),
        "claims_covered_no": cov.get("no", 0),
        "claim_coverage": round(cov.get("yes", 0) / len(claims), 3) if claims else None,
        "sentences_fully_covered": len(full),
        "sentence_full_coverage": round(len(full) / len(with_claims), 3) if with_claims else None,
        "miss_types": dict(Counter(c.get("miss") for c in claims if c.get("covered") != "yes")),
        "statements": stmts,
        "unsupported_statements": len(bad),
        "statement_soundness": round(1 - len(bad) / stmts, 3) if stmts else None,
        "sentences_with_unsupported": len(flagged),
        "error_kinds": dict(Counter(u.get("kind") for u in bad)),
        "sentences_with_claims_but_no_statements": sum(
            1 for r in with_claims if not r["statements"]
        ),
        "statements_stored_under_earlier_sentence": sum(len(r.get("shared", [])) for r in judged),
    }


def run(title: str, *, source: str, limit: int | None, workdir: Path) -> dict:
    _, sentences = load_page(title, source)
    if limit:
        sentences = sentences[:limit]
    by_sid = statements_by_sentence(Path("asp") / f"{title}.lp")
    shared = shared_by_sentence(Path("asp") / f"{title}.shared.json")
    rows: list[dict] = []
    for start in range(0, len(sentences), BATCH):
        # A sentence is judged on everything written for it, wherever the program stores it.
        chunk = [(sentences[i], by_sid.get(i, []) + shared.get(i, []))
                 for i in range(start, min(start + BATCH, len(sentences)))]
        got = judge_batch(chunk, workdir, f"faith-{title}-{start}")
        for k, (sent, stmts) in enumerate(chunk):
            d = got.get(k)
            rows.append({
                "sid": start + k, "sentence": sent, "statements": stmts,
                "shared": shared.get(start + k, []), "judged": d is not None,
                "claims": [c for c in (d or {}).get("claims", []) if isinstance(c, dict)],
                "unsupported": [u for u in (d or {}).get("unsupported", []) if isinstance(u, dict)],
            })
        print(f"batch {start}: judged {len(got)}/{len(chunk)}", flush=True)
    out = Path("data/faithfulness")
    out.mkdir(parents=True, exist_ok=True)
    (out / f"{title}.jsonl").write_text(
        "".join(json.dumps(r, ensure_ascii=False) + "\n" for r in rows), "utf-8"
    )
    summary = summarize(rows)
    (out / f"{title}.summary.json").write_text(json.dumps(summary, indent=1) + "\n")
    print(json.dumps(summary, indent=1))
    return summary


def main() -> None:
    ap = argparse.ArgumentParser(description="Judge how faithfully the ASP reflects each sentence.")
    ap.add_argument("--title", required=True)
    ap.add_argument("--source", choices=["decontext", "original"], default="decontext")
    ap.add_argument("--limit", type=int, help="only the first N sentences (for a trial)")
    args = ap.parse_args()
    work = Path("data/work")
    work.mkdir(parents=True, exist_ok=True)
    run(args.title, source=args.source, limit=args.limit, workdir=work)


if __name__ == "__main__":
    main()
