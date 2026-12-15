"""Free (no LLM) vocabulary audit of an ASP program: how many predicates and constants exist,
how many are used once, and how long the constants are. Usage: python scripts/vocab_audit.py asp/diabetes.lp
"""
import collections
import sys
from pathlib import Path

from aspmed.asp import constants_in, inventory

prog = Path(sys.argv[1] if len(sys.argv) > 1 else "asp/diabetes.lp").read_text()
stmts = [ln for ln in prog.splitlines() if ln.strip() and not ln.startswith("%")]
inv = inventory(stmts)
const_count: collections.Counter = collections.Counter()
for s in stmts:
    for c in set(constants_in(s)):
        const_count[c] += 1
words = collections.Counter(len([w for w in c.split("_") if w and not w.isdigit()]) for c in const_count)
print(f"statements {len(stmts)}; rules {sum(1 for s in stmts if ':-' in s)}")
print(f"predicates {len(inv)}; used once {sum(1 for v in inv.values() if v[0] == 1)}")
print(f"constants {len(const_count)}; used once {sum(1 for v in const_count.values() if v == 1)}")
print("constant words:", " ".join(f"{k}:{v}" for k, v in sorted(words.items())))
print(f"constants with >4 words: {sum(v for k, v in words.items() if k > 4)}")
