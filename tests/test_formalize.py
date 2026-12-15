from aspmed import formalize as f


def test_validate_lines_splits_accepted_and_rejected():
    lines = [(0, "treats(metformin,type_2_diabetes)."), (0, "x(risk_of_type_2_diabetes_in_women_with_history).")]
    ok, bad = f.validate_lines(lines, 0, 1)
    assert [r["stmt"] for r in ok] == ["treats(metformin,type_2_diabetes)."]
    assert len(bad) == 1 and bad[0][0] == 0 and "words" in bad[0][1]


def test_reask_recovers_statements_that_now_pass(monkeypatch, tmp_path):
    from aspmed.kiro import KiroResult

    seen = {}

    def fake_complete(prompt, cwd, *, label):
        seen["prompt"] = prompt
        return KiroResult(text="3| tolerance(birds,elevated_blood_glucose,unusually_high).", credits=0.0, ok=True)

    monkeypatch.setattr(f, "complete", fake_complete)
    rejects = [(3, "constant has 7 words", "x(birds,unusually_high_tolerance_for_elevated_blood_glucose).")]
    ok, still, called = f.reask(rejects, ["Birds tolerate glucose."], 3, tmp_path, "t", "hypertension")
    assert called and not still
    assert [r["stmt"] for r in ok] == ["tolerance(birds,elevated_blood_glucose,unusually_high)."]
    assert "REASON: constant has 7 words" in seen["prompt"] and "3: Birds tolerate glucose." in seen["prompt"]
    assert "Use `hypertension` for the main condition." in seen["prompt"]


def test_reask_prompt_carries_the_rules():
    assert "AT MOST FOUR words" in f.REASK_PROMPT and "{rejected}" in f.REASK_PROMPT


def test_main_condition_constant_comes_from_the_page():
    assert f.main_constant_for("Hypertension") == "hypertension"
    assert f.main_constant_for("Type 2 diabetes") == "type_2_diabetes"
    prompt = f.translate_prompt(["High blood pressure is common."], 0, "hypertension")
    assert "Use `hypertension` for the main condition." in prompt
    assert "{main_constant}" not in prompt and "Use `diabetes_mellitus`" not in prompt


def test_batch_key_depends_on_the_main_constant():
    batch = ["A sentence.", "Another."]
    assert f.batch_key(batch, "hypertension") != f.batch_key(batch, "diabetes_mellitus")
    assert f.batch_key(batch, "hypertension") == f.batch_key(batch, "hypertension")


# ---------------------------------------------------------------- unifying constants


def _rows(*pairs):
    return [{"sid": sid, "stmt": stmt} for sid, stmt in pairs]


def _stmts(rows):
    return [r["stmt"] for r in rows]


def test_rename_constants_leaves_predicates_and_strings_alone():
    from aspmed.asp import rename_constants

    assert rename_constants("p(a,b).", {"a": "z", "p": "no"}) == "p(z,b)."
    assert rename_constants("{ -p(a,b) } :- q(a).", {"a": "z"}) == "{ -p(z,b) } :- q(z)."
    assert rename_constants("caused_by(-develops(birds,dm),a).", {"birds": "bird", "a": "z"}) == (
        "caused_by(-develops(bird,dm),z)."
    )
    assert rename_constants('p(a,"8.8",3) :- not -p(a,x,3).', {"a": "z"}) == 'p(z,"8.8",3) :- not -p(z,x,3).'
    assert rename_constants("a :- p(a).", {"a": "z"}) == "a :- p(z)."  # the atom `a` is a predicate


def test_merge_keeps_the_name_used_more_and_renames_everywhere():
    rows = _rows((1, "treats(metformin,t2d)."), (2, "first_line(metformin,t2d)."), (3, "risk(obesity,type_2)."))
    out, applied, refused = f.merge_constants(rows, [("t2d", "type_2")])
    assert applied == {"type_2": "t2d"} and not refused  # t2d is used twice, so it is the one kept
    assert _stmts(out) == ["treats(metformin,t2d).", "first_line(metformin,t2d).", "risk(obesity,t2d)."]


def test_merge_refusals():
    rows = _rows(
        (1, "proportion(adults,treated,some)."), (1, "proportion(adults,untreated,most)."),
        (2, "improves(drug_a,outcome)."), (3, "-improves(drug_b,outcome)."),
        (4, "shown_by(improves,trial)."), (5, "seen_in(trial_x,adults)."),
    )
    out, applied, refused = f.merge_constants(rows, [
        ("some", "most"),          # quantity words
        ("drug_b", "drug_a"),      # would give improves(drug_a,outcome) and its negation
        ("improves", "trial"),     # improves is a predicate name
        ("nope", "trial"),         # not in the statements
        ("trial_x", "trial"),      # fine
    ])
    assert applied == {"trial_x": "trial"}
    assert len(refused) == 4 and any("fact and its negation" in r for r in refused)
    assert "seen_in(trial,adults)." in _stmts(out) and "-improves(drug_b,outcome)." in _stmts(out)


def test_merge_only_old_restricts_which_name_may_be_dropped():
    rows = _rows((1, "p(a,x)."), (1, "q(a,y)."), (2, "r(b,x)."), (2, "s(b,y)."), (3, "t(c)."))
    _, applied, refused = f.merge_constants(rows, [("a", "b"), ("c", "a")], only_old={"c"})
    assert applied == {"c": "a"} and len(refused) == 1 and "more than one statement" in refused[0]


def test_statement_relating_the_two_names_is_kept_and_duplicates_in_a_sentence_are_dropped():
    rows = _rows(
        (0, "known_as(hypertension,high_bp)."), (1, "risk_factor(high_bp,stroke)."),
        (1, "risk_factor(hypertension,stroke)."), (2, "risk_factor(high_bp,stroke)."),
        (2, "is_a(hypertension,condition)."),
    )
    out, applied, _ = f.merge_constants(rows, [("high_bp", "hypertension")])
    assert applied == {"high_bp": "hypertension"}
    assert out == _rows(
        (0, "known_as(hypertension,high_bp)."), (1, "risk_factor(hypertension,stroke)."),
        (2, "risk_factor(hypertension,stroke)."), (2, "is_a(hypertension,condition)."),
    )
    assert f.apply_merges(rows, applied) == out  # replaying saved merges gives the same rows


