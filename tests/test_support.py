from aspmed import support

PROGRAM = """% s0: Metformin treats type 2 diabetes.
treats(metformin,type_2_diabetes).
% s1: Insulin may treat it too.
{ treats(insulin,type_2_diabetes) }.
% s2: A drug that treats a disease is used for it.
used_for(D,X) :- treats(D,X).
% s3: Exercise usually helps, and smoking does not.
helps(exercise,type_2_diabetes) :- not -helps(exercise,type_2_diabetes).
-helps(smoking,type_2_diabetes).
"""


def test_sentences_carry_their_statements():
    sentences = support.sentences_of(PROGRAM)
    assert [s.sid for s in sentences] == [0, 1, 2, 3]
    assert sentences[1].text == "Insulin may treat it too."
    assert sentences[3].statements[1] == "-helps(smoking,type_2_diabetes)."


def test_head_of_strips_conditions_braces_and_spaces():
    assert support.head_of("{ treats(insulin, x) } :- severe(x).") == "treats(insulin,x)"
    assert support.head_of("helps(a,b) :- not -helps(a,b).") == "helps(a,b)"
    assert support.head_of("-helps(smoking,x).") == "-helps(smoking,x)"


def test_answer_atoms_mark_what_is_only_possible():
    assert support.answer_atoms(["metformin", "possible: insulin", "men,28,tenths"]) == [
        {"atom": "ans(metformin).", "certain": True},
        {"atom": "ans(insulin).", "certain": False},
        {"atom": "ans(men,28,tenths).", "certain": True},
    ]


def test_supporting_statements_name_the_statement_and_sentence_behind_each_condition():
    found = support.supporting_statements(PROGRAM, "ans(D) :- treats(D,type_2_diabetes).")
    assert [(x["atom"], x["certain"]) for x in found] == [
        ("treats(insulin,type_2_diabetes)", False),     # a possibility: some answer sets only
        ("treats(metformin,type_2_diabetes)", True),
    ]
    assert found[1]["statements"] == [
        {"sid": 0, "sentence": "Metformin treats type 2 diabetes.",
         "statement": "treats(metformin,type_2_diabetes)."}]
    assert found[0]["statements"][0]["statement"] == "{ treats(insulin,type_2_diabetes) }."


def test_an_atom_derived_by_a_rule_points_at_the_rule():
    found = support.supporting_statements(PROGRAM, "ans(D) :- used_for(D,_).")
    assert [x["atom"] for x in found] == ["used_for(insulin,type_2_diabetes)", "used_for(metformin,type_2_diabetes)"]
    assert found[1]["statements"] == [
        {"sid": 2, "sentence": "A drug that treats a disease is used for it.",
         "statement": "used_for(D,X) :- treats(D,X).", "rule": True}]


def test_negated_and_default_statements_and_ground_yes_no_rules():
    found = support.supporting_statements(
        PROGRAM, "ans(no) :- -helps(smoking,type_2_diabetes).\nans(yes) :- helps(exercise,type_2_diabetes).")
    assert {x["atom"]: x["statements"][0]["sid"] for x in found} == {
        "-helps(smoking,type_2_diabetes)": 3, "helps(exercise,type_2_diabetes)": 3}
    assert all(x["certain"] for x in found)


def test_only_positive_conditions_are_recorded_and_a_bad_query_gives_nothing():
    found = support.supporting_statements(
        PROGRAM, "ans(D) :- treats(D,X), not helps(D,X), X != insulin.")
    assert {x["atom"] for x in found} == {"treats(metformin,type_2_diabetes)", "treats(insulin,type_2_diabetes)"}
    assert support.supporting_statements(PROGRAM, "ans(D) :- treats(D") == []
    assert support.supporting_statements(PROGRAM, "ans(x).") == []
    assert support.supporting_statements(PROGRAM, "ans(D) :- unknown(D).") == []
