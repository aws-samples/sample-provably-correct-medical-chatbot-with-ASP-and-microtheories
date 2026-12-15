"""Discover WikiProject Medicine articles and build one into an aspmed theory.

The discovery source is the set of talk pages that transclude
`Template:WikiProject Medicine`. Building a page runs the existing pipeline in order:
Wikipedia -> decontextualized sentences -> grounded QA pairs -> ASP -> predicate roles.
Completed stages are reused, so the command can be run again after a failure.

Examples:

    uv run aspmed-page discover --limit 20
    uv run aspmed-page add "Stroke"
    uv run aspmed-page top --only stroke chronic_obstructive_pulmonary_disease
"""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
import time
import unicodedata
from collections.abc import Callable
from dataclasses import dataclass
from datetime import UTC, datetime
from pathlib import Path

import requests

from aspmed.kiro import ledger_total_for
from aspmed.llm import bedrock_totals

API = "https://en.wikipedia.org/w/api.php"
PROJECT_TEMPLATE = "Template:WikiProject Medicine"
USER_AGENT = "aspmed/0.1 (medical theory research prototype)"
DEFAULT_CATALOG = Path("data/medicine_pages.json")
STAGES = ("fetch", "decontext", "qa", "formalize", "roles")


@dataclass(frozen=True)
class Page:
    title: str
    page_id: str
    topic: str
    main_constant: str | None = None


def page_id(title: str) -> str:
    """A stable snake_case id for an English Wikipedia title."""
    text = unicodedata.normalize("NFKD", title).encode("ascii", "ignore").decode().lower()
    text = re.sub(r"[^a-z0-9]+", "_", text).strip("_")
    if not text or not text[0].isalpha():
        raise ValueError(f"cannot make a page id from {title!r}")
    return text


def _session(session: requests.Session | None) -> requests.Session:
    if session is not None:
        return session
    made = requests.Session()
    made.headers["User-Agent"] = USER_AGENT
    return made


def _get_json(client: requests.Session, params: dict) -> dict:
    """Call MediaWiki, respecting Retry-After when its public API throttles us."""
    for attempt in range(5):
        response = client.get(API, params=params, timeout=30)
        if getattr(response, "status_code", 200) not in {429, 502, 503, 504}:
            response.raise_for_status()
            return response.json()
        if attempt == 4:
            response.raise_for_status()
        delay = int(getattr(response, "headers", {}).get("Retry-After", 2 ** attempt))
        time.sleep(min(delay, 30))
    raise RuntimeError("unreachable")


def medicine_articles(*, limit: int | None = None,
                      session: requests.Session | None = None) -> list[str]:
    """Article titles whose talk pages transclude WikiProject Medicine.

    MediaWiki's `embeddedin` list is paginated. Talk pages are requested explicitly (namespace 1),
    then the `Talk:` prefix is removed. The API's order is stable but has no medical significance.
    """
    client = _session(session)
    params: dict[str, str | int] = {
        "action": "query", "format": "json", "formatversion": 2,
        "list": "embeddedin", "eititle": PROJECT_TEMPLATE, "einamespace": 1, "eilimit": "max",
    }
    out: list[str] = []
    while True:
        data = _get_json(client, params)
        for row in data.get("query", {}).get("embeddedin", []):
            title = row.get("title", "")
            if title.startswith("Talk:"):
                out.append(title.removeprefix("Talk:"))
                if limit is not None and len(out) >= limit:
                    return out
        continuation = data.get("continue", {}).get("eicontinue")
        if not continuation:
            return out
        params["eicontinue"] = continuation


def medicine_memberships(titles: list[str], *,
                         session: requests.Session | None = None) -> set[str]:
    """The titles in one MediaWiki batch whose talk pages carry the project template."""
    client = _session(session)
    tagged: set[str] = set()
    for start in range(0, len(titles), 50):
        talk = [f"Talk:{title}" for title in titles[start:start + 50]]
        params = {
            "action": "query", "format": "json", "formatversion": 2, "redirects": 1,
            "prop": "templates", "titles": "|".join(talk), "tllimit": "max",
            "tltemplates": PROJECT_TEMPLATE,
        }
        pages = _get_json(client, params).get("query", {}).get("pages", [])
        tagged.update(page["title"].removeprefix("Talk:") for page in pages
                      if page.get("templates") and page.get("title", "").startswith("Talk:"))
    return tagged


