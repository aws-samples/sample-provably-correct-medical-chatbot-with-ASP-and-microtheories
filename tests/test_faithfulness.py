from aspmed.faithfulness import statements_by_sentence, summarize


def test_statements_are_grouped_under_their_sentence(tmp_path):
    p = tmp_path / "x.lp"
    p.write_text("% s0: First.\na(b).\n-c(d).\n% s2: Third.\ne(f).\n")
    assert statements_by_sentence(p) == {0: ["a(b).", "-c(d)."], 2: ["e(f)."]}


def test_summary_counts_claims_and_statements():
    rows = [
        {"sid": 0, "statements": ["a(b)."], "judged": True,
         "claims": [{"claim": "x", "covered": "yes"}, {"claim": "y", "covered": "no", "miss": "negation"}],
         "unsupported": [{"statement": "a(b).", "kind": "overreach"}]},
        {"sid": 1, "statements": [], "judged": True,
         "claims": [{"claim": "z", "covered": "yes"}], "unsupported": []},
    ]
    s = summarize(rows)
    assert s["claims"] == 3 and s["claim_coverage"] == 0.667
    assert s["sentences_fully_covered"] == 1 and s["statement_soundness"] == 0.0
    assert s["miss_types"] == {"negation": 1}
    assert s["sentences_with_claims_but_no_statements"] == 1


def test_statements_stored_under_an_earlier_sentence_are_read_for_the_later_one(tmp_path):
    from aspmed.faithfulness import shared_by_sentence

    p = tmp_path / "x.shared.json"
    p.write_text('{"19": [{"stmt": "a(b).", "stored_under": 7}, {"stmt": "c(d).", "stored_under": 3}]}')
    assert shared_by_sentence(p) == {19: ["a(b).", "c(d)."]}
    assert shared_by_sentence(tmp_path / "missing.shared.json") == {}


def test_judge_sees_shared_statements_with_the_sentences_own(monkeypatch, tmp_path):
    import json

    from aspmed import faithfulness as f

    monkeypatch.chdir(tmp_path)
    (tmp_path / "asp").mkdir()
    (tmp_path / "asp" / "x.lp").write_text("% s0: First.\na(b).\n")
    (tmp_path / "asp" / "x.shared.json").write_text('{"1": [{"stmt": "a(b).", "stored_under": 0}]}')
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["First.", "Second."]))
    seen = []

    def fake_judge(items, workdir, label):
        seen.extend(items)
        return {i: {"i": i, "claims": [{"claim": "c", "covered": "yes"}], "unsupported": []}
                for i in range(len(items))}

    monkeypatch.setattr(f, "judge_batch", fake_judge)
    summary = f.run("x", source="decontext", limit=None, workdir=tmp_path)
    assert seen == [("First.", ["a(b)."]), ("Second.", ["a(b)."])]
    assert summary["sentences_with_claims_but_no_statements"] == 0
    assert summary["statements_stored_under_earlier_sentence"] == 1
    rows = [json.loads(ln) for ln in (tmp_path / "data/faithfulness/x.jsonl").read_text().splitlines()]
    assert rows[1]["shared"] == ["a(b)."] and rows[0]["shared"] == []
