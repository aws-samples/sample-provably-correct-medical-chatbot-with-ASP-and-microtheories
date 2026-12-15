"""Helpers for working with ASP text: parsing, predicate inventory, renaming, safety checks.

Predicates are identified by `(name, arity)`. Only plain rules and facts are accepted from the
LLM; directives such as `#script`, `#include` and `#show` are refused.
"""

from __future__ import annotations

import re

import clingo
from clingo import ast

_STR_RE = re.compile(r'"(?:[^"\\]|\\.)*"')
_CONST_RE = re.compile(r"\b([a-z][A-Za-z0-9_]*)\b")

Sig = tuple[str, int]


def _quiet(*_args) -> None:
    return None


def parse_rules(text: str) -> list[ast.AST]:
    """Parse text into rule nodes. Raises ValueError on a syntax error or any non-rule statement."""
    nodes: list[ast.AST] = []
    try:
        ast.parse_string(text, nodes.append, logger=_quiet)
    except RuntimeError as exc:
        raise ValueError(f"syntax error: {exc}") from exc
    rules = [n for n in nodes if n.ast_type != ast.ASTType.Program]
    for n in rules:
        if n.ast_type != ast.ASTType.Rule:
            raise ValueError(f"only rules and facts are allowed, got {n.ast_type.name}")
    return rules


def _atom_function(sym: ast.AST) -> ast.AST | None:
    while sym.ast_type == ast.ASTType.UnaryOperation:
        sym = sym.argument
    return sym if sym.ast_type == ast.ASTType.Function else None


class _Collect(ast.Transformer):
    def __init__(self) -> None:
        super().__init__()
        self.sigs: set[Sig] = set()

    def visit_SymbolicAtom(self, node: ast.AST) -> ast.AST:
        fn = _atom_function(node.symbol)
        if fn is not None:
            self.sigs.add((fn.name, len(fn.arguments)))
        return node


def signatures(rules: list[ast.AST]) -> set[Sig]:
    collector = _Collect()
    for r in rules:
        collector(r)
    return collector.sigs


class _Rename(ast.Transformer):
    def __init__(self, mapping: dict[Sig, str]) -> None:
        super().__init__()
        self.mapping = mapping

    def _rename(self, sym: ast.AST) -> ast.AST:
        if sym.ast_type == ast.ASTType.UnaryOperation:
            return sym.update(argument=self._rename(sym.argument))
        if sym.ast_type == ast.ASTType.Function:
            new = self.mapping.get((sym.name, len(sym.arguments)))
            return sym.update(name=new) if new else sym
        return sym

    def visit_SymbolicAtom(self, node: ast.AST) -> ast.AST:
        return node.update(symbol=self._rename(node.symbol))


def rename_statement(stmt: str, mapping: dict[Sig, str]) -> str:
    """Rewrite one statement with predicates renamed. Statement must be valid."""
    rename = _Rename(mapping)
    return " ".join(str(rename(r)) for r in parse_rules(stmt))


def statement_signatures(stmt: str) -> set[Sig]:
    return signatures(parse_rules(stmt))


def check_groundable(stmt: str) -> str | None:
    """None if the statement grounds on its own (catches unsafe variables), else the reason."""
    ctl = clingo.Control(["0"], logger=_quiet)
    try:
        ctl.add("base", [], stmt)
        ctl.ground([("base", [])])
    except RuntimeError as exc:
        return f"clingo: {str(exc).splitlines()[0]}"
    return None


_DIGIT_NAME_RE = re.compile(r"(?<![\w.])\d+[A-Za-z_]\w*")


def digit_name_error(stmt: str) -> str | None:
    """A constant such as `2018_2019` or `2nd_century` starts with a digit, which ASP rejects."""
    m = _DIGIT_NAME_RE.search(_STR_RE.sub('""', stmt))
    return f"a name must start with a letter, not a digit: {m.group(0)}" if m else None


_NUMERAL_RE = re.compile(r"^\d+(\.\d+)?$")
_BARE_DECIMAL_RE = re.compile(r"(?<![\w.])\d+\.\d+(?![\w.])")

