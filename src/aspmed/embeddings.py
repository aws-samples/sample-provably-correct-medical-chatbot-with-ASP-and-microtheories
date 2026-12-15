"""Document embeddings and semantic routing for Simple Chat across all micro-theories.

Each source document is split on sentence boundaries to stay below Titan's input limit. A
normalized embedding is computed per chunk; their character-weighted mean is normalized into one
vector for the micro-theory. Query time needs one more embedding, then cosine similarity (a dot
product of normalized vectors) orders the micro-theories.
"""

from __future__ import annotations

import json
import math
import os
from collections.abc import Callable
from dataclasses import dataclass

from aspmed.llm import _record_bedrock

TITAN_MODEL = "amazon.titan-embed-text-v2:0"
MAX_CHARS = 30_000  # Titan V2 also caps at 8,192 tokens; medical text needs token headroom.
TITAN_INPUT_USD_PER_MILLION = 0.02
Vector = list[float]
Embed = Callable[[str, str], tuple[Vector, int]]


def chunks(sentences: list[str], max_chars: int = MAX_CHARS) -> list[str]:
    """Join complete sentences into chunks no longer than `max_chars` where possible."""
    out: list[str] = []
    current: list[str] = []
    length = 0
    for sentence in sentences:
        sentence = sentence.strip()
        if not sentence:
            continue
        added = len(sentence) + (1 if current else 0)
        if current and length + added > max_chars:
            out.append(" ".join(current))
            current, length = [], 0
        # An exceptional single sentence longer than the model limit is cut rather than dropped.
        if not current and len(sentence) > max_chars:
            out.extend(sentence[i:i + max_chars] for i in range(0, len(sentence), max_chars))
            continue
        current.append(sentence)
        length += len(sentence) + (1 if len(current) > 1 else 0)
    if current:
        out.append(" ".join(current))
    return out


def normalize(vector: Vector) -> Vector:
    norm = math.sqrt(sum(value * value for value in vector))
    return [value / norm for value in vector] if norm else vector


def mean(vectors: list[tuple[Vector, int]]) -> Vector:
    """Character-weighted, normalized mean of chunk vectors."""
    if not vectors:
        return []
    size = len(vectors[0][0])
    total = sum(weight for _, weight in vectors) or len(vectors)
    combined = [sum(vector[i] * weight for vector, weight in vectors) / total
                for i in range(size)]
    return normalize(combined)


def titan_embed(text: str, label: str) -> tuple[Vector, int]:
    """Embed text with Titan V2 and record token usage/cost. Returns (vector, char weight)."""
    import boto3

    model = os.environ.get("ASPMED_EMBEDDING_MODEL", TITAN_MODEL)
    client = boto3.client("bedrock-runtime", region_name=os.environ.get("AWS_REGION"))
    response = client.invoke_model(
        modelId=model,
        contentType="application/json",
        accept="application/json",
        body=json.dumps({"inputText": text, "dimensions": 1024, "normalize": True}),
    )
    payload = json.loads(response["body"].read())
    tokens = int(payload.get("inputTextTokenCount", 0))
    _record_bedrock(
        label, model, {"inputTokens": tokens, "outputTokens": 0},
        input_rate=float(os.environ.get("ASPMED_EMBEDDING_INPUT_USD_PER_MILLION",
                                        TITAN_INPUT_USD_PER_MILLION)),
        output_rate=0.0,
    )
    return [float(value) for value in payload["embedding"]], len(text)


@dataclass
class EmbeddingIndex:
    vectors: dict[str, Vector]
    embed: Embed = titan_embed

    @classmethod
    def build(cls, documents: dict[str, list[str]], embed: Embed = titan_embed) -> EmbeddingIndex:
        vectors: dict[str, Vector] = {}
        for micro_theory_id, sentences in documents.items():
            pieces = chunks(sentences)
            embedded = [embed(text, f"embed-document-{micro_theory_id}-{i}")
                        for i, text in enumerate(pieces)]
            vectors[micro_theory_id] = mean(embedded)
        return cls(vectors, embed)

    def rank(self, question: str, label: str = "embed-question-simple") -> list[tuple[str, float]]:
        query, _ = self.embed(question, label)
        query = normalize(query)
        return sorted(
            ((micro_theory_id, sum(a * b for a, b in zip(query, vector, strict=True)))
             for micro_theory_id, vector in self.vectors.items()),
            key=lambda item: (-item[1], item[0]),
        )
