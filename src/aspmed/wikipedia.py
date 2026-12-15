# Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
# SPDX-License-Identifier: MIT-0

"""
Extract sentences from a Wikipedia page.
"""

import argparse
import difflib
import hashlib
import json
import re
from pathlib import Path
from urllib.parse import quote

import nltk
import requests
from bs4 import BeautifulSoup

# Footnote references: [1], [12], [a], [iv], [note 1], [Note 23], [nb 2],
# [n 3], [lower-alpha 1]. Letter footnotes are a single lowercase letter or a
# valid lowercase roman numeral, so bracketed words ("[UK]", "[civil]") are
# left alone; the HTML pass in sentences_from_html removes the rest.
_FOOTNOTE_RE = re.compile(
    r"\[\s*(?:\d+"
    r"|(?-i:[a-z])"
    r"|(?-i:x{0,3}(?:ix|iv|v?i{1,3}|v))"
    r"|(?:note|nb|n|fn|lower-alpha|upper-alpha|lower-roman|upper-roman)\s*\w{1,4}"
    r")\s*\]",
    re.IGNORECASE)

# Inline maintenance templates: [citation needed], [clarification needed],
# [dubious – discuss], [when?], [by whom?], [failed verification], [better
# source needed], [page needed], [original research?], [vague] ... Matched by
# their wording, so an ordinary bracketed aside (or "[sic]") is kept.
_MAINTENANCE_RE = re.compile(
    r"\[\s*[^\[\]\n]{0,60}?(?:needed|required|\?|dubious|discuss|verification|"
    r"verify|unreliable|disputed|original research|clarif\w*|vague|citation|"
    r"attribution|synthesis|neutrality|peacock|weasel|obsolete|outdated|"
    r"update|irrelevant|unbalanced|non sequitur|contradictory)[^\[\]\n]{0,30}\]",
    re.IGNORECASE)


def remove_citations(text: str) -> str:
    """
    Remove Wikipedia's inline reference and maintenance markers from text.

    Wikipedia renders footnote references ([1], [note 1], [a]) and inline
    cleanup templates ([citation needed], [clarification needed], [when?])
    inside the prose, so they end up in the extracted sentences; they are
    noise for formalization. The space a marker leaves before punctuation is
    closed up too.

    >>> remove_citations("Wellington is the capital.[1][note 2] It is windy.[a]")
    'Wellington is the capital. It is windy.'
    >>> remove_citations("It has 5.3 million people [citation needed], mostly urban.")
    'It has 5.3 million people, mostly urban.'
    >>> remove_citations("Founded in 1840[when?] by settlers[by whom?].")
    'Founded in 1840 by settlers.'
    >>> remove_citations("It is the largest[dubious \\u2013 discuss] city.[clarification needed]")
    'It is the largest city.'
    >>> remove_citations("Kept: [sic], [Wellington], [UK], [civil] and [is].")
    'Kept: [sic], [Wellington], [UK], [civil] and [is].'
    >>> remove_citations("A claim.[iv][xii][b][Note 3][lower-alpha 2]")
    'A claim.'
    """
    before = text
    text = _MAINTENANCE_RE.sub("", text)
    text = _FOOTNOTE_RE.sub("", text)
    if text != before:
        text = re.sub(r"[ \t]+([.,;:!?)])", r"\1", text)
        text = re.sub(r"[ \t]{2,}", " ", text)
    return text


# Elements Wikipedia uses for the markers above: footnote references
# (<sup class="reference">) and inline maintenance templates (<sup
# class="noprint Inline-Template ...">). Removed from the HTML before its text
# is taken, so they are dropped however they are worded.
_MARKER_SELECTORS = ("sup.reference", "sup.noprint", ".Inline-Template",
                     "span.mw-ref", ".mw-editsection")


# Abbreviations that Punkt does not know and that Wikipedia prose uses before a parenthetical or
# a name. Punkt keeps them lower case and without the final period.
_EXTRA_ABBREVIATIONS = {
    "e.g", "i.e", "fl", "c", "ca", "cf", "vs", "viz", "approx", "etc", "al", "ed", "eds",
    "est", "lit", "syn", "sp", "spp", "subsp", "var", "no", "nos", "fig", "figs", "vol", "pp",
}

