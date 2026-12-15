from aspmed import evaluate


def test_yes_no_gold_needs_the_word_alone():
    assert evaluate.yes_no_gold("Yes, it is.") == "yes"
    assert evaluate.yes_no_gold("No.") == "no"
    assert evaluate.yes_no_gold("no") == "no"
    assert evaluate.yes_no_gold("No evidence of additional benefit.") is None
    assert evaluate.yes_no_gold("Normal blood sugar levels.") is None
    assert evaluate.yes_no_gold("Yesterday's dose.") is None
    assert evaluate.yes_no_gold("Higher risk") is None


def test_terms_polarity():
    assert evaluate.terms_polarity(["yes"]) == "yes"
    assert evaluate.terms_polarity(["possible"]) == "yes"
    assert evaluate.terms_polarity(["no"]) == "no"
    assert evaluate.terms_polarity(["no", "yes"]) == "both"
    assert evaluate.terms_polarity([]) == "none"
    assert evaluate.terms_polarity(["additional_benefit"]) == "other"


def test_yes_no_rows_are_labelled_in_code_and_only_other_rows_reach_the_llm(monkeypatch, tmp_path):
    from aspmed.kiro import KiroResult

    prompts = []

    def fake_complete(prompt, cwd, *, label):
        prompts.append(prompt)
        return KiroResult(text='[{"i": 0, "label": "CORRECT"}]', credits=0.0, ok=True)

    monkeypatch.setattr(evaluate, "complete", fake_complete)
    rows = [
        {"question": "Is it?", "answer": "Yes, it is, because of X.", "terms": ["yes"]},
        {"question": "Can it?", "answer": "Yes, it can.", "terms": ["possible"]},
        {"question": "Is it?", "answer": "No, it is not.", "terms": ["yes"]},
        {"question": "Is it?", "answer": "Yes.", "terms": ["no", "yes"]},
        {"question": "Is it?", "answer": "No, never.", "terms": []},
        {"question": "What?", "answer": "No evidence of benefit.", "terms": ["benefit"]},
    ]
    evaluate.judge(rows, tmp_path)
    assert [r["label_terms"] for r in rows] == [
        "CORRECT", "CORRECT", "INCORRECT", "INCORRECT", "NO_ANSWER", "CORRECT",
    ]
    assert len(prompts) == 1 and "No evidence of benefit." in prompts[0] and "Can it?" not in prompts[0]


def test_sentence_judge_prompt_grades_yes_no_on_polarity():
    assert 'When GOLD begins with "Yes" or "No"' in evaluate.JUDGE_TEXT
    evaluate.JUDGE_TEXT.format(items="x")  # no stray braces
