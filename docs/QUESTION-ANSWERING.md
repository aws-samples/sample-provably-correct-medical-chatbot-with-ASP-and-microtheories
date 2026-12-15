# How a question is answered

This document follows one question through the question answerer, step by step, and shows what
each step takes in and what it produces. The code is `src/aspmed/query.py` (steps 1 to 6) and
`src/aspmed/evaluate.py` (step 7). Nothing in the answerer writes to the theory: it reads the
program, builds a throwaway query, runs clingo and reports the result.

The worked example uses the question

> What kind of genetic mutations can lead to defects in beta cell function?

against `asp/diabetes.v10.lp`. The query shown in step 3 is a real reply from kiro-cli for that
program. Other programs may encode the same sentence differently (for example with the arguments
of `type_of` in the other order), which changes the query the model has to write but not the steps.

## Inputs

The answerer has three inputs. Nothing else is consulted: not the Wikipedia page, not the
sentences, not the question-answer pairs.

| Input | Where it comes from | Used in step |
|---|---|---|
| The theory, `asp/<title>.lp` | Built earlier by `python -m aspmed.formalize` from the decontextualized sentences. A plain clingo program: facts, choice rules, defaults and a few conditional rules. Comment lines (`% s109: ...`) name each statement's source sentence; the answerer skips them. | 2, 5 |
| The question | Free text from the user or from a QA pair. | 2, 3, 6 |
| Two prompt templates | `PROMPT` (question to query) and `VERBALIZE_PROMPT` (terms to sentence), both Python strings in `query.py`. | 3, 6 |

The theory for the Diabetes page holds about 1,100 statements over about 600 predicates. For the
example question the relevant part is the encoding of sentence 109, "Genetic mutations (autosomal
or mitochondrial) can lead to defects in beta cell function":

```
{ leads_to(genetic_mutations,defects_in_beta_cell_function) }.
type_of(autosomal_mutation,genetic_mutations).
type_of(mitochondrial_mutation,genetic_mutations).
```

The first line is a choice rule, because the sentence says "can". The other two are plain facts.

## Step 1: entry point

`answer(question, program, workdir, label)` receives the question and the full text of the
theory. `program` is the file content as one string. `workdir` is where kiro-cli runs
(`data/work`), and `label` tags the call in the credit ledger `data/work/credits.json`.

## Step 2: build the query prompt (no LLM)

Two pieces are computed from the program and pasted into the prompt template together with the
question.

**Predicate listing** (`predicate_listing`). Every statement is parsed with clingo's AST module
and each predicate is recorded as `name/arity` with the first statement that uses it. When
`asp/<title>.roles.json` exists (written by `python -m aspmed.roles`, which has an LLM read up to
three statements per predicate with their source sentences), each line also carries a signature
naming the argument roles and a one-clause gloss:

```
type_of(Instance,Category): Instance is a kind of Category. e.g. type_of(autosomal_mutation,genetic_mutations).
used_to_differentiate(Method,Disease1,Disease2): Method helps tell Disease1 from Disease2. e.g. ...
```

Without the roles file the line is just `name/arity: example`. For the Diabetes theory the
listing is about 600 lines and 46,000 characters. The roles matter because the model otherwise
infers what each argument position means from one example.

**The whole program** (`PROMPT_FULL`, the default). The full text of `asp/<title>.lp` follows the
listing, including the `% s<sid>: <sentence>` comment above each sentence's statements. The model
therefore sees every fact and rule, the argument order as actually used, the exact constant
spellings, and the sentence each statement came from. For the Diabetes theory this adds about
108,000 characters, and the filled prompt is about 194,000 characters (roughly 50,000 tokens).

**No term extraction.** The question is never parsed into entities or relations by code. The
mapping from the question's words to the theory's predicates and constants is done entirely by
the LLM in step 3, by reading the program.

**Alternative for large theories** (`full_program=False`, `--constant-list` in the evaluator).
Instead of the program text, the prompt carries every constant used in the program, most used
first (about 22,000 characters for Diabetes). An older variant, `relevant_names`, keeps only the
80 constants sharing a five-letter word prefix with the question; it is still in the code but not
used. Both send less than the whole program and answered measurably fewer questions correctly,
so they are only for theories too large to send in full, where a retrieval step over statements
would be the next design.