# Sentence splitters. `sat` is Segment any Text (the `wtpsplit` package, in the optional `split`
# extra): a neural model that needs no abbreviation list. `punkt` is NLTK's rule-and-statistics
# splitter, with the adjustments below; it has no extra dependencies.
SPLITTERS = ("sat", "punkt")
DEFAULT_SPLITTER = "sat"
SAT_MODEL = "sat-12l-sm"
WIKIPEDIA_API = "https://en.wikipedia.org/w/api.php"
USER_AGENT = "aspmed/0.1 (medical theory research prototype)"

_tokenizer = None
_sat = None


def _sentence_tokenizer():
    global _tokenizer
    if _tokenizer is None:
        nltk.download("punkt_tab", quiet=True)
        from nltk.tokenize.punkt import PunktTokenizer

        _tokenizer = PunktTokenizer("english")
        params = _tokenizer._params
        params.abbrev_types.update(_EXTRA_ABBREVIATIONS)
        # Punkt's English model learned pairs such as (number, "who") and (number, "international")
        # from newspaper column headings. A learned pair stops a split, so "... in 2022. WHO
        # reported ..." stayed one sentence. No number-then-word pair is wanted here.
        params.collocations.difference_update(
            {pair for pair in params.collocations if pair[0] == "##number##"}
        )
    return _tokenizer


def _sat_model():
    """The SaT model, loaded once. Exits with the fix when the `split` extra is not installed."""
    global _sat
    if _sat is None:
        try:
            from wtpsplit import SaT
        except ImportError as exc:
            raise SystemExit(
                "The default sentence splitter (SaT) needs the 'split' extra. Install it with "
                "`uv sync --extra split`, or pass `--splitter punkt` to use the NLTK splitter."
            ) from exc
        _sat = SaT(SAT_MODEL)
    return _sat


def _is_fragment_of(previous: str, current: str) -> bool:
    """True if `current` continues `previous`: an unclosed bracket, or a lower-case start."""
    unclosed = previous.count("(") > previous.count(")") or previous.count("[") > previous.count("]")
    return unclosed or current[:1].islower()


def _split_punkt(text: str) -> list[str]:
    out: list[str] = []
    for sent in _sentence_tokenizer().tokenize(text):
        if out and _is_fragment_of(out[-1], sent):
            out[-1] = f"{out[-1]} {sent}"
        else:
            out.append(sent)
    return out


def split_paragraphs(paragraphs: list[str], splitter: str = DEFAULT_SPLITTER) -> list[str]:
    """Split a page's paragraphs into sentences, in page order. No sentence spans two paragraphs.

    SaT gets the whole page as one string with one paragraph per line. It splits at every line
    break, and it reads each paragraph with its neighbours as context. Given paragraphs one at a
    time it splits some sentences in two at a dash or a colon. Its output is used as it is: the
    bracket and lower-case merges that Punkt needs are not applied, since a sentence may
    properly start in lower case ("mTOR ...", "pH ...").
    """
    if splitter not in SPLITTERS:
        raise ValueError(f"unknown splitter {splitter!r}; choose one of {SPLITTERS}")
    # One line per paragraph: line breaks inside a paragraph's HTML source are not boundaries.
    paragraphs = [" ".join(p.split()) for p in paragraphs]
    paragraphs = [p for p in paragraphs if p]
    if splitter == "punkt":
        return [s for p in paragraphs for s in _split_punkt(p)]
    if not paragraphs:
        return []
    parts = _sat_model().split("\n".join(paragraphs), strip_whitespace=True)
    return [s for s in parts if s]


def split_sentences(text: str, splitter: str = DEFAULT_SPLITTER) -> list[str]:
    """Split one paragraph into sentences.

    The Punkt splitter does not break inside abbreviations or brackets, or keep two sentences
    together after a number:

    >>> split_sentences("It is treated with medication (e.g. metformin) in most cases. Next one.",
    ...                 splitter="punkt")
    ['It is treated with medication (e.g. metformin) in most cases.', 'Next one.']
    >>> split_sentences("Aretaeus (fl. 2nd century CE) used the word. Then more.", splitter="punkt")
    ['Aretaeus (fl. 2nd century CE) used the word.', 'Then more.']
    >>> split_sentences("Genes (metabolism, etc.) also add risk. Done.", splitter="punkt")
    ['Genes (metabolism, etc.) also add risk.', 'Done.']
    >>> split_sentences("The gap widened in 2022. WHO reported it in 2021.", splitter="punkt")
    ['The gap widened in 2022.', 'WHO reported it in 2021.']
    """
    return split_paragraphs([text], splitter)