# clingo has integers only. A decimal is stored as an integer with the scale in its unit:
# 7.8 mmol/L is `78,tenth_mmol_per_l`. With no unit the scale word stands alone: `28,tenths`.
SCALE_PLACES = {"tenth": 1, "hundredth": 2, "thousandth": 3}
_SCALE = "|".join(SCALE_PLACES)
SCALE_WORDS = frozenset(f"{word}s" for word in SCALE_PLACES)
_SCALED_UNIT_RE = re.compile(rf"^(?:{_SCALE})_(?=[A-Za-z])")
_SCALED_RE = re.compile(rf"(?<![\w.])((?:\d+\s*,\s*)+)({_SCALE})(?:s\b|_(?=[A-Za-z]))")
_DECIMAL_HELP = (
    "ASP has integers only, so write a decimal as a scaled integer with the scale in the unit: "
    "7.8 mmol_per_l is 78,tenth_mmol_per_l and 0.25 percent is 25,hundredth_percent; with no "
    "unit use tenths, hundredths or thousandths, as in 28,tenths for 2.8"
)


def decimal_error(stmt: str) -> str | None:
    """A decimal, quoted or bare, has to be written as a scaled integer.

    A quoted numeral is a string: clingo orders `"11.1"` before `"7.8"` and cannot add to it.
    A bare `7.8` is a syntax error.
    """
    for text in re.findall(r'"((?:[^"\\]|\\.)*)"', stmt):
        if _NUMERAL_RE.match(text):
            return f'"{text}" is quoted text, not a number. {_DECIMAL_HELP}'
    m = _BARE_DECIMAL_RE.search(_STR_RE.sub('""', stmt))
    return f"{m.group(0)} is not a number in ASP. {_DECIMAL_HELP}" if m else None


def quoted_text_error(stmt: str) -> str | None:
    """Quoted strings are not allowed: words belong in constants, numbers are integers."""
    for text in re.findall(r'"((?:[^"\\]|\\.)*)"', stmt):
        return f"quoted text is not allowed, use constants: \"{text[:40]}\""
    return None


def _decimal(digits: str, places: int) -> str:
    digits = digits.rjust(places + 1, "0")
    return f"{digits[:-places]}.{digits[-places:]}"


def unscale(text: str) -> str:
    """Write the scaled integers of a term back as decimals, for a reader.

    A single integer before a scaled unit is converted and the scale is taken off the unit.
    After `between` every integer up to the unit is converted (a range, or a range of pairs).
    Several integers before a scaled unit with no `between` are left as they are: they may be
    a range returned without the word (`2,30,tenth_percent` is 0.2 to 3.0) or a year and a
    value (`1980,47,tenth_percent`), and the text alone does not say which.

    >>> unscale("prevalence(diabetes_mellitus,adults,88,tenth_percent)")
    'prevalence(diabetes_mellitus,adults,8.8,percent)'
    >>> unscale("plasma_glucose(between,78,111,tenth_mmol_per_l)")
    'plasma_glucose(between,7.8,11.1,mmol_per_l)'
    >>> unscale("25,hundredth_percent; 1980,47,tenth_percent; 13,tenths")
    '0.25,percent; 1980,47,tenth_percent; 1.3'
    >>> unscale("risk(cvd,10,years,at_least,75,tenth_percent)")
    'risk(cvd,10,years,at_least,7.5,percent)'
    """
    def repl(m: re.Match) -> str:
        places = SCALE_PLACES[m.group(2)]
        numbers = re.findall(r"\d+", m.group(1))
        if len(numbers) > 1 and not re.search(r"between\s*,\s*$", m.string[:m.start()]):
            return m.group(0)
        shown = [_decimal(n, places) for n in numbers]
        return ",".join(shown) + ("" if m.group(0).endswith("s") else ",")

    return _SCALED_RE.sub(repl, text)


MAX_CONSTANT_WORDS = 4
# A name starts with a lower-case letter and may contain capitals after it (`mmHg`).
_NAME_USE_RE = re.compile(r"(?<![\w])(-?)([a-z][A-Za-z0-9_]*)(\s*\()?")