def test_chained_proposals_end_at_the_kept_name():
    rows = _rows((1, "p(a)."), (2, "p(b)."), (3, "p(c)."), (3, "q(c).") )
    out, applied, _ = f.merge_constants(rows, [("a", "b"), ("b", "c"), ("b", "a")])
    assert applied == {"a": "b", "b": "c"}
    assert _stmts(out) == ["p(c).", "p(c).", "p(c).", "q(c)."]
    assert f.apply_merges(rows, applied) == out


def test_batch_pass_merges_a_constant_used_once(monkeypatch, tmp_path):
    from aspmed.kiro import KiroResult

    prompts = []
    replies = [
        "Merges:\n`cochrane_finding` -> `lower_target_outweighed`\nolder_adults -> cochrane\n",
        ('[{"i": 0, "verdict": "SAME", "why": "the same finding"},'
         ' {"i": 1, "verdict": "DIFFERENT", "why": "a group and a source"}]'),
    ]

    def fake_complete(prompt, cwd, *, label):
        prompts.append(prompt)
        return KiroResult(text=replies[len(prompts) - 1], credits=0.0, ok=True)

    monkeypatch.setattr(f, "complete", fake_complete)
    rows = _rows(
        (155, "found(reviews,lower_target_outweighed,older_adults)."),
        (155, "source(reviews,cochrane)."),
        (156, "{ -applicable(cochrane_finding,other_populations) }."),
    )
    sentences = ["Reviews found the lower target is outweighed.", "These findings may not apply elsewhere."]
    applied, refused, ok = f.merge_batch_constants(rows, sentences, 155, tmp_path, "c")
    assert ok and applied == {"cochrane_finding": "lower_target_outweighed"}
    assert len(refused) == 1 and refused[0].startswith("older_adults -> cochrane: the check did not confirm")
    assert refused[0].endswith("(a group and a source)")
    assert "% s156: These findings may not apply elsewhere." in prompts[0]
    assert "DROP: cochrane_finding" in prompts[1] and "KEEP: lower_target_outweighed" in prompts[1]
    assert "from: These findings may not apply elsewhere." in prompts[1]
    listed = prompts[0].split("Constants used once:")[1].split("Reply with")[0].split()
    assert "cochrane_finding" in listed and "reviews" not in listed  # reviews is used twice
    assert _stmts(f.apply_merges(rows, {"cochrane_finding": "lower_target_outweighed"}))[2] == (
        "{ -applicable(lower_target_outweighed,other_populations) }."
    )


def test_reconcile_constants_lists_every_constant_once(monkeypatch, tmp_path):
    from aspmed.kiro import KiroResult

    prompts = []

    replies = ["dpn -> diabetic_peripheral_neuropathy\n", '[{"i": 0, "verdict": "SAME", "why": "abbreviation"}]']

    def fake_complete(prompt, cwd, *, label):
        prompts.append(prompt)
        return KiroResult(text=replies[len(prompts) - 1], credits=0.0, ok=True)

    monkeypatch.setattr(f, "complete", fake_complete)
    rows = _rows((1, "causes(dpn,pain)."), (2, "treats(drug,diabetic_peripheral_neuropathy)."),
                 (3, "complication(diabetic_peripheral_neuropathy,diabetes).") )
    applied, refused = f.reconcile_constants(rows, ["s0", "DPN hurts.", "A drug.", "A complication."], tmp_path)
    assert applied == {"dpn": "diabetic_peripheral_neuropathy"} and not refused
    assert "dpn (1): causes(dpn,pain)." in prompts[0]
    assert "diabetic_peripheral_neuropathy (2): treats(drug,diabetic_peripheral_neuropathy)." in prompts[0]


def test_merge_prompts_have_no_stray_braces():
    f.BATCH_CONSTANTS_PROMPT.format(statements="s", constants="c")
    f.CONSTANT_RECONCILE_PROMPT.format(constants="c")
    f.VERIFY_PROMPT.format(items="i")


def test_names_that_differ_in_a_number_are_never_merged():
    rows = _rows((1, "risk(sodium_3_g,death)."), (1, "risk(sodium_6_g,death)."), (2, "p(type_1,a)."), (3, "p(type_2,b)."))
    _, applied, refused = f.merge_constants(rows, [("sodium_3_g", "sodium_6_g"), ("type_1", "type_2")])
    assert not applied and len(refused) == 2 and all("differ in a number" in r for r in refused)


def test_unconfirmed_pairs_are_not_merged_and_a_failed_check_merges_nothing(monkeypatch, tmp_path):
    from aspmed.kiro import KiroResult

    rows = _rows((1, "p(a)."), (2, "p(b)."), (3, "q(c)."), (4, "q(d)."))
    out, applied, refused = f.merge_constants(
        rows, [("a", "b"), ("c", "d")], verify=lambda pairs, current: {("a", "b"): (True, "same")}
    )
    assert applied == {"a": "b"} and len(refused) == 1 and "(no verdict)" in refused[0]
    assert _stmts(out) == ["p(b).", "p(b).", "q(c).", "q(d)."]
    monkeypatch.setattr(f, "complete", lambda prompt, cwd, *, label: KiroResult(text="", credits=0.0, ok=False))
    assert f.verify_merges([("a", "b")], rows, ["s"] * 5, 0, tmp_path, "v") == {}
    monkeypatch.setattr(f, "complete", lambda prompt, cwd, *, label: KiroResult(
        text='[{"i": 0, "verdict": "SAME"}, {"i": 7, "verdict": "SAME"}, {"i": 1, "verdict": "DIFFERENT"}]',
        credits=0.0, ok=True))
    assert f.verify_merges([("a", "b"), ("c", "d")], rows, ["s"] * 5, 0, tmp_path, "v") == {
        ("a", "b"): (True, ""), ("c", "d"): (False, "")}