def sentences_from_html(html, splitter: str = DEFAULT_SPLITTER) -> list[str]:
    """The prose sentences of a Wikipedia article's HTML, without markers."""
    soup = BeautifulSoup(html, 'html.parser')
    for selector in _MARKER_SELECTORS:
        for el in soup.select(selector):
            el.decompose()
    # Strip text-level markers before splitting too, so a marker between two
    # sentences cannot change where the splitter splits them.
    paragraphs = [remove_citations(para.get_text()) for para in soup.find_all('p')]
    sentences = split_paragraphs(paragraphs, splitter)
    # Collapse internal whitespace, so each sentence is one line of the one-per-line files.
    sentences = [" ".join(remove_citations(sent).split()) for sent in sentences]
    sentences = [sent for sent in sentences if sent]
    return sentences


def fetch_sentences(url: str, splitter: str = DEFAULT_SPLITTER) -> list[str]:
    """Download a Wikipedia page and return its prose sentences."""
    headers = {"User-Agent": USER_AGENT}
    response = requests.get(url, headers=headers, timeout=30)
    response.raise_for_status()
    return sentences_from_html(response.content, splitter)


def revision_info(*, title: str | None = None, revision: int | None = None) -> dict:
    """Canonical title, revision id and timestamp for a current or explicitly pinned revision."""
    if (title is None) == (revision is None):
        raise ValueError("give exactly one of title or revision")
    params: dict[str, str | int] = {
        "action": "query", "format": "json", "formatversion": 2,
        "prop": "revisions", "rvprop": "ids|timestamp", "redirects": 1,
    }
    if revision is not None:
        params["revids"] = revision
    else:
        params["titles"] = title or ""
    response = requests.get(WIKIPEDIA_API, params=params, headers={"User-Agent": USER_AGENT},
                            timeout=30)
    response.raise_for_status()
    pages = response.json().get("query", {}).get("pages", [])
    if not pages or pages[0].get("missing") or not pages[0].get("revisions"):
        raise ValueError(f"Wikipedia page or revision not found: {title or revision}")
    found = pages[0]
    rev = found["revisions"][0]
    return {"title": found["title"], "revision": rev["revid"], "timestamp": rev["timestamp"]}


def source_metadata(info: dict, text: str, splitter: str) -> dict:
    article = quote(info["title"].replace(" ", "_"), safe="()_-'%")
    return {
        **info,
        "url": f"https://en.wikipedia.org/w/index.php?title={article}&oldid={info['revision']}",
        "splitter": splitter,
        "sha256": hashlib.sha256(text.encode()).hexdigest(),
    }


def source_candidate_paths(out: Path) -> tuple[Path, Path, Path]:
    return (
        out.with_suffix(".candidate.txt"),
        out.with_suffix(".candidate.source.json"),
        out.with_suffix(".source.diff"),
    )


def source_diff(out: Path, candidate: Path, old_text: str, new_text: str) -> str:
    return "".join(difflib.unified_diff(
        old_text.splitlines(keepends=True),
        new_text.splitlines(keepends=True),
        fromfile=str(out),
        tofile=str(candidate),
    ))


def stage_source_candidate(
    out: Path,
    info: dict,
    text: str,
    splitter: str,
) -> None:
    candidate, candidate_metadata, diff = source_candidate_paths(out)
    current = out.read_text(encoding="utf-8")
    candidate.write_text(text, encoding="utf-8")
    candidate_metadata.write_text(json.dumps({
        "base_sha256": hashlib.sha256(current.encode()).hexdigest(),
        "source": source_metadata(info, text, splitter),
    }, indent=1) + "\n", encoding="utf-8")
    diff.write_text(source_diff(out, candidate, current, text), encoding="utf-8")
    print(
        f"source candidate staged; review {diff} and {candidate_metadata}, then rerun "
        "with --accept-source-changes only"
    )


