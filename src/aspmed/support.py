"""Show an answer in clingo: the `ans(...)` atoms and the theory statements behind them.

`aspmed.query.run_query` returns terms. This module turns them back into the atoms clingo
derived, and finds which statements of the theory made the query's conditions true. For each
rule of the query, every positive condition is recorded each time the rule's body holds; the
recorded atoms are then looked up among the heads of the theory's statements. Nothing here
calls an LLM, and nothing is written to the theory.
"""

from __future__ import annotations

import math
import multiprocessing as mp
import re
from dataclasses import dataclass, field

import clingo
from clingo import ast

from aspmed.query import (
    SOLVE_GATE,
    SOLVE_MAX_MODELS,
    SOLVE_MEMORY_MB,
    SOLVE_TIMEOUT_SECONDS,
)

MAX_SUPPORT = 60
_AUX = "__support"
_COMMENT_RE = re.compile(r"^% s(\d+):\s?(.*)$")
_VARIABLE_RE = re.compile(r"(?<![A-Za-z0-9_])_*[A-Z][A-Za-z0-9_]*")


@dataclass
class Sentence:
    sid: int
    text: str
    statements: list[str] = field(default_factory=list)


def sentences_of(program: str) -> list[Sentence]:
    """The theory as its sentences, each with the statements written under its comment."""
    out: list[Sentence] = []
    for line in program.splitlines():
        found = _COMMENT_RE.match(line)
        if found:
            out.append(Sentence(int(found.group(1)), found.group(2)))
        elif line.strip() and not line.startswith("%") and out:
            out[-1].statements.append(line.strip())
    return out


def head_of(statement: str) -> str:
    """What a statement asserts, without its condition, braces, final period or spaces:
    `{ p(a) } :- q.` and `p(a) :- not -p(a).` both give `p(a)`."""
    head = statement.split(":-", 1)[0].strip().rstrip(".").strip()
    if head.startswith("{") and head.endswith("}"):
        head = head[1:-1]
    return "".join(head.split())


def answer_atoms(terms: list[str]) -> list[dict]:
    """The returned terms as the atoms clingo derived. A term marked `possible: ` holds in some
    answer sets only."""
    out = []
    for term in terms:
        possible = term.startswith("possible: ")
        out.append({"atom": f"ans({term.removeprefix('possible: ')}).", "certain": not possible})
    return out


class _NameAnonymous(ast.Transformer):
    """Give each `_` a name, so that the atom it stands in can be recorded."""

    def __init__(self) -> None:
        self.count = 0

    def visit_Variable(self, node: ast.AST) -> ast.AST:  # the name clingo's visitor looks for
        if node.name != "_":
            return node
        self.count += 1
        return ast.Variable(node.location, f"_Anon{self.count}")


def _recording_rules(query: str) -> list[str]:
    """One rule per positive condition of each query rule: it records the condition's atom
    whenever the whole body of that rule holds."""
    rules: list[str] = []
    namer = _NameAnonymous()

    def visit(node: ast.AST) -> None:
        if node.ast_type != ast.ASTType.Rule or not node.body:
            return
        body: list[str] = []
        atoms: list[str] = []
        for literal in node.body:
            positive = (
                literal.ast_type == ast.ASTType.Literal
                and literal.sign == ast.Sign.NoSign
                and literal.atom.ast_type == ast.ASTType.SymbolicAtom
            )
            if positive:
                literal = namer.visit(literal)
                atoms.append(str(literal.atom.symbol))
            body.append(str(literal))
        for atom in atoms:
            rules.append(f"{_AUX}({atom}) :- {', '.join(body)}.")

    try:
        ast.parse_string(query, visit)
    except RuntimeError:
        return []
    return rules


def _recorded_worker(program: str, mode: str, send, memory_mb: int, max_models: int) -> None:
    """Compute support atoms in a disposable process with the query solver's limits."""
    try:
        import resource

        memory = memory_mb * 1024 * 1024
        resource.setrlimit(resource.RLIMIT_AS, (memory, memory))
        cpu = max(1, math.ceil(SOLVE_TIMEOUT_SECONDS) + 1)
        resource.setrlimit(resource.RLIMIT_CPU, (cpu, cpu + 1))
        ctl = clingo.Control([f"--enum-mode={mode}", "0"], logger=lambda _code, _msg: None)
        ctl.add("base", [], program)
        ctl.ground([("base", [])])
        last: list = []
        count = 0
        with ctl.solve(yield_=True) as handle:
            for model in handle:
                count += 1
                if count > max_models:
                    handle.cancel()
                    send.send(("error", []))
                    return
                last = model.symbols(atoms=True)
            result = handle.get()
        if result.unsatisfiable:
            send.send(("error", []))
        else:
            send.send(("ok", [str(s.arguments[0]) for s in last
                                if s.name == _AUX and len(s.arguments) == 1]))
    except Exception:  # noqa: BLE001 - support is optional and the process boundary is untrusted
        send.send(("error", []))
    finally:
        send.close()


def _recorded(program: str, mode: str) -> set[str] | None:
    if not SOLVE_GATE.acquire(timeout=SOLVE_TIMEOUT_SECONDS):
        return None
    try:
        receive, send = mp.get_context("spawn").Pipe(duplex=False)
        process = mp.get_context("spawn").Process(
            target=_recorded_worker,
            args=(program, mode, send, SOLVE_MEMORY_MB, SOLVE_MAX_MODELS),
            daemon=True,
        )
        process.start()
        send.close()
        try:
            if not receive.poll(SOLVE_TIMEOUT_SECONDS):
                process.terminate()
                process.join(timeout=1)
                if process.is_alive():
                    process.kill()
                    process.join(timeout=1)
                return None
            kind, atoms = receive.recv()
            process.join(timeout=1)
            return set(atoms) if kind == "ok" else None
        except EOFError:
            process.join(timeout=1)
            return None
        finally:
            receive.close()
    finally:
        SOLVE_GATE.release()


def supporting_statements(program: str, query: str) -> list[dict]:
    """The atoms that made the query's conditions true, each with the theory statements that
    assert it and their sentences.

    Each entry is `{"atom", "certain", "statements": [{"sid", "sentence", "statement"}]}`.
    `certain` is False for an atom that holds in some answer sets only (a `{ p }.` possibility).
    An atom that no statement asserts directly was derived by a rule; the rules with that
    predicate in the head are listed for it instead, marked `"rule": True`.
    """
    rules = _recording_rules(query)
    if not rules:
        return []
    full = "\n".join([program, query, *rules])
    brave = _recorded(full, "brave")
    if not brave:
        return []
    cautious = _recorded(full, "cautious") or set()
    by_head: dict[str, list[tuple[Sentence, str]]] = {}
    for sentence in sentences_of(program):
        for statement in sentence.statements:
            by_head.setdefault(head_of(statement), []).append((sentence, statement))
    out = []
    for atom in sorted(brave)[:MAX_SUPPORT]:
        found = [(s, st, False) for s, st in by_head.get(atom, [])]
        if not found:
            name = atom.split("(", 1)[0]
            found = [(s, st, True) for head, pairs in by_head.items()
                     if head.split("(", 1)[0] == name and _VARIABLE_RE.search(head)
                     for s, st in pairs]
        out.append({
            "atom": atom,
            "certain": atom in cautious,
            "statements": [
                {"sid": s.sid, "sentence": s.text, "statement": st, **({"rule": True} if rule else {})}
                for s, st, rule in found
            ],
        })
    return out
