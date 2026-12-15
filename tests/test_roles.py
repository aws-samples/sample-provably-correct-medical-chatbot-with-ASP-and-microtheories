from aspmed import roles
from aspmed.query import predicate_listing


def test_parse_reply_checks_arity_and_name():
    exp = {"treats/2": 2, "x/1": 1}
    out = roles.parse_reply(
        "treats/2: treats(Drug,Disease) -- Drug is used to treat Disease\n"
        "x/1: x(A,B) -- wrong arity\n"
        "y/1: y(A) -- not expected\n",
        exp,
    )
    assert out == {"treats/2": {"signature": "treats(Drug,Disease)", "gloss": "Drug is used to treat Disease"}}


def test_listing_uses_roles_when_present():
    prog = "treats(m,t2d).\nis_a(a,b).\n"
    r = {"treats/2": {"signature": "treats(Drug,Disease)", "gloss": "Drug treats Disease"}}
    lines = predicate_listing(prog, r).splitlines()
    assert lines[1] == "treats(Drug,Disease): Drug treats Disease. e.g. treats(m,t2d)."
    assert lines[0] == "is_a/2: is_a(a,b)."


def test_examples_follow_sentence_comments():
    prog = "% s3: a sentence\np(a).\np(b).\n% s7: other\nq(a,b).\n"
    ex = roles._examples(prog)
    assert ex["p/1"] == [("p(a).", 3), ("p(b).", 3)] and ex["q/2"] == [("q(a,b).", 7)]
