import math

from aspmed.embeddings import EmbeddingIndex, chunks, mean, normalize


def test_chunks_keep_sentence_boundaries_and_cut_one_oversized_sentence():
    assert chunks(["aaaa", "bb", "ccc"], max_chars=7) == ["aaaa bb", "ccc"]
    assert chunks(["abcdefgh"], max_chars=3) == ["abc", "def", "gh"]


def test_normalize_and_weighted_mean():
    assert normalize([3.0, 4.0]) == [0.6, 0.8]
    got = mean([([1.0, 0.0], 3), ([0.0, 1.0], 1)])
    assert math.isclose(sum(v * v for v in got), 1.0)
    assert got[0] > got[1]


def test_index_embeds_documents_ahead_of_time_and_ranks_by_cosine_similarity():
    calls = []
    vectors = {
        "heart words": [1.0, 0.0],
        "sugar words": [0.0, 1.0],
        "heart question": [0.9, 0.1],
    }

    def embed(text, label):
        calls.append((text, label))
        return vectors[text], len(text)

    index = EmbeddingIndex.build({"heart": ["heart words"], "diabetes": ["sugar words"]}, embed)
    assert [label for _, label in calls] == [
        "embed-document-heart-0", "embed-document-diabetes-0"]
    ranked = index.rank("heart question")
    assert [micro_theory_id for micro_theory_id, _ in ranked] == ["heart", "diabetes"]
    assert calls[-1] == ("heart question", "embed-question-simple")