**The template.** The prompt tells the model to write one to four rules whose head is `ans(...)`,
explains choice rules and defaults, gives the direct-support rule for yes/no questions (see step
4), and says to use only the program's predicates and constants, spelt exactly as they appear.
Nothing in it is read from disk beyond the program and roles files; it exists only in memory for
the duration of the call.

## Step 3: translate the question into a query (LLM)

`complete(prompt, workdir, label)` sends the prompt to the LLM. With `ASPMED_LLM=kiro` (the
default) it runs

```
kiro-cli chat --output-format stream-json --no-interactive --trust-tools=
```

as a subprocess with the prompt on stdin (a command-line argument is capped at 128 KiB on Linux)
and no tools trusted, so the model can only reply with text. The final text and
the metered credits are read from the JSON event stream, and the credits are added to the ledger.
With `ASPMED_LLM=bedrock` the same prompt goes to the Bedrock Converse API as one user message at
temperature 0 with a 600-token limit.

The reply is filtered to lines that start with `ans`, which drops any stray prose. For the
example the reply was:

```
ans(X) :- type_of(X,genetic_mutations).
ans(X) :- narrowed_down_by(genes_responsible_for_diabetes,investigating_beta_cell_insulin_production_mutations), type_of(X,genetic_mutations).
```

This text is the **query**. It is not an answer and it is not added to the theory. It is a small
program that, run together with the theory, derives `ans` atoms. The first rule says: X is an
answer if the theory states X is a type of genetic mutation. The second rule is a redundant
guess that joins an unrelated fact with the same condition; it can only repeat the first rule's
answers.

The model's choices here, the predicate, the argument order and the constant names, are the main
source of wrong answers. If it picks a predicate the theory uses differently, clingo finds
nothing even though the fact is there. A misspelt constant such as `genetic_mutation` for
`genetic_mutations` is caught in step 4 and the query is retried once. A query whose names all
exist but which matches no fact returns nothing: there is no fuzzy match or synonym lookup.

## Step 4: validate the query (no LLM)

`check_query` rejects the query, and the answerer returns an error with no terms, unless:

- it is non-empty and parses as plain rules (no `#show`, `#include` or other directives);
- every rule's head contains `ans`, so the query cannot define new facts;
- every predicate other than `ans` already exists in the theory, with that arity;
- each `ans(yes)`, `ans(no)` or `ans(possible)` rule has a non-empty body of positive, ground
  atoms: no variables and no `not`. This is the **direct-support rule**. A yes/no answer must rest
  on specific facts the theory states, so a variable that matches an unrelated fact, or the mere
  absence of a fact, cannot produce `yes` or `no`.

The check also rejects a constant that is not in the theory, so a misspelt or invented name
fails here instead of silently matching nothing.

A value in an `ans` head has to come from that rule's conditions (`head_value_error`). A rule
such as `ans(61,69,tenth_mmol_per_l) :- source(definition,who).` uses only names the theory
has, but the numbers are the model's own reading of the program text, and the prover merely
confirms an unrelated fact. A name or number in the head must also occur in the conditions, as
a constant or as a predicate name. Yes/no heads are exempt.

The example query has no yes/no head and uses `type_of/2` and `narrowed_down_by/2`, both present,
so it passes.

**Labelled values.** The answers of all rules come back as one unordered set, so a value has
to say what it belongs to. The prompt asks for that: return the subject next to its value, as
in `ans(G,N,U) :- rate(hypertension,G,N,U).` One case is also handled in code. When two or more
rules have the same head and conditions that differ only in constants, they ask the same thing
about different subjects, and `label_values` puts the differing constants at the front of each
head:

```
ans(N,U) :- rate(hypertension,peru_men,N,U).      ->  ans(peru_men,N,U) :- rate(hypertension,peru_men,N,U).
ans(N,U) :- rate(hypertension,peru_women,N,U).    ->  ans(peru_women,N,U) :- rate(hypertension,peru_women,N,U).
```

Each rule derives the same answers as before, now labelled, and the result records the
labelled query. Yes/no rules, rules whose heads already differ, and rules that use different
predicates (two tries at the same fact) are left as written. A single rule that leaves out a
variable which tells its answers apart is not detected; only the prompt covers that.