def constants_in(stmt: str) -> list[str]:
    """Constant names used as arguments (not predicate or function names) in one statement."""
    out: list[str] = []
    for _neg, name, call in _NAME_USE_RE.findall(_STR_RE.sub('""', stmt)):
        if not call and name != "not":
            out.append(name)
    return out


def long_constant_error(stmt: str) -> str | None:
    """A constant of more than MAX_CONSTANT_WORDS words is a frozen phrase, not a name.

    `risk_of_type_2_diabetes_in_women_with_history_of_gestational_diabetes` cannot be matched
    piecewise by any query. The claim has to be split into arguments and statements instead.
    """
    for name in constants_in(stmt):
        # type_1_diabetes: 2 words. The scale of a unit (tenth_mmol_per_l) is not counted.
        words = [w for w in _SCALED_UNIT_RE.sub("", name).split("_") if w and not w.isdigit()]
        if len(words) > MAX_CONSTANT_WORDS:
            return (f"constant has {len(words)} words, at most {MAX_CONSTANT_WORDS} allowed; split "
                    f"it into arguments or statements: {name}")
    return None


# Words that make a number inside a name a quantity. `type_2_diabetes`, `interleukin_6` and
# `covid_19` carry a number as part of a name and are left alone. So is a rate's denominator
# (`per_10000`), which is a unit like percent.
_COMPARISON_BEFORE = frozenset(
    ["above", "below", "over", "under", "least", "most", "than", "exceeding", "aged", "between", "within"]
)
_UNIT_AFTER = frozenset(
    ["g", "mg", "mcg", "kg", "ml", "l", "dl", "mmol", "mol", "mmhg", "percent", "pct", "years", "year", "yr", "months", "month", "weeks", "week", "days", "day", "hours", "hour", "minutes", "min", "times", "fold", "iu", "units", "cm", "mm", "km", "bpm", "kcal", "points", "plus"]
)


def quantity_in_name(name: str) -> bool:
    """True if a name has an amount, threshold or range written into it.

    >>> [quantity_in_name(n) for n in ("sodium_intake_3_g_day", "men_above_50", "adults_18_plus")]
    [True, True, True]
    >>> [quantity_in_name(n) for n in ("older_adults_60_to_80", "cvd_risk_10_year_range", "over_60")]
    [True, True, True]
    >>> [quantity_in_name(n) for n in ("type_2_diabetes", "interleukin_6", "covid_19", "aha_2025")]
    [False, False, False, False]
    >>> [quantity_in_name(n) for n in ("type_1_5_diabetes", "per_10000", "type_2_most_common", "mmHg")]
    [False, False, False, False]
    """
    tokens = [t.lower() for t in name.split("_") if t]
    for i, tok in enumerate(tokens):
        if not tok.isdigit():
            continue
        before = tokens[i - 1] if i else ""
        after = tokens[i + 1] if i + 1 < len(tokens) else ""
        if before in _COMPARISON_BEFORE or after in _UNIT_AFTER:
            return True
        if after == "to" and i + 2 < len(tokens) and tokens[i + 2].isdigit():
            return True
    return False


def quantity_name_error(stmt: str) -> str | None:
    """A number with its unit or comparison belongs in arguments, not inside a name.

    `sodium_intake_3_g_day` is a symbol like any other: nothing can compare its 3 with a 6, or
    find it from a question about sodium intake. Applies to constants and to predicate names.
    """
    for _neg, name, _call in _NAME_USE_RE.findall(_STR_RE.sub('""', stmt)):
        if quantity_in_name(name):
            return (f"a quantity is written inside the name {name}; write the number as an integer "
                    f"argument, with its unit and any comparison (above, below, at_least) as "
                    f"separate constants, e.g. sodium_intake(above,3,g,daily), or for a group the group and "
                    f"then its restriction: men,age(above,50,years)")
    return None


_INTEGER_RE = re.compile(r"(?<![\w.])\d+(?![\w.])")


