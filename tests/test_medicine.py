import json
import sys
from pathlib import Path

import pytest

from aspmed import medicine


class Reply:
    def __init__(self, data):
        self.data = data

    def raise_for_status(self):
        return None

    def json(self):
        return self.data


class Session:
    def __init__(self, *data):
        self.data = list(data)
        self.calls = []

    def get(self, url, *, params, timeout):
        self.calls.append((url, dict(params), timeout))
        return Reply(self.data.pop(0))


def test_page_id_is_stable_snake_case():
    assert medicine.page_id("Chronic obstructive pulmonary disease") == "chronic_obstructive_pulmonary_disease"
    assert medicine.page_id("Alzheimer's disease") == "alzheimer_s_disease"
    with pytest.raises(ValueError):
        medicine.page_id("123")


def test_medicine_articles_follows_mediawiki_pagination_and_strips_talk():
    session = Session(
        {"query": {"embeddedin": [{"title": "Talk:Diabetes"}, {"title": "Talk:Stroke"}]},
         "continue": {"eicontinue": "next|token", "continue": "-||"}},
        {"query": {"embeddedin": [{"title": "Talk:Hypertension"}]}},
    )
    assert medicine.medicine_articles(session=session) == ["Diabetes", "Stroke", "Hypertension"]
    assert session.calls[0][1]["eititle"] == "Template:WikiProject Medicine"
    assert session.calls[0][1]["einamespace"] == 1
    assert session.calls[1][1]["eicontinue"] == "next|token"


def test_medicine_articles_stops_at_the_limit_without_fetching_another_page():
    session = Session(
        {"query": {"embeddedin": [{"title": "Talk:A"}, {"title": "Talk:B"}]},
         "continue": {"eicontinue": "next"}},
    )
    assert medicine.medicine_articles(limit=1, session=session) == ["A"]
    assert len(session.calls) == 1


def test_project_membership_uses_the_talk_page_and_template():
    yes = Session({"query": {"pages": [{"title": "Talk:Stroke", "templates": [
        {"title": "Template:WikiProject Medicine"}]}]}})
    no = Session({"query": {"pages": [{"title": "Talk:Weather"}]}})
    assert medicine.is_medicine_article("Stroke", session=yes)
    assert not medicine.is_medicine_article("Weather", session=no)
    assert yes.calls[0][1]["titles"] == "Talk:Stroke"
    assert yes.calls[0][1]["tltemplates"] == "Template:WikiProject Medicine"


def test_pipeline_resumes_at_the_first_missing_output(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    page = medicine.Page("Stroke", "stroke", "Stroke")
    Path("data/sentences").mkdir(parents=True)
    Path("data/sentences/stroke.txt").write_text("One.\n")
    Path("data/sentences/stroke.source.json").write_text('{"revision": 1}\n')
    commands = []

    def run(command, *, check):
        commands.append(command)
        assert check

    ran = medicine.build_page(page, check_project=False, runner=run, validate_outputs=False)
    assert ran == ["decontext", "qa", "formalize", "roles"]
    assert commands[0][:4] == [sys.executable, "-m", "aspmed.decontext", "--title"]
    assert commands[-1] == [sys.executable, "-m", "aspmed.roles", "--title", "stroke"]
    metadata = json.loads(Path("asp/stroke.build.json").read_text())
    assert [row["stage"] for row in metadata["stages"]] == ran
    assert metadata["costs"]["kiro_credits"] == 0


def test_fresh_pipeline_marks_formalization_fresh_and_can_stop(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    page = medicine.Page("Diabetes", "diabetes", "Diabetes", "diabetes_mellitus")
    commands = []
    ran = medicine.build_page(
        page, fresh_from="qa", stop_after="formalize", check_project=False,
        runner=lambda command, *, check: commands.append(command), validate_outputs=False,
    )
    assert ran == ["qa", "formalize"]
    assert commands[1][-3:] == ["--main-constant", "diabetes_mellitus", "--fresh"]


def test_complete_page_runs_nothing(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    page = medicine.Page("Stroke", "stroke", "Stroke")
    for stage in medicine.STAGES:
        path = medicine.stage_output(stage, page)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text("done")
    Path("data/sentences/stroke.source.json").write_text('{"revision": 1}\n')
    assert medicine.build_page(page, check_project=False) == []


def test_source_review_actions_run_fetch_only_and_cannot_be_combined(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    page = medicine.Page("Stroke", "stroke", "Stroke")
    for stage in medicine.STAGES:
        path = medicine.stage_output(stage, page)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text("done")
    Path("data/sentences/stroke.source.json").write_text('{"revision": 1}\n')

    commands = []
    ran = medicine.build_page(
        page, check_project=False, update_source=True,
        runner=lambda command, *, check: commands.append(command), validate_outputs=False,
    )
    assert ran == ["fetch"]
    assert "--update-revision" in commands[0]
    assert "--accept-source-changes" not in commands[0]

    commands.clear()
    ran = medicine.build_page(
        page, check_project=False, accept_source_changes=True,
        runner=lambda command, *, check: commands.append(command), validate_outputs=False,
    )
    assert ran == ["fetch"]
    assert "--accept-source-changes" in commands[0]
    assert "--update-revision" not in commands[0]

    with pytest.raises(ValueError, match="separate invocations"):
        medicine.build_page(
            page, check_project=False, update_source=True, accept_source_changes=True,
        )
    with pytest.raises(ValueError, match="cannot be combined with --fresh-from"):
        medicine.build_page(
            page, check_project=False, update_source=True, fresh_from="fetch",
        )


def test_dry_run_prints_commands_without_calling_runner(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    page = medicine.Page("Stroke", "stroke", "Stroke")
    called = []
    ran = medicine.build_page(
        page, stop_after="fetch", check_project=False, dry_run=True,
        runner=lambda *args, **kw: called.append((args, kw)), validate_outputs=False,
    )
    assert ran == ["fetch"] and called == []
    command = medicine.stage_command("fetch", page, splitter="punkt", fresh=False)
    assert command[-6:] == ["--title", "Stroke", "--id", "stroke", "--splitter", "punkt"]


def test_mortality_catalog_is_ranked_and_has_unique_ids():
    data = json.loads(Path("data/medicine_pages.json").read_text())
    assert [row["mortality_rank"] for row in data["pages"]] == list(range(1, 11))
    assert len({row["id"] for row in data["pages"]}) == 10
    pages = medicine.load_catalog()
    assert [p.page_id for p in pages if p.page_id in {"diabetes", "hypertension"}] == [
        "diabetes", "hypertension"]
    assert next(p for p in pages if p.page_id == "diabetes").main_constant == "diabetes_mellitus"


def test_formalization_with_rejects_fails_the_quality_gate(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    page = medicine.Page("Stroke", "stroke", "Stroke")
    Path("asp").mkdir()
    Path("asp/stroke.lp").write_text("fact(x).\n")
    Path("asp/stroke.rejects.txt").write_text("s0\trejected\n")
    with pytest.raises(ValueError, match="rejected statements"):
        medicine.validate_stage("formalize", page)
