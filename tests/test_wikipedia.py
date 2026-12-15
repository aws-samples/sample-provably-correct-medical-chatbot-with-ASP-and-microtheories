import doctest
import json
import sys

import pytest

from aspmed import wikipedia


def test_wikipedia_doctests():
    assert doctest.testmod(wikipedia).failed == 0


class FakeSaT:
    """Stands in for the SaT model: splits at line breaks and after each period, and records
    what it was given."""

    def __init__(self):
        self.calls = []

    def split(self, text, strip_whitespace=False):
        self.calls.append((text, strip_whitespace))
        return [s.strip() + "." for line in text.split("\n") for s in line.split(".") if s.strip()]


def test_sat_is_the_default_and_gets_the_page_as_one_string(monkeypatch):
    fake = FakeSaT()
    monkeypatch.setattr(wikipedia, "_sat_model", lambda: fake)
    html = "<p>First one.\nSecond\n one.</p><p> </p><p>pH falls. Third.</p>"
    assert wikipedia.sentences_from_html(html) == ["First one.", "Second one.", "pH falls.", "Third."]
    # One call: a line per paragraph, empty paragraphs left out, inner line breaks collapsed.
    assert fake.calls == [("First one. Second one.\npH falls. Third.", True)]


def test_sat_output_is_not_merged_on_a_lower_case_start(monkeypatch):
    monkeypatch.setattr(wikipedia, "_sat_model", lambda: FakeSaT())
    text = "It rises (slowly. mTOR acts."
    assert wikipedia.split_sentences(text) == ["It rises (slowly.", "mTOR acts."]
    assert wikipedia.split_sentences(text, splitter="punkt") == [text]


def test_missing_extra_exits_with_the_fix(monkeypatch):
    monkeypatch.setattr(wikipedia, "_sat", None)
    monkeypatch.setitem(sys.modules, "wtpsplit", None)  # makes `import wtpsplit` fail
    with pytest.raises(SystemExit) as exc:
        wikipedia.split_sentences("One. Two.")
    assert "uv sync --extra split" in str(exc.value) and "--splitter punkt" in str(exc.value)


def test_unknown_splitter_is_refused():
    with pytest.raises(ValueError, match="unknown splitter"):
        wikipedia.split_sentences("One. Two.", splitter="spacy")


def test_revision_info_reads_the_revision_id_and_canonical_title(monkeypatch):
    class Reply:
        def raise_for_status(self):
            pass

        def json(self):
            return {"query": {"pages": [{"title": "Diabetes", "revisions": [
                {"revid": 42, "timestamp": "2026-01-01T00:00:00Z"}]}]}}

    seen = {}

    def get(url, **kwargs):
        seen.update(kwargs["params"])
        return Reply()

    monkeypatch.setattr(wikipedia.requests, "get", get)
    assert wikipedia.revision_info(title="Diabetes") == {
        "title": "Diabetes", "revision": 42, "timestamp": "2026-01-01T00:00:00Z"}
    assert seen["rvprop"] == "ids|timestamp" and seen["titles"] == "Diabetes"


def test_source_update_and_acceptance_are_separate_invocations(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    out = tmp_path / "data" / "sentences"
    out.mkdir(parents=True)
    (out / "x.txt").write_text("Old sentence.\n")
    (out / "x.source.json").write_text('{"revision": 1}\n')
    monkeypatch.setattr(wikipedia, "revision_info", lambda **kw: {
        "title": "X", "revision": 2 if kw.get("title") else kw["revision"],
        "timestamp": "2026-01-01T00:00:00Z"})
    monkeypatch.setattr(wikipedia, "fetch_sentences", lambda url, splitter: ["New sentence."])
    monkeypatch.setattr(sys, "argv", ["wikipedia", "--title", "X", "--id", "x",
                                      "--splitter", "punkt", "--update-revision"])
    wikipedia.main()
    assert (out / "x.txt").read_text() == "Old sentence.\n"
    assert (out / "x.candidate.txt").read_text() == "New sentence.\n"
    staged = json.loads((out / "x.candidate.source.json").read_text())
    assert staged["source"]["revision"] == 2 and staged["base_sha256"]
    assert "-Old sentence." in (out / "x.source.diff").read_text()

    monkeypatch.setattr(sys, "argv", ["wikipedia", "--title", "X", "--id", "x",
                                      "--splitter", "punkt", "--update-revision",
                                      "--accept-source-changes"])
    with pytest.raises(SystemExit, match="cannot be combined"):
        wikipedia.main()

    monkeypatch.setattr(wikipedia, "revision_info", lambda **kw: pytest.fail("network metadata call"))
    monkeypatch.setattr(wikipedia, "fetch_sentences", lambda *a: pytest.fail("network source call"))
    monkeypatch.setattr(sys, "argv", ["wikipedia", "--title", "X", "--id", "x",
                                      "--splitter", "punkt", "--accept-source-changes"])
    wikipedia.main()
    assert (out / "x.txt").read_text() == "New sentence.\n"
    assert json.loads((out / "x.source.json").read_text())["revision"] == 2
    assert not (out / "x.candidate.txt").exists()
    assert not (out / "x.candidate.source.json").exists()
    assert not (out / "x.source.diff").exists()


def test_source_acceptance_rejects_stale_or_tampered_candidates(tmp_path):
    out = tmp_path / "x.txt"
    metadata = tmp_path / "x.source.json"
    out.write_text("Old.\n")
    metadata.write_text('{"revision": 1}\n')
    info = {"title": "X", "revision": 2, "timestamp": "2026-01-01T00:00:00Z"}
    wikipedia.stage_source_candidate(out, info, "New.\n", "punkt")
    out.write_text("Changed after review.\n")
    with pytest.raises(SystemExit, match="changed after candidate staging"):
        wikipedia.accept_source_candidate(out, metadata)