def quantity_condition_error(stmt: str) -> str | None:
    """A number in a rule's condition is a definition or threshold that should be a fact.

    `impaired_fasting_glucose(P) :- fasting_glucose(P,between,61,69,tenth_mmol_per_l).` reads
    well, but no fact in the program gives anyone's fasting glucose, so the rule never applies,
    and a question cannot ask for the 61 and the 69: a query matches facts and rule heads, not
    conditions. The same goes for `p(X) :- systolic(X,S), S >= 180.` A condition under `not`
    is exempt, which covers the default `A :- not -A.` that `usually(A)` compiles to.
    """
    for rule in parse_rules(stmt):
        for literal in rule.body:
            text = str(literal)
            if not text.startswith("not ") and _INTEGER_RE.search(text):
                return (f"a number is in a rule condition ({text}); no fact gives such a "
                        f"measurement, so the rule never applies and the number cannot be asked "
                        f"for. Write a definition, threshold or quantified condition as a fact "
                        f"with the quantity as a term, e.g. defined_as(impaired_fasting_glucose,"
                        f"fasting_glucose(between,61,69,tenth_mmol_per_l)).")
    return None


def check_statement(stmt: str) -> str | None:
    """Return None if the statement is acceptable, else the reason it is rejected."""
    if not _STR_RE.sub('""', stmt).rstrip().endswith("."):
        return "does not end with a period"
    reason = digit_name_error(stmt) or decimal_error(stmt)
    if reason:
        return reason
    try:
        parse_rules(stmt)
    except ValueError as exc:
        return str(exc)
    return (quoted_text_error(stmt) or long_constant_error(stmt) or quantity_name_error(stmt)
            or quantity_condition_error(stmt) or check_groundable(stmt))


_VAR_RE = re.compile(r"(?<![\w])[A-Z_]\w*")


def _is_yesno_head(head: ast.AST) -> bool:
    """True for a head of the form ans(yes), ans(no) or ans(possible)."""
    if head.ast_type != ast.ASTType.Literal or head.atom.ast_type != ast.ASTType.SymbolicAtom:
        return False
    sym = head.atom.symbol
    if sym.ast_type != ast.ASTType.Function or sym.name != "ans" or len(sym.arguments) != 1:
        return False
    arg = sym.arguments[0]
    if arg.ast_type == ast.ASTType.SymbolicTerm:
        val = arg.symbol
        return val.type == clingo.SymbolType.Function and val.name in {"yes", "no", "possible"} and not val.arguments
    return arg.ast_type == ast.ASTType.Function and arg.name in {"yes", "no", "possible"} and not arg.arguments


def yesno_rule_error(rule: ast.AST) -> str | None:
    """A yes/no answer must rest on direct support: a non-empty body of positive, ground atoms.

    Each body atom is then a specific fact (or a negated fact such as `-p(a,b)`) that must be in
    the program, so a variable match on an unrelated fact or the absence of a fact cannot answer.
    """
    if not _is_yesno_head(rule.head):
        return None
    if not rule.body:
        return "ans(yes)/ans(no)/ans(possible) needs at least one condition"
    for lit in rule.body:
        if lit.ast_type != ast.ASTType.Literal or lit.atom.ast_type != ast.ASTType.SymbolicAtom:
            return "ans(yes)/ans(no)/ans(possible) conditions must be plain atoms"
        if lit.sign != ast.Sign.NoSign:
            return "ans(yes)/ans(no)/ans(possible) conditions must not use 'not'"
        if _VAR_RE.search(_STR_RE.sub('""', str(lit))):
            return "ans(yes)/ans(no)/ans(possible) conditions must be ground (no variables)"
    return None


def fact_key(stmt: str) -> tuple[str, bool] | None:
    """For a ground fact return (atom text, is_negated); None for rules and non-ground facts."""
    s = stmt.strip()
    if ":-" in s or _VAR_RE.search(_STR_RE.sub('""', s)):
        return None
    neg = s.startswith("-")
    return s.lstrip("-").rstrip(".").strip(), neg


def contradictions(statements: list[str]) -> set[str]:
    """The ground atoms that are stated both as a fact and as a negated fact."""
    seen: dict[str, set[bool]] = {}
    for stmt in statements:
        key = fact_key(stmt)
        if key:
            seen.setdefault(key[0], set()).add(key[1])
    return {k for k, v in seen.items() if len(v) == 2}