def test_prompt_separates_a_group_from_its_restriction():
    prompt = f.translate_prompt(["In people under 50, more men than women have hypertension."], 0, "hypertension")
    assert "Good: `more_frequent(hypertension,men,age(below,50,years),women,age(below,50,years)).`" in prompt
    assert "Bad: `more_frequent(hypertension,men(below,50,years),women(below,50,years)).`" in prompt
    assert "Never name the term for the group" in prompt


def test_statement_made_by_two_sentences_is_stored_once_and_listed_for_the_later_one():
    rows = [
        {"sid": 22, "stmt": "half_unaware(hypertension)."},
        {"sid": 19, "stmt": "half_unaware(hypertension)."},
        {"sid": 19, "stmt": "other(a)."},
        {"sid": 30, "stmt": "half_unaware(hypertension)."},
        {"sid": 30, "stmt": "half_unaware(hypertension)."},
    ]
    kept, shared = f.split_shared(rows)
    assert kept == [{"sid": 19, "stmt": "half_unaware(hypertension)."}, {"sid": 19, "stmt": "other(a)."}]
    assert shared == {
        22: [{"stmt": "half_unaware(hypertension).", "stored_under": 19}],
        30: [{"stmt": "half_unaware(hypertension).", "stored_under": 19}],
    }


def test_renaming_predicates_keeps_a_statement_for_each_sentence_that_makes_it():
    rows = [{"sid": 1, "stmt": "treats(a,b)."}, {"sid": 1, "stmt": "treatment_for(a,b)."},
            {"sid": 2, "stmt": "treatment_for(a,b)."}]
    out = f.apply_mapping(rows, {("treatment_for", 2): "treats"})
    assert out == [{"sid": 1, "stmt": "treats(a,b)."}, {"sid": 2, "stmt": "treats(a,b)."}]


def test_prompt_keeps_a_range_together_and_both_numbers_of_a_pair():
    prompt = f.translate_prompt(["Treatment between 130/80 mmHg and 160/100 mmHg is less clear."], 0, "hypertension")
    assert "Good: `impaired_glucose_tolerance(plasma_glucose(between,78,111,tenth_mmol_per_l)).`" in prompt
    assert "Never write a range as two statements" in prompt
    assert "Good: `effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).`" in prompt
    assert "Bad: `effect_clarity(treatment,blood_pressure(between,130,160,mmhg),less_clear).`" in prompt
    # The examples themselves must pass the statement checker.
    from aspmed.asp import check_statement
    for stmt in ("impaired_glucose_tolerance(plasma_glucose(between,78,111,tenth_mmol_per_l)).",
                 "effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).",
                 "target(blood_pressure(below,140,90,mmhg),people_with_diabetes)."):
        assert check_statement(stmt) is None


def test_prompt_writes_a_decimal_as_a_scaled_integer_and_never_quotes_one():
    import re

    from aspmed.asp import check_statement

    prompt = f.translate_prompt(["Prevalence was 8.8%."], 0, "diabetes_mellitus")
    assert "Good: `prevalence(diabetes_mellitus,adults,88,tenth_percent).`" in prompt
    assert "`28,tenths`" in prompt and "`between,2,30,tenth_percent`" in prompt
    # The only quoted numeral left in the prompt is the Bad example and the explanation.
    good = [ln for ln in prompt.splitlines() if "Good:" in ln or "->" in ln]
    assert not any(re.search(r'"\d', ln) for ln in good)
    assert check_statement("risk(cardiovascular_disease,10,years,at_least,75,tenth_percent).") is None
    assert check_statement("prevalence(a,b,between,5,10,percent).") is None


def test_scale_words_are_never_merged():
    rows = [{"sid": 0, "stmt": "rr(a,28,tenths)."}, {"sid": 1, "stmt": "rr(b,28,hundredths)."}]
    _, applied, refused = f.merge_constants(rows, [("hundredths", "tenths")])
    assert applied == {} and "quantity words are not merged" in refused[0]


def test_prompt_writes_a_definition_with_a_number_as_a_fact():
    from aspmed.asp import check_statement

    prompt = f.translate_prompt(["Fasting glucose from 6.1 to 6.9 mmol/L is impaired fasting glucose."], 0, "diabetes_mellitus")
    assert "A DEFINITION or THRESHOLD is a FACT, never a rule" in prompt
    good = ["defined_as(impaired_fasting_glucose,fasting_glucose(between,61,69,tenth_mmol_per_l)).",
            "defined_as(hypertensive_crisis,systolic_blood_pressure(at_least,180,mmhg)).",
            "used_when(insulin,children,blood_glucose(above,250,mg_per_dl),hba1c(above,85,tenth_percent))."]
    bad = ["impaired_fasting_glucose(P) :- fasting_glucose(P,between,61,69,tenth_mmol_per_l).",
           "hypertensive_crisis(P) :- systolic(P,S), S >= 180.",
           "used_for(insulin,children) :- blood_glucose(children,above,250,mg_per_dl)."]
    for stmt in good:
        assert f"Good: `{stmt}`" in prompt and check_statement(stmt) is None
    for stmt in bad:
        assert f"Bad: `{stmt}`" in prompt and "rule condition" in check_statement(stmt)


def test_a_rule_with_a_number_in_a_condition_goes_to_the_reask():
    accepted, rejected = f.validate_lines(
        [(0, "igt(P) :- plasma_glucose(P,between,78,111,tenth_mmol_per_l)."),
         (0, "usually(screening_starts(obese_children,age(at_least,10,years)))."),
         (0, "defined_as(igt,plasma_glucose(between,78,111,tenth_mmol_per_l)).")], 0, 1)
    assert [r["stmt"] for r in accepted] == [
        ("screening_starts(obese_children,age(at_least,10,years)) :- "
         "not -screening_starts(obese_children,age(at_least,10,years))."),
        "defined_as(igt,plasma_glucose(between,78,111,tenth_mmol_per_l)).",
    ]
    assert len(rejected) == 1 and "rule condition" in rejected[0][1]