**One retry.** A query that is rejected here, or that clingo refuses to ground in step 5 (for
example a head variable that no positive condition binds, which clingo calls unsafe), is sent
back to the LLM once: the same prompt, followed by the rejected reply, the checker's reason and
a short list of the rules that replies most often break. The second reply goes through the same
checks and is final. The result records `retried`, `first_query` and `first_error`. A valid
query that simply matches nothing is not retried.

## Step 5: solve with clingo (no LLM)

`run_query` concatenates the theory text and the query text and hands them to clingo through its
Python API. Three solving modes are used.

**Cautious mode first.** clingo enumerates the answer sets and returns the atoms true in every
one of them. These are the certain consequences. For the example, `type_of(autosomal_mutation,
genetic_mutations)` and `type_of(mitochondrial_mutation,genetic_mutations)` are plain facts, true
in every answer set, so the first rule derives `ans(autosomal_mutation)` and
`ans(mitochondrial_mutation)`. A choice rule such as `{ leads_to(...) }` is true in some answer
sets and false in others, so it never contributes to a cautious answer.

**Brave mode for possibilities.** If the query contains an `ans(possible)` rule and no `yes` was
derived, clingo is run again in brave mode, which returns the atoms true in at least one answer
set. If `ans(possible)` holds there, `possible` is added to the result. This is how a question
"can X cause Y?" is answered yes when the theory holds `{ causes(x,y) }`.

**Brave fallback for empty results.** If cautious mode returned nothing at all, clingo is run in
brave mode and any `ans` terms found are returned with the prefix `possible: `. This is what lets
a list question such as "what may management include?" return the items of a choice rule. The
fallback runs only when the cautious result is empty: a single certain term from any rule
suppresses it, even if the other rules would have found possible answers.

The result is the set of argument tuples of the `ans` atoms, as strings. For the example:

```
terms = ['autosomal_mutation', 'mitochondrial_mutation']
```

The `QueryResult` carries the query text, the terms and an error field.

## Step 6: verbalize (LLM)

`verbalize(question, result, workdir, label)` turns the terms into one or two sentences for a
reader. If there are no terms it returns "The knowledge base has no answer to this question."
with no LLM call. Otherwise `VERBALIZE_PROMPT` is filled with the question, the query (so the
model can tell what each term stands for) and the terms, and sent through `complete`. The
order of the values in a term carries meaning: `ans(G1,G2) :- more_frequent(hypertension,G1,G2).`
returns `women,men`, and the prompt tells the model to work out from the query what each
value is, here that the first is the group with more. The argument-role descriptions of step 2
are not given to the verbalizer.

The terms are listed one per line, each between backticks, with their number stated. A term
with several values, such as `women,men`, is then one line and reads as one term, and a term
that is a single word or number, such as `many` or `19`, reads as a value and not as a
placeholder or a count of terms.

The prompt restricts the model to the returned terms: turn each snake_case name into ordinary
words, add no medical content that is not in the terms, read `yes`/`no`/`possible` as the answer
words, and say "may" for a term prefixed `possible: `. Values inside one returned term hold
together and are joined with "and"; separate terms are separate answers. For the example the output is a sentence
such as "Autosomal or mitochondrial mutations can lead to defects in beta cell function."

**Yes/no answers.** The returned `yes`, `no` or `possible` is the answer to the question, not
the truth of the query's condition. For "Is the value of screening agreed upon?" the query
`ans(no) :- debated(screening_value).` returns `no` because the theory states that the value is
debated, and the sentence should read "No, the value of screening is debated." The prompt says
this, tells the model to open with "Yes", "No" or "Yes, possibly", and forbids commentary on the
query. A check in code then enforces it: when the result is a yes or a no and the sentence does
not open with that word, the sentence is replaced by the plain word ("No."). The sentence shown
to a reader can therefore lose detail, but it cannot contradict the prover.

