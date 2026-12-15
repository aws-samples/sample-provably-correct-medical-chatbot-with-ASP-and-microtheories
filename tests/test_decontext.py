from aspmed.decontext import build_items, check_rewrite

CTX = ["Diabetes is common.", "Type 1 diabetes starts early."]


def test_accepts_topic_and_context_words():
    assert check_rewrite("Rates are similar in women and men.",
                         "Diabetes rates are similar in women and men.", CTX, "diabetes") is None
    assert check_rewrite("It starts early.", "Type 1 diabetes starts early.", CTX, "diabetes") is None


def test_rejects_words_from_nowhere():
    reason = check_rewrite("Metformin is used upon diagnosis.",
                           "Metformin is used upon diagnosis of type 2 in children.", CTX, "diabetes")
    assert reason and "added words" in reason


def test_rejects_dropped_facts():
    reason = check_rewrite("Rates rose by 5 percent in women.", "Diabetes rates rose.", CTX, "diabetes")
    assert reason and "dropped words" in reason


def test_allows_replacing_a_generic_noun():
    assert check_rewrite("The disease can lead to complications.",
                         "Diabetes can lead to complications.", CTX, "diabetes") is None


def test_items_show_only_the_preceding_sentences():
    text = build_items(["a1.", "b2.", "c3.", "d4.", "e5."], 4, ["e5."], 2)
    assert "[context] c3." in text and "[context] d4." in text and "b2." not in text