def is_medicine_article(title: str, *, session: requests.Session | None = None) -> bool:
    """Whether the article's talk page transcludes `Template:WikiProject Medicine`."""
    return title in medicine_memberships([title], session=session)


def load_catalog(path: Path = DEFAULT_CATALOG) -> list[Page]:
    data = json.loads(path.read_text(encoding="utf-8"))
    return [
        Page(
            title=row["wikipedia_title"],
            page_id=row.get("id") or page_id(row["wikipedia_title"]),
            topic=row.get("topic") or row["wikipedia_title"],
            main_constant=row.get("main_constant"),
        )
        for row in data["pages"]
    ]


def build_metadata_path(page: Page) -> Path:
    return Path("asp", f"{page.page_id}.build.json")


def _usage(page_id: str) -> dict:
    return {"kiro_credits": ledger_total_for(page_id), **{f"bedrock_{key}": value
            for key, value in bedrock_totals(label_contains=f"-{page_id}").items()}}


def _record_stage(page: Page, stage: str, before: dict, after: dict, success: bool) -> None:
    path = build_metadata_path(page)
    path.parent.mkdir(parents=True, exist_ok=True)
    data = json.loads(path.read_text()) if path.exists() else {
        "id": page.page_id,
        "title": page.title,
        "topic": page.topic,
        "wikipedia_url": f"https://en.wikipedia.org/wiki/{page.title.replace(' ', '_')}",
        "wikiproject": PROJECT_TEMPLATE,
        "stages": [],
    }
    kiro_credits = round(after["kiro_credits"] - before["kiro_credits"], 6)
    bedrock_input = after["bedrock_input_tokens"] - before["bedrock_input_tokens"]
    bedrock_output = after["bedrock_output_tokens"] - before["bedrock_output_tokens"]
    bedrock_usd = round(after["bedrock_estimated_usd"] - before["bedrock_estimated_usd"], 8)
    data["stages"].append({
        "stage": stage,
        "completed_at": datetime.now(UTC).isoformat(),
        "success": success,
        "backend": os.environ.get("ASPMED_LLM", "kiro") if stage != "fetch" else "none",
        "kiro_credits": kiro_credits,
        "kiro_usd": round(kiro_credits * 0.04, 6),
        "bedrock_input_tokens": bedrock_input,
        "bedrock_output_tokens": bedrock_output,
        "bedrock_estimated_usd": bedrock_usd,
    })
    stages = data["stages"]
    data["costs"] = {
        "kiro_credits": round(sum(row["kiro_credits"] for row in stages), 6),
        "kiro_usd": round(sum(row["kiro_usd"] for row in stages), 6),
        "bedrock_input_tokens": sum(row["bedrock_input_tokens"] for row in stages),
        "bedrock_output_tokens": sum(row["bedrock_output_tokens"] for row in stages),
        "bedrock_estimated_usd": round(sum(row["bedrock_estimated_usd"] for row in stages), 8),
        "bedrock_cost_note": "Estimated from recorded tokens; rates are configurable in ASPMED_BEDROCK_*_USD_PER_MILLION.",
    }
    path.write_text(json.dumps(data, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")


def stage_output(stage: str, page: Page) -> Path:
    return {
        "fetch": Path("data/sentences", f"{page.page_id}.txt"),
        "decontext": Path("data/sentences", f"{page.page_id}.decontext.jsonl"),
        "qa": Path("data/qa", f"{page.page_id}.jsonl"),
        "formalize": Path("asp", f"{page.page_id}.lp"),
        "roles": Path("asp", f"{page.page_id}.roles.json"),
    }[stage]


def stage_complete(stage: str, page: Page) -> bool:
    if not stage_output(stage, page).exists():
        return False
    return stage != "fetch" or Path("data/sentences", f"{page.page_id}.source.json").exists()


def validate_stage(stage: str, page: Page) -> None:
    """Fail the page build rather than promote an incomplete formal theory."""
    output = stage_output(stage, page)
    if not output.exists():
        raise ValueError(f"{stage} did not write {output}")
    if stage == "formalize":
        rejects = Path("asp", f"{page.page_id}.rejects.txt")
        if rejects.exists() and rejects.read_text().strip():
            raise ValueError(f"formalization left rejected statements in {rejects}")


def stage_command(
    stage: str, page: Page, *, splitter: str, fresh: bool,
    update_source: bool = False, accept_source_changes: bool = False,
) -> list[str]:
    python = sys.executable
    commands = {
        "fetch": [python, "-m", "aspmed.wikipedia", "--title", page.title,
                  "--id", page.page_id, "--splitter", splitter],
        "decontext": [python, "-m", "aspmed.decontext", "--title", page.page_id,
                      "--topic", page.topic],
        "qa": [python, "-m", "aspmed.qa_extract", "--title", page.page_id,
               "--topic", page.topic],
        "formalize": [python, "-m", "aspmed.formalize", "--title", page.page_id],
        "roles": [python, "-m", "aspmed.roles", "--title", page.page_id],
    }
    command = commands[stage]
    if stage == "fetch" and update_source:
        command.append("--update-revision")
    if stage == "fetch" and accept_source_changes:
        command.append("--accept-source-changes")
    if stage == "formalize" and page.main_constant:
        command += ["--main-constant", page.main_constant]
    if stage == "formalize" and fresh:
        command.append("--fresh")
    return command


def build_page(
    page: Page,
    *,
    splitter: str = "sat",
    fresh_from: str | None = None,
    stop_after: str = "roles",
    check_project: bool = True,
    dry_run: bool = False,
    update_source: bool = False,
    accept_source_changes: bool = False,
    validate_outputs: bool = True,
    runner: Callable[..., subprocess.CompletedProcess] = subprocess.run,
    session: requests.Session | None = None,
) -> list[str]:
    """Run missing stages for one page and return the stage names that ran.

    With `fresh_from`, that stage and everything after it run even when their outputs exist.
    A formalization reached from a fresh stage receives `--fresh`, so saved batches cannot hide
    the changed input. Without it, the first missing output and every stage after it run.
    """
    if page.page_id != page_id(page.page_id):
        raise ValueError(f"page id must be lowercase snake_case: {page.page_id!r}")
    if check_project and not is_medicine_article(page.title, session=session):
        raise ValueError(f"{page.title!r} is not tagged with {PROJECT_TEMPLATE}")
    if fresh_from is not None and fresh_from not in STAGES:
        raise ValueError(f"unknown stage {fresh_from!r}")
    if stop_after not in STAGES:
        raise ValueError(f"unknown stage {stop_after!r}")
    if update_source and accept_source_changes:
        raise ValueError("source update and source acceptance must be separate invocations")
    if (update_source or accept_source_changes) and fresh_from is not None:
        raise ValueError("source review actions cannot be combined with --fresh-from")

    if update_source or accept_source_changes:
        start = stop = STAGES.index("fetch")
    elif fresh_from is not None:
        start = STAGES.index(fresh_from)
        stop = STAGES.index(stop_after)
    else:
        start = next((i for i, stage in enumerate(STAGES)
                      if not stage_complete(stage, page)), len(STAGES))
        stop = STAGES.index(stop_after)
    if start > stop:
        return []

    ran: list[str] = []
    for i in range(start, stop + 1):
        stage = STAGES[i]
        command = stage_command(
            stage, page, splitter=splitter, fresh=fresh_from is not None,
            update_source=update_source, accept_source_changes=accept_source_changes,
        )
        print(f"[{page.page_id}] {stage}: {' '.join(command)}", flush=True)
        if not dry_run:
            before = _usage(page.page_id)
            try:
                runner(command, check=True)
                if validate_outputs:
                    validate_stage(stage, page)
            except (OSError, subprocess.CalledProcessError, ValueError):
                _record_stage(page, stage, before, _usage(page.page_id), False)
                raise
            _record_stage(page, stage, before, _usage(page.page_id), True)
        ran.append(stage)
    return ran


def _page_from_args(args: argparse.Namespace) -> Page:
    pid = args.page_id or page_id(args.title)
    return Page(args.title, pid, args.topic or args.title, args.main_constant)


def _add_pipeline_args(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--splitter", choices=("sat", "punkt"), default="sat")
    parser.add_argument("--fresh-from", choices=STAGES,
                        help="rerun this stage and every stage after it")
    parser.add_argument("--stop-after", choices=STAGES, default="roles")
    parser.add_argument("--skip-project-check", action="store_true",
                        help="allow a page not tagged with WikiProject Medicine")
    parser.add_argument("--update-source", action="store_true",
                        help="compare the latest Wikipedia revision with the pinned source")
    parser.add_argument("--accept-source-changes", action="store_true",
                        help="promote an existing reviewed candidate without fetching")
    parser.add_argument("--dry-run", action="store_true", help="print commands without running them")


def make_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Discover WikiProject Medicine pages and build them into aspmed theories.")
    sub = parser.add_subparsers(dest="command", required=True)

    discover = sub.add_parser("discover", help="list articles tagged with WikiProject Medicine")
    discover.add_argument("--limit", type=int)
    discover.add_argument("--contains", help="case-insensitive title substring")
    discover.add_argument("--output", type=Path, help="write one title per line instead of stdout")

    add = sub.add_parser("add", help="build one Wikipedia page")
    add.add_argument("title")
    add.add_argument("--id", dest="page_id")
    add.add_argument("--topic")
    add.add_argument("--main-constant")
    _add_pipeline_args(add)

    top = sub.add_parser("top", help="build pages from the mortality catalog")
    top.add_argument("--catalog", type=Path, default=DEFAULT_CATALOG)
    top.add_argument("--only", nargs="*", help="page ids to build (default: every catalog page)")
    top.add_argument("--keep-going", action="store_true")
    _add_pipeline_args(top)
    return parser


def main() -> None:
    args = make_parser().parse_args()
    if args.command == "discover":
        titles = medicine_articles(limit=args.limit)
        if args.contains:
            needle = args.contains.casefold()
            titles = [title for title in titles if needle in title.casefold()]
        text = "\n".join(titles) + ("\n" if titles else "")
        if args.output:
            args.output.parent.mkdir(parents=True, exist_ok=True)
            args.output.write_text(text, encoding="utf-8")
            print(f"{len(titles)} titles -> {args.output}")
        else:
            print(text, end="")
        return

    if args.accept_source_changes and args.update_source:
        raise SystemExit(
            "--update-source and --accept-source-changes must be separate invocations"
        )
    common = {
        "splitter": args.splitter,
        "fresh_from": args.fresh_from,
        "stop_after": args.stop_after,
        "check_project": not args.skip_project_check,
        "update_source": args.update_source,
        "accept_source_changes": args.accept_source_changes,
        "dry_run": args.dry_run,
    }
    if args.command == "add":
        ran = build_page(_page_from_args(args), **common)
        print("stages run: " + (", ".join(ran) if ran else "none; page is complete"))
        return

    pages = load_catalog(args.catalog)
    if args.only:
        wanted = set(args.only)
        pages = [page for page in pages if page.page_id in wanted]
        missing = wanted - {page.page_id for page in pages}
        if missing:
            raise SystemExit(f"unknown catalog page ids: {', '.join(sorted(missing))}")
    if common["check_project"]:
        tagged = medicine_memberships([page.title for page in pages])
        missing = [page.title for page in pages if page.title not in tagged]
        if missing:
            raise SystemExit(f"catalog pages not tagged with {PROJECT_TEMPLATE}: {', '.join(missing)}")
        common["check_project"] = False  # the batch check above covered every page
    failed: list[str] = []
    for page in pages:
        try:
            ran = build_page(page, **common)
            print(f"{page.page_id}: " + (", ".join(ran) if ran else "complete"))
        except (OSError, subprocess.CalledProcessError, ValueError) as exc:
            print(f"{page.page_id}: FAILED: {exc}", file=sys.stderr)
            failed.append(page.page_id)
            if not args.keep_going:
                raise SystemExit(1) from exc
    if failed:
        raise SystemExit(f"failed pages: {', '.join(failed)}")


if __name__ == "__main__":
    main()