class _RenameConstants(ast.Transformer):
    def __init__(self, mapping: dict[str, str]) -> None:
        super().__init__()
        self.mapping = mapping

    def visit_SymbolicTerm(self, node: ast.AST) -> ast.AST:
        sym = node.symbol
        if sym.type == clingo.SymbolType.Function and not sym.arguments and sym.name in self.mapping:
            return node.update(symbol=clingo.Function(self.mapping[sym.name], [], sym.positive))
        return node


def rename_constants(stmt: str, mapping: dict[str, str]) -> str:
    """Rewrite one statement with constants renamed. Predicate names are never touched, so a
    predicate and a constant that share a name stay apart. Statement must be valid.

    >>> rename_constants("-p(a,b) :- q(a), not r(f(a),p).", {"a": "z", "p": "y"})
    '-p(z,b) :- q(z); not r(f(z),y).'
    """
    rename = _RenameConstants(mapping)
    return " ".join(str(rename(r)) for r in parse_rules(stmt))


def drop_contradictions(statements: list[str]) -> tuple[list[str], list[str]]:
    """Remove ground facts that appear both positive and negated. Returns (kept, dropped)."""
    clash = contradictions(statements)
    kept, dropped = [], []
    for stmt in statements:
        key = fact_key(stmt)
        (dropped if key and key[0] in clash else kept).append(stmt)
    return kept, dropped


QUALIFIERS = {"possibly", "usually"}
_ATOM_TEXT_RE = re.compile(r"^-?[a-z][A-Za-z0-9_]*(\(.*\))?$", re.DOTALL)


def _negate(atom: str) -> str:
    return atom[1:] if atom.startswith("-") else f"-{atom}"


def compile_qualifiers(stmt: str) -> list[str]:
    """Turn a qualifier wrapper into plain ASP; any other statement is returned unchanged.

    - `possibly(A).`   becomes the choice rule `{ A }.` A is then true in some answer sets and
      false in others: possible (brave), but not certain (cautious).
    - `usually(A).`    becomes the default `A :- not -A.` A holds unless its classical negation
      is known, so an explicit `-A` defeats it.
    A rule body carries over: `usually(p(X)) :- q(X).` becomes `p(X) :- q(X), not -p(X).`
    """
    rules = parse_rules(stmt)
    out: list[str] = []
    for rule in rules:
        head = rule.head
        wrapper = None
        if head.ast_type == ast.ASTType.Literal and head.atom.ast_type == ast.ASTType.SymbolicAtom:
            sym = head.atom.symbol
            if sym.ast_type == ast.ASTType.Function and sym.name in QUALIFIERS:
                wrapper = sym
        if wrapper is None:
            out.append(str(rule))
            continue
        if len(wrapper.arguments) != 1 or head.sign != ast.Sign.NoSign:
            raise ValueError(f"{wrapper.name} takes exactly one atom")
        inner = str(wrapper.arguments[0])
        if not _ATOM_TEXT_RE.match(inner) or any(q + "(" in inner for q in QUALIFIERS):
            raise ValueError(f"{wrapper.name} must wrap a single plain atom, got {inner}")
        body = [str(lit) for lit in rule.body]
        if wrapper.name == "possibly":
            out.append("{ " + inner + " }" + (" :- " + ", ".join(body) if body else "") + ".")
        else:
            out.append(inner + " :- " + ", ".join([*body, f"not {_negate(inner)}"]) + ".")
    for r in out:
        if any(name in QUALIFIERS for name, _ in signatures(parse_rules(r))):
            raise ValueError("a qualifier wrapper may only be used as a rule head")
    return out


def inventory(statements: list[str]) -> dict[Sig, tuple[int, str]]:
    """Map each predicate to (number of statements using it, one example statement)."""
    out: dict[Sig, tuple[int, str]] = {}
    for stmt in statements:
        try:
            sigs = statement_signatures(stmt)
        except ValueError:
            continue
        for sig in sigs:
            count, example = out.get(sig, (0, stmt))
            out[sig] = (count + 1, example)
    return out


def entity_names(statements: list[str], predicate_names: set[str]) -> set[str]:
    names: set[str] = set()
    for stmt in statements:
        for c in _CONST_RE.findall(_STR_RE.sub('""', stmt)):
            if c not in predicate_names and c != "not":
                names.add(c)
    return names
