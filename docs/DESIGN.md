# Design

## Goal

Prove the concept on one Wikipedia page (Diabetes), then scale to more pages.

## Why ASP

Unlike first-order logic or OWL DL, ASP has default negation and closed-world reasoning. It
can state "normally X, unless Y" and give a definite "no" when nothing supports an answer.
Medical text is full of exceptions and typical cases, which ASP expresses directly.

## Stages and artifacts

| Stage | Input | Output |
|---|---|---|
| Parse | Wikipedia title | `data/sentences/<title>.txt` |
| QA extraction | sentences | `data/qa/<title>.jsonl` (sentence id, question, answer) |
| Formalize | sentences | `asp/<title>.lp`, merged into `asp/knowledge.lp` |
| Validate | QA pairs, program | per-pair: query result matches gold answer |
| Chat | question | ASP query, clingo answer sets, verbalized reply |

## Open decisions

- Predicate vocabulary: grown by the LLM per batch, then reconciled by renaming duplicate
  predicates (same meaning, same argument order). Entity names are not reconciled.
- Query form: brave versus cautious consequences over the answer sets.
- Answer checking: LLM judge on verbalized answers, or exact match on query atoms.