def accept_source_candidate(out: Path, metadata_path: Path) -> None:
    candidate, candidate_metadata, diff = source_candidate_paths(out)
    missing = [path for path in (out, metadata_path, candidate, candidate_metadata, diff)
               if not path.exists()]
    if missing:
        raise SystemExit("source candidate is incomplete; missing " + ", ".join(map(str, missing)))

    current = out.read_text(encoding="utf-8")
    proposed = candidate.read_text(encoding="utf-8")
    staged = json.loads(candidate_metadata.read_text(encoding="utf-8"))
    expected_base = hashlib.sha256(current.encode()).hexdigest()
    if staged.get("base_sha256") != expected_base:
        raise SystemExit("pinned source changed after candidate staging; fetch a new candidate")
    source = staged.get("source")
    if not isinstance(source, dict) or source.get("sha256") != hashlib.sha256(
        proposed.encode()
    ).hexdigest():
        raise SystemExit("candidate source or metadata hash changed after staging")
    expected_diff = source_diff(out, candidate, current, proposed)
    if diff.read_text(encoding="utf-8") != expected_diff:
        raise SystemExit("source diff changed or no longer matches the staged candidate")

    metadata_tmp = metadata_path.with_suffix(".json.tmp")
    metadata_tmp.write_text(json.dumps(source, indent=1) + "\n", encoding="utf-8")
    candidate.replace(out)
    metadata_tmp.replace(metadata_path)
    candidate_metadata.unlink()
    diff.unlink()
    print(f"accepted source revision {source['revision']} -> {out}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Fetch a Wikipedia page and write its sentences.")
    parser.add_argument("--title", required=True, help="Wikipedia page title, e.g. Diabetes")
    parser.add_argument("--id", help="output id (default: the title as lowercase snake_case)")
    parser.add_argument("--out-dir", default="data/sentences")
    parser.add_argument("--splitter", choices=SPLITTERS, default=DEFAULT_SPLITTER,
                        help="sentence splitter: sat (default, needs the 'split' extra) or punkt")
    parser.add_argument("--revision", type=int, help="fetch this exact Wikipedia revision")
    parser.add_argument("--update-revision", action="store_true",
                        help="compare the latest revision with the pinned source")
    parser.add_argument("--accept-source-changes", action="store_true",
                        help="promote the existing reviewed candidate without fetching")
    args = parser.parse_args()
    if args.accept_source_changes and (args.update_revision or args.revision is not None):
        raise SystemExit(
            "--accept-source-changes cannot be combined with --update-revision or --revision"
        )
    slug = args.id or re.sub(r"[^a-z0-9]+", "_", args.title.lower()).strip("_")
    if not re.fullmatch(r"[a-z][a-z0-9_]*", slug):
        raise SystemExit(f"--id must be lowercase snake_case, got {slug!r}")
    out = Path(args.out_dir) / f"{slug}.txt"
    metadata_path = Path(args.out_dir) / f"{slug}.source.json"
    if args.accept_source_changes:
        accept_source_candidate(out, metadata_path)
        return
    if args.splitter == "sat":
        _sat_model()  # fail before the download when the extra is missing
    pinned = json.loads(metadata_path.read_text()) if metadata_path.exists() else None
    if args.revision is not None:
        info = revision_info(revision=args.revision)
    elif pinned and not args.update_revision:
        info = revision_info(revision=int(pinned["revision"]))
    else:
        info = revision_info(title=args.title)
    article = quote(info["title"].replace(" ", "_"), safe="()_-'%")
    url = f"https://en.wikipedia.org/w/index.php?title={article}&oldid={info['revision']}"
    sentences = fetch_sentences(url, args.splitter)
    text = "\n".join(sentences) + "\n"
    out.parent.mkdir(parents=True, exist_ok=True)
    metadata = source_metadata(info, text, args.splitter)
    if out.exists():
        current = out.read_text(encoding="utf-8")
        current_metadata = json.loads(metadata_path.read_text()) if metadata_path.exists() else None
        if current != text or current_metadata != metadata:
            stage_source_candidate(out, info, text, args.splitter)
        else:
            print(f"source unchanged at revision {info['revision']} -> {out}")
        return

    out.write_text(text, encoding="utf-8")
    metadata_path.write_text(json.dumps(metadata, indent=1) + "\n", encoding="utf-8")
    print(f"{len(sentences)} sentences from revision {info['revision']} -> {out}")


if __name__ == "__main__":
    main()