def test_saved_batches_are_reused_unless_fresh(monkeypatch, tmp_path):
    from aspmed.kiro import KiroResult

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it."]))
    replies = iter(["0| treats(metformin,x).", "0| used_for(metformin,x)."])
    calls = []

    def fake_complete(prompt, cwd, *, label):
        calls.append(label)
        return KiroResult(text=next(replies), credits=0.0, ok=True)

    monkeypatch.setattr(f, "complete", fake_complete)

    def build(fresh):
        out = f.formalize("x", source="decontext", batch_size=64, limit=None, workdir=tmp_path,
                          unify_constants=False, fresh=fresh)
        return [ln for ln in out.read_text().splitlines() if not ln.startswith("%")]

    assert build(False) == ["treats(metformin,x)."]
    assert build(False) == ["treats(metformin,x)."] and len(calls) == 1  # the saved batch is used
    assert build(True) == ["used_for(metformin,x)."] and len(calls) == 2  # translated again
    assert len(list((tmp_path / "asp" / "x").glob("batch_*.jsonl"))) == 1


def _scripted(monkeypatch, *texts):
    """Make `complete` return the given replies in turn; returns the prompts it was sent."""
    from aspmed.kiro import KiroResult

    prompts: list[str] = []
    queue = list(texts)

    def fake_complete(prompt, cwd, *, label):
        prompts.append(prompt)
        return KiroResult(text=queue.pop(0), credits=0.0, ok=True)

    monkeypatch.setattr(f, "complete", fake_complete)
    return prompts


SAME = '[{"i": 0, "sentence_counts": "people", "statement_counts": "patients", "verdict": "SAME"}]'
LONG = "proportion(patients,maintain_normal_blood_sugar_after_surgery,many)."
STILL_LONG = "proportion(patients,normal_blood_sugar_after_weight_surgery,many)."


def test_a_rewrite_that_is_rejected_too_is_asked_again(monkeypatch, tmp_path):
    prompts = _scripted(
        monkeypatch,
        f"0| {LONG}",                                    # translation
        f"0| {STILL_LONG}",                              # round 1: another long constant
        "0| maintains_after(patients,blood_sugar,normal,surgery).\n"
        "0| proportion(patients,maintains_normal_sugar,many).",  # round 2 passes
    )
    rows, rejects, ok = f.translate_batch(["Many keep normal sugar after surgery."], 0, tmp_path, "t", "x")
    assert ok and rejects == []
    assert [r["stmt"] for r in rows] == [
        "maintains_after(patients,blood_sugar,normal,surgery).",
        "proportion(patients,maintains_normal_sugar,many).",
    ]
    assert len(prompts) == 3
    # Each round shows the latest rejected statement; a long constant comes with how to split it.
    assert LONG in prompts[1] and "HOW: do not shorten the name" in prompts[1]
    assert "rewrite attempt" not in prompts[1]
    assert STILL_LONG in prompts[2] and LONG not in prompts[2]
    assert "NOTE: this is rewrite attempt 2" in prompts[2]


def test_reask_stops_after_three_rounds_and_reports_what_is_left(monkeypatch, tmp_path):
    prompts = _scripted(monkeypatch, f"0| {LONG}", *[f"0| {STILL_LONG}"] * 3)
    rows, rejects, _ = f.translate_batch(["Many keep normal sugar after surgery."], 0, tmp_path, "t", "x")
    assert rows == [] and len(prompts) == 1 + f.REASK_ROUNDS
    assert len(rejects) == 1 and rejects[0].startswith("s0\tconstant has 6 words") and STILL_LONG in rejects[0]


def test_a_reject_the_reply_says_nothing_about_stays_rejected(monkeypatch, tmp_path):
    _scripted(monkeypatch, "0| treats(a,b).")  # a line for sentence 0 only
    rejects = [(0, "quoted text is not allowed", 'treats(a,"b").'), (1, "constant has 5 words", "p(a_b_c_d_e).")]
    ok, still, called = f.reask(rejects, ["A treats b.", "P holds."], 0, tmp_path, "t", "x")
    assert called and [r["stmt"] for r in ok] == ["treats(a,b)."]
    assert still == [(1, "constant has 5 words", "p(a_b_c_d_e).")]


def test_the_how_examples_pass_the_checker():
    from aspmed.asp import check_statement

    assert check_statement("stable_after(patients,weight,hip_surgery_recovery).") is None
    assert check_statement("proportion(patients,stable_weight,many).") is None
    assert "6 words" in check_statement("proportion(patients,stable_weight_after_hip_surgery_recovery,many).")
    for stmt in ("stable_after(patients,weight,hip_surgery_recovery).", "proportion(patients,stable_weight,many)."):
        assert f"`{stmt}`" in f._LONG_CONSTANT_HOW
    # The hint is added by code, so the saved batches stay valid: neither prompt constant changed.
    assert "HOW:" not in f.REASK_PROMPT and "HOW:" not in f.TRANSLATE_PROMPT


def test_reject_lines_round_trip():
    reject = (217, "constant has 6 words, at most 4 allowed; split it: x", LONG)
    assert f.parse_reject_lines(f._reject_line(*reject) + "\n\nnot a reject line\n") == [reject]


