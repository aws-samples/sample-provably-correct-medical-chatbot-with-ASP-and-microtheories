"""Load a page's sentences: the originals, or their decontextualized rewrites."""

from __future__ import annotations

import json
from pathlib import Path

BANNER_PREFIXES = ("This is an accepted version of this page",)
SENTENCES_DIR = Path("data/sentences")


def load_sentences(path: Path) -> list[str]:
    lines = [ln.strip() for ln in path.read_text(encoding="utf-8").splitlines()]
    return [ln for ln in lines if ln and not ln.startswith(BANNER_PREFIXES)]


def load_page(title: str, source: str = "decontext") -> tuple[list[str], list[str]]:
    """Return (originals, texts). `texts` are what the pipeline reads: the decontextualized
    rewrites when `source` is "decontext", else the originals."""
    originals = load_sentences(SENTENCES_DIR / f"{title}.txt")
    if source == "original":
        return originals, originals
    rows = [
        json.loads(ln)
        for ln in (SENTENCES_DIR / f"{title}.decontext.jsonl").read_text("utf-8").splitlines()
        if ln.strip()
    ]
    if [r["original"] for r in rows] != originals:
        raise SystemExit(
            f"{title}.decontext.jsonl does not match {title}.txt; run aspmed.decontext again"
        )
    return originals, [r["text"] for r in rows]