**Decimals.** clingo has integers only, so the theory stores a decimal as a scaled integer
with the scale in its unit: 7.8 mmol/L is `78,tenth_mmol_per_l`, 0.25% is
`25,hundredth_percent`, and a decimal with no unit is followed by `tenths`, `hundredths` or
`thousandths`. The query prompt tells the model to write a decimal from the question in that
form and to return the unit with a number. Before the terms reach the verbalizer or the terms
judge, `unscale` (in `asp.py`) writes them back as decimals: `88,tenth_percent` becomes
`8.8,percent`. It converts a single integer next to a scaled unit, and every integer after
`between`. Two cases are not converted in code, and the verbalizer prompt tells the model to
divide them: several integers before a scaled unit with no `between` (`2,30,tenth_percent`,
which may be a range or a year and a value), and a bare integer returned without its unit.

The verbalizer is the only place a natural-language answer is produced. It cannot add facts the
theory lacks, but for other questions it can still misread the terms or soften a certain
answer into "may", so its output is not identical in content to the terms. One misreading is
built in: when two rules with different predicates have the same head, such as `ans(C)`, their
terms come back as one set and nothing says which rule produced which term, so the sentence
can attach a term to the wrong predicate.

## Step 7: judging (evaluation only)

`python -m aspmed.evaluate` runs steps 1 to 6 on a sample of the question-answer pairs in
`data/qa/<title>.jsonl` and then grades each row twice:

- the **terms judge** sees the question, the gold answer and the raw terms, and writes
  `label_terms`;
- the **sentence judge** sees the question, the gold answer and the verbalized sentence, and
  writes `label`.

Both are LLM calls, except for the terms label of a yes/no question.

**Yes/no questions are graded on the yes or no alone.** A gold answer counts as yes/no when it
begins with "Yes" or "No" followed by punctuation or nothing ("Yes, it is…", "No."), so "No
evidence of benefit" does not. For these questions the terms label is computed in code: the
returned `yes` or `no` must equal the gold answer's, `possible` counts as yes, and both words
together or neither is incorrect. The sentence judge is told to compare only the yes or no, and
not to require the supporting clause that gold answers usually add. `--yesno` evaluates every
yes/no pair of the page.

Each label is `CORRECT`, `INCORRECT`, `NO_ANSWER` (empty terms, no judge call) or `JUDGE_FAILED`.
Rows are written to `data/eval/<title>-<n><tag>.jsonl` with the query, terms, sentence and both
labels, so any answer can be traced back through the steps above. The LLM judges have not been
audited against hand labels.

Two options update an existing result file without answering every question again, so the
unchanged rows are not affected by run-to-run variation. `--rejudge FILE` labels the yes/no rows
again. `--refresh FILE` retries the queries that were rejected, writes the sentence again for
those rows and for yes/no rows, and labels those rows again.

## Costs

Answering one question costs two LLM calls: the query call (step 3) at about 0.3 credits with the
whole Diabetes program in the prompt, or about 0.13 with the constant list, and the verbalize call
(step 6) at about 0.05. clingo solving takes well under a second for a program of this size.
Evaluation adds two judge calls per ten questions, about 0.06 each. At Kiro's $0.04 per credit,
one answered question is about 0.35 credits ($0.014).

## Where answers go wrong

The steps above make the failure modes mechanical, and each can be found from an evaluation row.

| Symptom in the row | Step | What happened |
|---|---|---|
| `error` is set, terms empty | 4 | The query used an unknown predicate or constant, a variable in a yes/no body, or did not parse, and the retry was rejected too (`first_error` holds the first reason). |
| Terms empty, gold answer in the theory | 3 | The model chose a predicate, argument order or constant the theory does not use for that claim. |
| Terms wrong, from an unrelated sentence | 3, 5 | A rule built on a similarly named predicate matched a fact about something else. If that fact is certain it also blocks the brave fallback, hiding possible answers from the correct rule. |
| Terms are the right pieces but not the answer | 3 | The query bound the variable to the wrong argument position, for example the subject instead of the reason. |
| Terms right, sentence wrong | 6 | The verbalizer misread a term or hedged a certain answer. |
| Terms and sentence right, labelled incorrect | 7 | Judge error, or the gold answer carries a qualification the theory does not state. |

The common thread is step 3. The model has only predicate names and one example each to work
from, so predicates whose names resemble the question's words are treated as synonyms. Giving the
listing argument-role names or the source sentence, and running brave mode alongside cautious
mode whenever a rule could match a choice atom, are the direct remedies.
