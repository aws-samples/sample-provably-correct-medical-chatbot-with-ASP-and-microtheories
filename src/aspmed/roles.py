"""Describe each predicate of a program: a signature with named argument roles and a one-line gloss.

The query writer otherwise sees one example statement per predicate and has to guess what each
argument position means. Here an LLM reads up to three statements per predicate together with the
sentences they came from, and writes `name(Role1,Role2) -- gloss`, e.g.
`used_to_differentiate(Method,Disease1,Disease2) -- Method helps tell Disease1 from Disease2`.
The result is saved to `asp/<title>.roles.json` and read by `aspmed.query.predicate_listing`.
"""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path

from aspmed.asp import statement_signatures
from aspmed.llm import complete
from aspmed.sentences import load_page

BATCH = 60
EXAMPLES = 3

PROMPT = """Below are predicates of an Answer Set Program written from medical text. For each predicate
you see up to {examples} statements that use it, each followed by the sentence it was written from.

For each predicate write ONE line:
  name/arity: name(Role1,Role2,...) -- gloss
- One role per argument, in order, as a CapitalizedWord naming what fills that position
  (Drug, Disease, Group, Method, Cause, Effect, Degree, Count, Unit, Year, Reason, Claim).
  Use Disease1 and Disease2 when two arguments play the same kind of role.
- The gloss is one short clause saying what the statement claims, using the role names:
  `treats(Drug,Disease) -- Drug is used to treat Disease`.
- Keep the predicate name exactly as given. Do not merge, rename or skip predicates.

Predicates:
{predicates}

Reply with ONLY the lines, no prose and no code fence.
"""

_LINE_RE = re.compile(
    r"^\s*`?([a-z][A-Za-z0-9_]*)/(\d+)`?\s*:\s*`?([a-z][A-Za-z0-9_]*)\(([^)]*)\)`?\s*-+\s*(.+?)\s*$"
)


def _examples(program: str) -> dict[str, list[tuple[str, int]]]:
    """(name/arity) -> up to EXAMPLES (statement, sid) pairs, following the `% s<sid>:` comments."""
    out: dict[str, list[tuple[str, int]]] = {}
    sid = -1
    for line in program.splitlines():
        m = re.match(r"% s(\d+):", line)
        if m:
            sid = int(m.group(1))
            continue
        if not line.strip() or line.startswith("%"):
            continue
        try:
            sigs = statement_signatures(line)
        except ValueError:
            continue
        for name, arity in sigs:
            rows = out.setdefault(f"{name}/{arity}", [])
            if len(rows) < EXAMPLES:
                rows.append((line, sid))
    return out


def parse_reply(text: str, expected: dict[str, int]) -> dict[str, dict[str, str]]:
    """Keep lines whose name/arity is expected and whose role count equals the arity."""
    out: dict[str, dict[str, str]] = {}
    for line in text.splitlines():
        m = _LINE_RE.match(line)
        if not m:
            continue
        key = f"{m.group(1)}/{m.group(2)}"
        roles = [r.strip() for r in m.group(4).split(",") if r.strip()]
        if key not in expected or m.group(3) != m.group(1) or len(roles) != int(m.group(2)):
            continue
        if not all(re.fullmatch(r"[A-Z][A-Za-z0-9_]*", r) for r in roles):
            continue
        out[key] = {"signature": f"{m.group(1)}({','.join(roles)})", "gloss": m.group(5)}
    return out


def describe(program: str, sentences: list[str], workdir: Path,
             label: str = "theory") -> dict[str, dict[str, str]]:
    examples = _examples(program)
    keys = sorted(examples)
    roles: dict[str, dict[str, str]] = {}
    for start in range(0, len(keys), BATCH):
        group = keys[start:start + BATCH]
        blocks = []
        for key in group:
            lines = [key]
            for stmt, sid in examples[key]:
                text = sentences[sid][:200] if 0 <= sid < len(sentences) else "(sentence unknown)"
                lines.append(f"  {stmt}\n    from: {text}")
            blocks.append("\n".join(lines))
        res = complete(
            PROMPT.format(examples=EXAMPLES, predicates="\n".join(blocks)),
            workdir, label=f"roles-{label}-{start}",
        )
        found = parse_reply(res.text, {k: int(k.rsplit("/", 1)[1]) for k in group}) if res.ok else {}
        roles.update(found)
        print(f"roles {start}: {len(group)} predicates, {len(found)} described", flush=True)
    return roles


def main() -> None:
    ap = argparse.ArgumentParser(description="Write argument-role descriptions for a program's predicates.")
    ap.add_argument("--title", required=True)
    ap.add_argument("--program", help="ASP file (default asp/<title>.lp)")
    ap.add_argument("--source", choices=["decontext", "original"], default="decontext")
    args = ap.parse_args()
    program_path = Path(args.program or f"asp/{args.title}.lp")
    _, sentences = load_page(args.title, args.source)
    work = Path("data/work")
    work.mkdir(parents=True, exist_ok=True)
    roles = describe(program_path.read_text(), sentences, work, program_path.stem)
    out = program_path.with_suffix(".roles.json")
    out.write_text(json.dumps(roles, indent=1, ensure_ascii=False) + "\n")
    print(f"{len(roles)} predicates described -> {out}")


if __name__ == "__main__":
    main()