def test_retry_rejects_recovers_a_saved_reject_without_translating_again(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Many keep normal sugar.", "A treats b."]))
    prompts = _scripted(
        monkeypatch,
        f"0| {LONG}\n1| treats(a,b).", *[f"0| {STILL_LONG}"] * 3,   # first build: the claim is lost
        "0| proportion(patients,normal_sugar,many).",              # retry: recovered
        SAME,                                                      # the quantity check reads the batch again
    )

    def build(**kw):
        out = f.formalize("x", source="decontext", batch_size=64, limit=None, workdir=tmp_path,
                          unify_constants=False, **kw)
        return [ln for ln in out.read_text().splitlines() if not ln.startswith("%")]

    assert build() == ["treats(a,b)."]
    assert "s0\t" in (tmp_path / "asp" / "x.rejects.txt").read_text()
    assert build() == ["treats(a,b)."] and len(prompts) == 4          # saved batch, nothing asked
    assert build(retry_rejects=True) == ["proportion(patients,normal_sugar,many).", "treats(a,b)."]
    assert len(prompts) == 6 and STILL_LONG in prompts[4]
    assert (tmp_path / "asp" / "x.rejects.txt").read_text() == ""
    assert build(retry_rejects=True)[0] == "proportion(patients,normal_sugar,many)." and len(prompts) == 6


def _build(tmp_path, **kw):
    out = f.formalize("x", source="decontext", batch_size=64, limit=None, workdir=tmp_path, **kw)
    return out.read_text()


RENAME_OK = '[{"i": 0, "verdict": "SAME", "why": "same relation"}]'


def test_unification_results_are_saved_and_a_rerun_writes_the_same_program(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it.", "Insulin too."]))
    prompts = _scripted(
        monkeypatch,
        "0| treats(metformin,x).\n1| treatment_for(insulin_therapy,x).\n1| is_a(insulin,drug).",
        "NONE",                               # constants used once in the batch
        "treatment_for -> treats", RENAME_OK,  # predicates, and the check of the rename
        "insulin_therapy -> insulin",         # constants across batches
        '[{"i": 0, "verdict": "SAME", "why": "same drug"}]',
    )
    first = _build(tmp_path)
    assert "treats(insulin,x)." in first and "treatment_for" not in first and len(prompts) == 6
    saved = json.loads((tmp_path / "asp" / "x.unify.json").read_text())
    assert saved["predicates"]["mapping"] == {"treatment_for/2": "treats"}
    assert saved["constants"]["merges"] == {"insulin_therapy": "insulin"}
    # Nothing is asked again, and the program is the same, byte for byte.
    assert _build(tmp_path) == first and len(prompts) == 6


def test_a_unification_pass_with_a_failed_call_is_asked_again(monkeypatch, tmp_path):
    import json

    from aspmed.kiro import KiroResult

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it.", "Insulin too."]))
    replies = [("0| treats(metformin,x).\n1| treatment_for(insulin,x).", True), ("", False),
               ("treatment_for -> treats", True), (RENAME_OK, True)]
    calls = []

    def fake_complete(prompt, cwd, *, label):
        calls.append(label)
        text, ok = replies.pop(0)
        return KiroResult(text=text, credits=0.0, ok=ok)

    monkeypatch.setattr(f, "complete", fake_complete)
    assert "treatment_for(insulin,x)." in _build(tmp_path, unify_constants=False)
    assert "predicates" not in json.loads((tmp_path / "asp" / "x.unify.json").read_text())
    assert "treats(insulin,x)." in _build(tmp_path, unify_constants=False)   # asked again
    assert calls == ["asp-x-b64-0", "reconcile-x-a2-0", "reconcile-x-a2-0", "reconcile-x-check-0"]
    assert _build(tmp_path, unify_constants=False).count("treats(") == 2 and len(calls) == 4


def test_unification_is_asked_again_when_the_statements_change(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it.", "Insulin too."]))
    prompts = _scripted(
        monkeypatch,
        "0| treats(metformin,x).\n1| treatment_for(insulin,x).", "treatment_for -> treats", RENAME_OK,
        "0| treats(metformin,x).\n1| used_for(insulin,x).", "NONE",
    )
    assert "treatment_for" not in _build(tmp_path, unify_constants=False)
    again = _build(tmp_path, unify_constants=False, fresh=True)
    assert "used_for(insulin,x)." in again and len(prompts) == 5


def test_a_new_predicate_does_not_reopen_earlier_decisions(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it.", "Insulin too."]))
    prompts = _scripted(
        monkeypatch,
        "0| treats(metformin,x).\n1| treatment_for(insulin,x).", "treatment_for -> treats", RENAME_OK,
        "0| treats(metformin,x).\n1| treatment_for(insulin,x).\n1| used_for(aspirin,x).",
        "treats -> used_for", RENAME_OK,   # would rename a predicate an earlier run decided to keep
    )
    first = _build(tmp_path, unify_constants=False)
    second = _build(tmp_path, unify_constants=False, fresh=True)
    assert len(prompts) == 6
    # The earlier rename and the earlier name are kept. The two names mean the same, so the
    # pair is turned round and the new name is the one renamed.
    assert second.splitlines() == [*first.splitlines(), "treats(aspirin,x)."]
    # The question was asked on the statements as the saved decisions leave them.
    assert "treatment_for" not in prompts[4] and "used_for (1)" in prompts[4]
    # The check sees the statements that use each predicate, with their sentences.
    assert "RENAME: treats (2 arguments)\n  treats(metformin,x).\n    from: Metformin treats it." in prompts[5]
    assert "KEEP: used_for (2 arguments)\n  used_for(aspirin,x).\n    from: Insulin too." in prompts[5]
    saved = json.loads((tmp_path / "asp" / "x.unify.json").read_text())["predicates"]
    assert saved["mapping"] == {"treatment_for/2": "treats", "used_for/2": "treats"}
    assert saved["seen"] == ["treatment_for/2", "treats/2", "used_for/2"]
    assert _build(tmp_path, unify_constants=False) == second and len(prompts) == 6


def test_a_new_constant_does_not_reopen_earlier_merges(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it.", "Insulin too."]))
    translation = "0| treats(metformin,x).\n1| treats(insulin_therapy,x).\n1| is_a(insulin,drug)."
    prompts = _scripted(
        monkeypatch,
        translation, "NONE", "NONE", "insulin_therapy -> insulin",
        '[{"i": 0, "verdict": "SAME", "why": "same drug"}]',
        translation + "\n1| given_as(metformin_tablets,x).", "NONE", "NONE",
        # The first pair is between old names. The second would drop the old name for the new.
        "metformin -> insulin\nmetformin -> metformin_tablets",
        '[{"i": 0, "verdict": "SAME", "why": "same drug"}]',
    )
    first = _build(tmp_path)
    assert "treats(insulin,x)." in first and len(prompts) == 5
    second = _build(tmp_path, fresh=True)
    assert len(prompts) == 10
    # Only the pair with the new name was checked, and the earlier merge still holds.
    assert "metformin_tablets" in prompts[9] and "DROP: metformin\n" not in prompts[9]
    assert "given_as(metformin,x)." in second and "treats(insulin,x)." in second
    assert "treats(metformin,x)." in second and "insulin_therapy" not in second
    saved = json.loads((tmp_path / "asp" / "x.unify.json").read_text())["constants"]
    assert saved["merges"] == {"insulin_therapy": "insulin", "metformin_tablets": "metformin"}
    assert _build(tmp_path) == second and len(prompts) == 10


MISCOUNTED = "proportion(providers,faces_obstacle,many)."
DIFFERENT = ('[{"i": 0, "sentence_counts": "obstacles", "statement_counts": "providers", '
             '"verdict": "DIFFERENT"}]')


def test_quantity_check_reports_what_it_finds_and_leaves_the_rows_alone(monkeypatch, tmp_path):
    rows = [{"sid": 0, "stmt": MISCOUNTED}, {"sid": 0, "stmt": "obstacle(providers,cost)."},
            {"sid": 1, "stmt": "proportion(death_figure,approximate,some)."},
            {"sid": 2, "stmt": "adverse_effects(warfarin,many)."}]
    before = [dict(r) for r in rows]
    prompts = _scripted(monkeypatch, """[
        {"i": 0, "sentence_counts": "obstacles", "statement_counts": "providers", "verdict": "DIFFERENT"},
        {"i": 1, "sentence_counts": "", "statement_counts": "figures", "verdict": "NONE"},
        {"i": 2, "sentence_counts": "adverse effects", "statement_counts": "adverse effects", "verdict": "SAME"}]""")
    sentences = ["Providers face many obstacles.", "Some two million die.", "Warfarin has many adverse effects."]
    findings, ok = f.check_quantities(rows, sentences, 0, tmp_path, "q")
    assert ok and rows == before                      # nothing is taken out or rewritten
    assert findings == [                              # DIFFERENT and NONE are reported, SAME is not
        {"sid": 0, "stmt": MISCOUNTED, "verdict": "different",
         "sentence_counts": "obstacles", "statement_counts": "providers"},
        {"sid": 1, "stmt": "proportion(death_figure,approximate,some).", "verdict": "none",
         "sentence_counts": "", "statement_counts": "figures"},
    ]
    # Only statements with a quantity word are shown, each with its own sentence.
    assert "obstacle(providers,cost)." not in prompts[0]
    assert "SENTENCE: Some two million die.\nSTATEMENT: proportion(death_figure,approximate,some)." in prompts[0]


def test_quantity_check_says_when_it_got_no_verdict(monkeypatch, tmp_path):
    rows = [{"sid": 0, "stmt": MISCOUNTED}]
    for reply in ("not json", "[]", '[{"i": 5, "verdict": "DIFFERENT"}]', '[{"i": 0, "verdict": "MAYBE"}]'):
        _scripted(monkeypatch, reply)
        assert f.check_quantities(rows, ["Providers face many obstacles."], 0, tmp_path, "q") == ([], False)
    prompts = _scripted(monkeypatch)
    plain = [{"sid": 0, "stmt": "treats(a,b)."}]
    assert f.check_quantities(plain, ["A treats b."], 0, tmp_path, "q") == ([], True) and prompts == []


def test_translating_a_batch_does_not_send_a_miscounted_statement_back(monkeypatch, tmp_path):
    prompts = _scripted(monkeypatch, f"0| {MISCOUNTED}\n0| obstacle(providers,cost).")
    rows, rejects, ok = f.translate_batch(["Providers face many obstacles."], 0, tmp_path, "t", "x")
    assert ok and rejects == [] and len(prompts) == 1     # the translation, and nothing after it
    assert [r["stmt"] for r in rows] == [MISCOUNTED, "obstacle(providers,cost)."]


def _statements(tmp_path, **kw):
    out = f.formalize("x", source="decontext", batch_size=64, limit=None, workdir=tmp_path,
                      unify_constants=False, **kw)
    return [ln for ln in out.read_text().splitlines() if not ln.startswith("%")]


def test_a_reported_statement_stays_in_the_program_and_the_findings_are_reused(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Providers face many obstacles."]))
    prompts = _scripted(monkeypatch, f"0| {MISCOUNTED}", DIFFERENT)
    report_path = tmp_path / "asp" / "x.quantity_report.json"

    assert _statements(tmp_path) == [MISCOUNTED] and len(prompts) == 2   # translated, then checked
    report = json.loads(report_path.read_text())
    assert report["batches_not_checked"] == [] and "no statement is changed" in report["note"]
    assert report["findings"] == [{
        "sid": 0, "sentence": "Providers face many obstacles.", "statement": MISCOUNTED,
        "verdict": "different", "sentence_counts": "obstacles", "statement_counts": "providers"}]
    # The rejects file is for the checker's failures: a reported statement is not one of them.
    assert (tmp_path / "asp" / "x.rejects.txt").read_text() == ""
    # A rerun, with or without --check-saved, asks nothing and writes the same report.
    assert _statements(tmp_path) == [MISCOUNTED] and len(prompts) == 2
    assert _statements(tmp_path, check_saved=True) == [MISCOUNTED] and len(prompts) == 2
    assert json.loads(report_path.read_text()) == report


def test_check_saved_reports_on_a_saved_batch_that_was_not_checked(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Providers face many obstacles."]))
    prompts = _scripted(monkeypatch, f"0| {MISCOUNTED}", SAME, "not json", DIFFERENT)
    report_path = tmp_path / "asp" / "x.quantity_report.json"
    _statements(tmp_path)
    saved = next((tmp_path / "asp" / "x").glob("batch_*.quantity.json"))
    saved.unlink()   # a batch saved before the check kept its findings

    assert _statements(tmp_path) == [MISCOUNTED] and len(prompts) == 2   # not checked, and said so
    assert json.loads(report_path.read_text())["batches_not_checked"] == [0]
    # A check that gets no verdict is not saved, and the batch still counts as not checked.
    assert _statements(tmp_path, check_saved=True) == [MISCOUNTED] and len(prompts) == 3
    assert not saved.exists() and json.loads(report_path.read_text())["batches_not_checked"] == [0]
    # The next one reports the statement, saves the finding, and changes nothing in the program.
    assert _statements(tmp_path, check_saved=True) == [MISCOUNTED] and len(prompts) == 4
    report = json.loads(report_path.read_text())
    assert report["batches_not_checked"] == [] and [x["statement"] for x in report["findings"]] == [MISCOUNTED]
    assert json.loads(saved.read_text())["findings"][0]["verdict"] == "different"
    assert _statements(tmp_path) == [MISCOUNTED] and len(prompts) == 4


def test_the_report_gives_a_statement_as_the_program_has_it_after_a_rename(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Providers face many obstacles.",
                                                                    "Clinics need several visits."]))
    _scripted(
        monkeypatch,
        "0| has_many(providers,obstacle,many).\n0| obstacle(providers,cost).\n"
        "1| has_several(visit,clinics,several).\n1| needs(clinics,visit).",
        '[{"i": 0, "sentence_counts": "obstacles", "statement_counts": "obstacles", "verdict": "SAME"},'
        ' {"i": 1, "sentence_counts": "visits", "statement_counts": "clinics", "verdict": "DIFFERENT"}]',
        "NONE", "has_several -> has_many", RENAME_OK,   # predicates with two arguments, then three
    )
    program = _build(tmp_path, unify_constants=False)
    assert "has_many(visit,clinics,several)." in program and "has_several" not in program
    (finding,) = json.loads((tmp_path / "asp" / "x.quantity_report.json").read_text())["findings"]
    assert finding["statement"] == "has_many(visit,clinics,several)."
    assert finding["as_translated"] == "has_several(visit,clinics,several)."
    assert finding["sid"] == 1 and finding["sentence"] == "Clinics need several visits."


def test_quantity_check_prompt_examples_pass_the_checker():
    from aspmed.asp import check_statement

    for stmt in ("proportion(drug,has_adverse_effects,many).", "proportion(procedure,visits,several).",
                 "adverse_effects(warfarin,many)."):
        assert stmt[:-1] in f.QUANTITY_CHECK_PROMPT and check_statement(stmt) is None
    f.QUANTITY_CHECK_PROMPT.format(items="x")  # no stray braces


def test_the_reask_shows_what_the_sentence_already_has_and_drops_a_repeat(monkeypatch, tmp_path):
    have = [{"sid": 0, "stmt": "obstacle(providers,cost)."}, {"sid": 1, "stmt": "treats(a,b)."}]
    reject = (0, "constant has 5 words", "p(a_b_c_d_e).")
    prompts = _scripted(monkeypatch, "0| obstacle(providers,cost).\n0| obstacle(providers,time).",
                        "0| obstacle(providers,cost).")
    sentences = ["Providers face cost and time obstacles.", "A treats b."]
    ok, still, _ = f.reask([reject], sentences, 0, tmp_path, "t", "x", have=have)
    # The statement the sentence already has is shown, and is not accepted a second time.
    assert "Already accepted for these sentences." in prompts[0]
    assert "0| obstacle(providers,cost)." in prompts[0] and "treats(a,b)" not in prompts[0]
    assert [r["stmt"] for r in ok] == ["obstacle(providers,time)."] and still == []
    # A reply that only repeats what is there recovers nothing, so the reject stays.
    ok, still, _ = f.reask([reject], sentences, 0, tmp_path, "t", "x", have=have)
    assert ok == [] and still == [reject]


def test_later_rounds_see_what_earlier_rounds_accepted(monkeypatch, tmp_path):
    prompts = _scripted(
        monkeypatch,
        f"0| {LONG}\n0| treats(a,b).",
        f"0| after(surgery,normal_sugar).\n0| {STILL_LONG}",       # round 1: one line passes
        "0| proportion(patients,normal_sugar,many).",              # round 2
    )
    rows, rejects, _ = f.translate_batch(["Many keep normal sugar after surgery."], 0, tmp_path, "t", "x")
    assert rejects == [] and len(rows) == 3
    assert "0| treats(a,b)." in prompts[1] and "after(surgery" not in prompts[1]
    assert "0| treats(a,b).\n0| after(surgery,normal_sugar)." in prompts[2]


def test_a_proportion_statement_is_checked_whatever_word_it_carries(monkeypatch, tmp_path):
    # `multiple` is not one of the quantity words, but the statement still counts its Group.
    rows = [{"sid": 0, "stmt": "proportion(primary_hypertension,risk_factor,multiple)."},
            {"sid": 0, "stmt": "{ proportion(drugs,cause_harm,numerous) }."},
            {"sid": 0, "stmt": "disproportion(a,b)."}]
    prompts = _scripted(monkeypatch, """[
        {"i": 0, "sentence_counts": "risk factors", "statement_counts": "primary hypertension", "verdict": "DIFFERENT"},
        {"i": 1, "sentence_counts": "drugs", "statement_counts": "drugs", "verdict": "SAME"}]""")
    findings, ok = f.check_quantities(rows, ["Primary hypertension has multiple risk factors."], 0, tmp_path, "q")
    assert ok and [x["stmt"] for x in findings] == [rows[0]["stmt"]]
    assert findings[0]["sentence_counts"] == "risk factors"
    assert findings[0]["statement_counts"] == "primary hypertension"
    assert "Item 1" in prompts[0] and "Item 2" not in prompts[0] and "disproportion" not in prompts[0]


def test_prompt_separates_a_share_of_a_group_from_having_many_of_something():
    from aspmed.asp import check_statement

    prompt = f.translate_prompt(["Primary hypertension has many risk factors."], 0, "hypertension")
    assert "Write `has_many(Owner,Thing,many)`" in prompt and "SHARE OF A GROUP" in prompt
    for stmt in ("has_many(warfarin,drug_interaction,many).", "has_many(procedure,visit,several)."):
        assert f"`{stmt}`" in prompt.replace("9| ", "").replace("10| ", "") and check_statement(stmt) is None
    assert "Bad: `proportion(warfarin,has_drug_interactions,many).`" in prompt
    assert "Bad: `proportion(procedure,visit,several).`" in prompt
    # The check reads has_many the same way.
    assert "`has_many(Owner,Thing,many)` says that the Owner has many of the Thing" in f.QUANTITY_CHECK_PROMPT


def test_prompt_keeps_frequency_and_degree_words_out_of_the_quantity_predicates():
    from aspmed.asp import check_statement

    prompt = f.translate_prompt(["Diabetes is a group of common endocrine diseases."], 0, "diabetes")
    assert "A FREQUENCY or DEGREE word is not a quantity word" in prompt
    for stmt in ("common(migraine).", "regulated_by(heat_loss,skin,mainly).", "most_popular(aspirin,drug)."):
        assert f"| {stmt}`" in prompt and check_statement(stmt) is None
    for bad in ("proportion(neurological_disorder,migraine,many).",
                "proportion(heat_loss_process,regulated_by_skin,most).", "popular(aspirin,most)."):
        assert f"Bad: `{bad}`" in prompt
    # The examples are not sentences of the pages, so a page's own sentence tests the rule.
    assert "endocrine" not in f.TRANSLATE_PROMPT and "glucagon" not in f.TRANSLATE_PROMPT


def test_has_many_statements_are_checked(monkeypatch, tmp_path):
    rows = [{"sid": 0, "stmt": "has_many(risk_factor,primary_hypertension,multiple)."},
            {"sid": 0, "stmt": MISCOUNTED}]
    prompts = _scripted(monkeypatch, """[
        {"i": 0, "sentence_counts": "risk factors", "statement_counts": "primary hypertension", "verdict": "DIFFERENT"},
        {"i": 1, "sentence_counts": "obstacles", "statement_counts": "providers", "verdict": "DIFFERENT"}]""")
    findings, ok = f.check_quantities(rows, ["It has multiple risk factors; providers face many obstacles."],
                                      0, tmp_path, "q")
    assert ok and len(rows) == 2 and "has_many(risk_factor" in prompts[0]
    assert [x["stmt"] for x in findings] == [r["stmt"] for r in rows]


def test_a_chain_of_new_predicates_ends_at_the_earlier_name(monkeypatch, tmp_path):
    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it.", "Insulin too."]))
    _scripted(
        monkeypatch,
        "0| treats(metformin,x).\n1| is_for(insulin,x).", "NONE",
        "0| treats(metformin,x).\n1| is_for(insulin,x).\n1| remedy_for(aspirin,x).\n1| used_for(statin,x).",
        "remedy_for -> used_for\ntreats -> used_for",   # used_for is new, treats is not
        '[{"i": 0, "verdict": "SAME", "why": ""}, {"i": 1, "verdict": "SAME", "why": ""}]',
    )
    _build(tmp_path, unify_constants=False)
    second = _build(tmp_path, unify_constants=False, fresh=True)
    assert "treats(aspirin,x)." in second and "treats(statin,x)." in second
    assert "used_for" not in second and "remedy_for" not in second and "is_for(insulin,x)." in second


def test_a_rename_the_check_does_not_confirm_is_not_made(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["A monitor is available.", "It runs a day."]))
    translation = ("0| available(monitor,24,hours).\n1| duration(monitoring,24,hours).\n"
                   "1| lasts(monitoring,24,hours).\n1| note(available,monitor,x).")
    prompts = _scripted(
        monkeypatch, translation, "available -> duration\nlasts -> duration",
        '[{"i": 0, "verdict": "DIFFERENT", "why": "being available is not a length of time"}, '
        '{"i": 1, "verdict": "SAME", "why": "both give how long"}]',
    )
    program = _build(tmp_path, unify_constants=False)
    assert "available(monitor,24,hours)." in program and "lasts(" not in program
    assert program.count("duration(monitoring,24,hours).") == 1
    # A predicate name that other statements use as a term is pointed out to the check.
    assert "Statements that use the name available as a term:\n  note(available,monitor,x)." in prompts[2]
    saved = json.loads((tmp_path / "asp" / "x.unify.json").read_text())["predicates"]
    assert saved["mapping"] == {"lasts/3": "duration"}
    why = "the check did not confirm they state the same relation (being available is not a length of time)"
    assert saved["refused"] == [f"available/3 -> duration: {why}"]
    # The refused rename is a decision too: it is not proposed to the check again.
    assert _build(tmp_path, unify_constants=False) == program and len(prompts) == 3


def test_a_rename_without_a_verdict_is_not_made_and_the_pass_is_asked_again(monkeypatch, tmp_path):
    import json

    monkeypatch.chdir(tmp_path)
    monkeypatch.setattr(f, "load_page", lambda title, source: ("X", ["Metformin treats it.", "Insulin too."]))
    prompts = _scripted(
        monkeypatch, "0| treats(metformin,x).\n1| treatment_for(insulin,x).",
        "treatment_for -> treats", "not json",
        "treatment_for -> treats", RENAME_OK,
    )
    assert "treatment_for(insulin,x)." in _build(tmp_path, unify_constants=False)
    assert "predicates" not in json.loads((tmp_path / "asp" / "x.unify.json").read_text())
    assert "treats(insulin,x)." in _build(tmp_path, unify_constants=False) and len(prompts) == 5


def test_rename_check_prompt_has_no_stray_braces():
    f.RENAME_VERIFY_PROMPT.format(items="x")
