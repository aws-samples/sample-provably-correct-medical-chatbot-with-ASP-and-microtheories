"""Fail when a catalog source file no longer matches its pinned Wikipedia metadata."""

from __future__ import annotations

import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SENTENCES = ROOT / "data" / "sentences"
CATALOG = ROOT / "data" / "medicine_pages.json"


def verify() -> list[str]:
    errors: list[str] = []
    catalog = json.loads(CATALOG.read_text(encoding="utf-8"))
    for page in catalog["pages"]:
        page_id = page["id"]
        source_path = SENTENCES / f"{page_id}.txt"
        metadata_path = SENTENCES / f"{page_id}.source.json"
        if not source_path.exists() or not metadata_path.exists():
            errors.append(f"{page_id}: source text or metadata is missing")
            continue
        metadata = json.loads(metadata_path.read_text(encoding="utf-8"))
        revision = metadata.get("revision")
        digest = hashlib.sha256(source_path.read_bytes()).hexdigest()
        if not isinstance(revision, int) or revision <= 0:
            errors.append(f"{page_id}: revision must be a positive integer")
        if metadata.get("sha256") != digest:
            errors.append(f"{page_id}: source sha256 does not match pinned metadata")
        if revision and f"oldid={revision}" not in str(metadata.get("url", "")):
            errors.append(f"{page_id}: source URL does not identify the pinned revision")
        if metadata.get("title") != page["wikipedia_title"]:
            errors.append(f"{page_id}: source title does not match the page catalog")
    return errors


def main() -> int:
    errors = verify()
    if errors:
        print("\n".join(errors))
        return 1
    print("source metadata: all catalog revisions and hashes verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
