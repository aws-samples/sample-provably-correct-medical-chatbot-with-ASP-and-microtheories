import argparse

from aspmed import evaluate, query
from aspmed.kiro import KiroResult
from aspmed.query import QueryResult

PROGRAM = "treats(m,t2d).\ndebated(screening_value).\n-improves(c,d).\n"


def replies(monkeypatch, module, *texts, ok=True):
    """Make `complete` return the given texts in turn; returns the list of prompts it was sent."""
    prompts: list[str] = []
    queue = list(texts)

    def fake_complete(prompt, cwd, *, label):
        prompts.append(prompt)
        return KiroResult(text=queue.pop(0), credits=0.0, ok=ok)

    monkeypatch.setattr(module, "complete", fake_complete)
    return prompts


def test_query_generation_keeps_the_user_question_delimited_in_the_prompt(monkeypatch, tmp_path):
    prompts = []

    def fake_complete(prompt, cwd, *, label):
        prompts.append(prompt)
        return KiroResult(text="ans(X) :- treats(m,X).", credits=0.0, ok=True)

    monkeypatch.setattr(query, "complete", fake_complete)
    question = "What does m treat?"
    result = query.answer(question, PROGRAM, tmp_path, "q", full_program=False)

    assert result.terms == ["t2d"]
    assert f"<question>\n{question}\n</question>" in prompts[0]


def test_descriptive_question_rejects_yes_head_and_retries_for_values(monkeypatch, tmp_path):
    prompts = replies(
        monkeypatch,
        query,
        "ans(yes) :- treats(m,t2d).",
        "ans(X) :- treats(m,X).",
    )

    result = query.answer("What does m treat?", PROGRAM, tmp_path, "q", full_program=False)

    assert result.terms == ["t2d"]
    assert result.retried
    assert "descriptive question cannot return yes" in result.first_error
    assert "descriptive question beginning with what" in prompts[1]


def test_rejected_query_is_retried_once_with_the_reason(monkeypatch, tmp_path):
    prompts = replies(monkeypatch, query, "ans(X) :- nope(X).", "ans(X) :- treats(m,X).")
    r = query.answer("What does m treat?", PROGRAM, tmp_path, "q", full_program=False)
    assert r.terms == ["t2d"] and r.error is None
    assert r.retried and r.first_error == "unknown predicate nope" and r.first_query == "ans(X) :- nope(X)."
    assert len(prompts) == 2
    assert "REJECTED" in prompts[1]
    assert "<rejection-reason>\nunknown predicate nope\n</rejection-reason>" in prompts[1]
    assert "ans(X) :- nope(X)." in prompts[1] and prompts[1].startswith(prompts[0])


def test_valid_query_is_not_retried(monkeypatch, tmp_path):
    prompts = replies(monkeypatch, query, "ans(X) :- treats(m,X).")
    r = query.answer("What does m treat?", PROGRAM, tmp_path, "q", full_program=False)
    assert r.terms == ["t2d"] and not r.retried and len(prompts) == 1


def test_a_query_with_no_match_is_not_retried(monkeypatch, tmp_path):
    prompts = replies(monkeypatch, query, "ans(X) :- treats(X,m).")
    r = query.answer("What treats m?", PROGRAM, tmp_path, "q", full_program=False)
    assert r.terms == [] and r.error is None and not r.retried and len(prompts) == 1


def test_second_rejection_is_final(monkeypatch, tmp_path):
    prompts = replies(monkeypatch, query, "I think ans is x.", "ans(yes) :- treats(X,t2d).")
    r = query.answer("Does m treat t2d?", PROGRAM, tmp_path, "q", full_program=False)
    assert r.terms == [] and r.retried and len(prompts) == 2
    assert r.first_error == "empty query" and "ground" in r.error


def test_grounding_error_names_the_cause():
    r = query.run_query(PROGRAM, "ans(X) :- treats(m,t2d), X = Mg.")
    assert r.terms == [] and "unsafe" in r.error


def test_sentence_cannot_contradict_a_yes_or_no(monkeypatch, tmp_path):
    q = "Is the value of screening agreed upon?"
    res = QueryResult("ans(no) :- debated(screening_value).", ["no"])
    replies(monkeypatch, query, 'The query asks whether it is debated, and the knowledge base returned "no".')
    assert query.verbalize(q, res, tmp_path, "v", include_disclaimer=False) == "No."
    replies(monkeypatch, query, "No, the value of screening is debated.")
    assert query.verbalize(q, res, tmp_path, "v", include_disclaimer=False) == "No, the value of screening is debated."
    replies(monkeypatch, query, "It may happen.")
    assert query.verbalize(
        "Can it?", QueryResult("q", ["possible"]), tmp_path, "v", include_disclaimer=False
    ) == "Yes, possibly."
    replies(monkeypatch, query, "Yes, possibly: it can happen.")
    assert query.verbalize(
        "Can it?", QueryResult("q", ["possible"]), tmp_path, "v", include_disclaimer=False
    ).startswith("Yes, possibly")
    replies(monkeypatch, query, "No, it does not.")
    assert query.verbalize(
        "Is it?", QueryResult("q", ["yes"]), tmp_path, "v", include_disclaimer=False
    ) == "Yes."


def test_sentences_for_other_results_are_left_alone(monkeypatch, tmp_path):
    replies(monkeypatch, query, "Metformin and insulin.")
    assert query.verbalize(
        "What?", QueryResult("q", ["insulin", "metformin"]), tmp_path, "v",
        include_disclaimer=False,
    ) == "Metformin and insulin."
    replies(monkeypatch, query, "The knowledge base gives conflicting answers.")
    text = query.verbalize(
        "Is it?", QueryResult("q", ["no", "yes"]), tmp_path, "v",
        include_disclaimer=False,
    )
    assert text == "The knowledge base gives conflicting answers."


def test_verbalize_prompt_explains_negated_yes_no_and_forbids_commentary():
    p = query.VERBALIZE_PROMPT
    assert "is the answer TO THE QUESTION" in p and "Do not describe the query" in p
    p.format(question="q", query="x", count=1, terms="t")  # no stray braces


def test_refresh_retries_rejected_rows_and_rewrites_only_yes_no_sentences(monkeypatch, tmp_path):
    path = tmp_path / "x.lp"
    path.write_text(PROGRAM)
    rows = [
        {"question": "What does m treat?", "answer": "T2D.", "query": "ans(X) :- nope(X).",
         "terms": [], "error": "unknown predicate nope", "text": "old", "label": "NO_ANSWER"},
        {"question": "Is screening agreed?", "answer": "No, it is debated.",
         "query": "ans(no) :- debated(screening_value).", "terms": ["no"], "error": None, "text": "old"},
        {"question": "What?", "answer": "Something.", "query": "ans(X) :- treats(m,X).",
         "terms": ["t2d"], "error": None, "text": "kept", "label": "CORRECT"},
    ]
    replies(monkeypatch, query, "ans(X) :- treats(m,X).", "It treats T2D.", "No, it is debated.")
    args = argparse.Namespace(program=str(path), title="x", constant_list=True)
    changed = evaluate.refresh(rows, args, tmp_path)
    assert changed == rows[:2]
    assert rows[0]["terms"] == ["t2d"] and rows[0]["error"] is None and rows[0]["retried"]
    assert rows[0]["first_error"] == "unknown predicate nope" and rows[0]["text"] == "It treats T2D."
    assert rows[1]["text"] == "No, it is debated."
    assert rows[2]["text"] == "kept" and rows[2]["label"] == "CORRECT"
