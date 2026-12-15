# A provably-correct medical knowledge demo based on Answer Set Programming and micro-theories

Imagine a chatbot that answers medical questions with a machine-checkable proof trace. This
project shows how to build one using Answer Set Programming (ASP), a declarative logic language
for facts, rules, defaults, exceptions and constraints.
[`clingo`](https://potassco.org/clingo/) is the ASP grounder and solver: it computes which conclusions
follow from those statements. The proof trace shows what clingo derives from the formal theory;
source links and quality measurements separately show how faithfully that theory represents the
Wikipedia text.

## Safety and intended use

This project is a research demonstration, not a source of medical advice. Its answers must not be
used to diagnose or treat a condition or as the sole basis for a clinical decision. Users should
consult a qualified healthcare professional, and contact local emergency services for emergencies.
The source material, generated theory, query translation and natural-language answer can each be
incomplete or wrong. The UI keeps this warning visible and every answer API response includes it.
No Amazon Bedrock Guardrail is attached. Medical safeguards instead come from authentication,
request and spending limits, strict query validation, clingo inference, visible source support and a
fixed warning that the output is not medical advice. Claude may still apply its own provider-level
model behavior. No clinical, demographic-bias or fairness validation has been completed; any
deployment requires qualified clinical, privacy and legal review.

## Introduction

Two ideas make this practical. First, ASP handles nonmonotonic features such as defaults,
exceptions, explicit negation and possibilities while retaining fast inference. Second, each topic is represented by a
small, independent **micro-theory** instead of placing the whole corpus in one enormous theory.
**Simple Chat** is the direct cross-topic entry point: it embeds the question, ranks the
micro-theories, and tries them in order until one can answer. **Agentic Chat** wraps the same
router in a model-directed ReAct loop. Its only tool performs the routed micro-theory search,
the agent decomposes the original question into sub-questions and follow-up sub-questions, and its
final answer synthesizes every tool result. Here is an example of the Agentic Chat:

<br>

<p align="center">
  <img src="docs/agentic-chat-example.png" alt="Agentic Chat answering a question using two medical micro-theories" width="80%">
</p>

<br>

## How expensive is this?

What would it cost to build a chatbot that covers all medical Wikipedia pages? There currently
are 62,999 English Wikipedia articles whose talk pages transclude
`Template:WikiProject Medicine`. The ten theories in this repository average 17.18
`kiro-cli` credits ($0.69) to build, with a per-page standard deviation of $0.39. A simple
extrapolation puts all 62,999 pages at about 1.08 million credits ($43,304), before evaluation,
deployment and storage; this is an order-of-magnitude estimate because the current ten pages are
not a representative sample. Answering a question is about 0.35 credits ($0.014) when the first
micro-theory answers. Simple Chat routing adds a negligible Titan embedding call, while each
additional micro-theory tried adds another query-generation call. Each Agentic Chat search and reasoning turn
adds Bedrock calls, so its cost depends on when the agent decides it has enough evidence; the
request deadline stops work before the CloudFront response window closes. The deployed UI reports
the actual wall time and estimated Bedrock cost of each answer.

## Answer Set Programming and clingo

[Answer Set Programming (ASP)](https://en.wikipedia.org/wiki/Answer_set_programming) is a
declarative logic-programming formalism. A theory states facts, rules and constraints, rather than
an algorithm for finding conclusions. Its stable-model semantics support several forms needed by
medical prose:

- **Facts and rules:** `treats(insulin,type_1_diabetes).` and rules that derive one claim from
  others.
- **Explicit negation:** `-treats(x,y).` distinguishes a stated negative from an absent claim.
- **Default negation:** `not p(x)` allows rules to hold unless contrary evidence is present.
- **Defaults and exceptions:** `p(x) :- not -p(x).` says that `p(x)` normally holds but can be
  defeated by an explicit exception.
- **Possibility:** `{ p(x) }.` creates answer sets in which a claim may hold rather than asserting
  it as certain.
- **Constraints:** rules with no head reject combinations that violate the theory.

`clingo` combines a grounder with an optimized answer-set solver. The grounder instantiates finite
rules over the theory's constants; the solver then uses SAT-style search and propagation to
compute stable models. For the page-sized micro-theories here, inference is normally well under a
second. The language-model calls used to write the theory, query and prose answer dominate latency
and cost.

### Why ASP?

ASP is a better fit here than several common alternatives, rather than universally better:

| Formalism | Strength | Limitation for this project |
|---|---|---|
| Propositional logic | Simple, decidable Boolean inference | No variables or relational structure; repeated medical patterns require many separate propositions; monotonic |
| First-order predicate logic | Rich quantification and relations | Unrestricted inference is semi-decidable and can be expensive; defaults and defeasible exceptions need additional machinery |
| Description logics / OWL | Decidable classification, subsumption, reusable taxonomies and interoperability | Open-world, monotonic semantics make defaults, exceptions, negation-as-failure and alternative possible worlds awkward |
| Answer Set Programming | Relations, explicit and default negation, choices, constraints and nonmonotonic updates with optimized finite solving | Grounding can grow quickly; probabilities and continuous quantities need separate representations |

Description logics remain a strong choice for interoperable medical taxonomies, and first-order
logic is appropriate when unrestricted quantification is essential. ASP is used here because the
source contains statements such as "usually", "may", and "unless", and because the chatbot needs
a fast, inspectable decision for a finite theory.

The repository contains ten WikiProject Medicine micro-theories selected from the WHO 2023 global
mortality ranking.

## What it does

| Step | Module | Reads | Writes |
|---|---|---|---|
| 0. Discover/add | `aspmed.medicine` (`aspmed-page`) | WikiProject Medicine and a page title | resumable stage artifacts and build-cost metadata |
| 1. Fetch and split | `aspmed.wikipedia` | a Wikipedia title | `data/sentences/<title>.txt` |
| 2. Decontextualize | `aspmed.decontext` | the sentences | `data/sentences/<title>.decontext.jsonl` |
| 3. Question-answer pairs | `aspmed.qa_extract` | the rewritten sentences | `data/qa/<title>.jsonl` |
| 4. Formalize | `aspmed.formalize` | the rewritten sentences | `asp/<title>.lp`, the theory |
| 5. Describe predicates | `aspmed.roles` | the theory and its sentences | `asp/<title>.roles.json` |
| 6. Route across theories | `aspmed.embeddings` | source documents and a question | similarity-ranked micro-theories |
| 7. Answer a question | `aspmed.query` | a question and one theory | query, answer atoms, support and prose |
| 8. Measure | `aspmed.faithfulness`, `aspmed.evaluate`, `aspmed.quality` | theory, sentences and pairs | evaluation rows and `asp/<title>.quality.json` |

The theory keeps each sentence as a comment above the statements written for it:

```
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if ...
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
```

## Setup

```
uv sync --extra web --extra split
```

The `web` extra is only needed for the web page.

The `split` extra installs Segment any Text (SaT) with PyTorch (about 1 GB) and is only needed to
fetch and split a page. The first run downloads the model from Hugging Face. Splitting a page of
about 330 sentences takes about a minute on 8 CPU cores.

LLM calls use headless `kiro-cli` by default. Set `ASPMED_LLM=bedrock` to use Amazon Bedrock
(`ASPMED_BEDROCK_MODEL` selects the model or inference profile).

## Running the pipeline

The Hypertension page from start to finish:

```
uv run python -m aspmed.wikipedia --title Hypertension
uv run python -m aspmed.decontext --title hypertension
uv run python -m aspmed.qa_extract --title hypertension
uv run python -m aspmed.formalize --title hypertension
uv run python -m aspmed.roles --title hypertension
uv run python -m aspmed.faithfulness --title hypertension
uv run python -m aspmed.evaluate --title hypertension --n 50
uv run python -m aspmed.evaluate --title hypertension --yesno
```

The page's main condition gets one constant: the title in snake_case (`hypertension`), or the
name given with `--main-constant`. The Diabetes theory is built with
`--title diabetes --main-constant diabetes_mellitus`.

### Add a WikiProject Medicine page

`aspmed-page` is the resumable front end to the five build stages. It accepts only articles whose
talk page transcludes `Template:WikiProject Medicine`, unless
`--skip-project-check` is explicit.

```
uv run aspmed-page discover --contains stroke
uv run aspmed-page add "Stroke"
```

`discover` follows MediaWiki pagination and can write the complete article list with
`--output data/medicine_articles.txt`. `add` reuses every completed stage, starts at the first
missing artifact and writes `asp/<id>.build.json` with stage costs. The fetch stage pins the
Wikipedia revision in `data/sentences/<id>.source.json`. Source promotion is deliberately
three-step: `--update-source` fetches into `.candidate.txt`, `.candidate.source.json` and
`.source.diff` without changing the pin; a later `--accept-source-changes` invocation verifies that
the pinned source, candidate, metadata hash and reviewed diff are unchanged before promotion; then
`--fresh-from decontext` rebuilds every derived artifact. Update and acceptance flags cannot appear
in the same invocation, and neither source-review action runs downstream stages.
`--fresh-from qa` reruns QA and every later stage; `--stop-after formalize` stops before
predicate descriptions; `--dry-run` prints the commands.

The mortality catalog in `data/medicine_pages.json` maps the [WHO 2023 leading global causes of
death](https://www.who.int/news-room/fact-sheets/detail/the-top-10-causes-of-death) to English
Wikipedia disease articles in WikiProject Medicine:

| Rank | WHO cause | Wikipedia article | ASP statements | Answer evaluation | Build cost |
|---:|---|---|---:|---:|---:|
| 1 | Ischaemic heart disease | Coronary artery disease | 723 | 18/20 (90%) | 13.17 credits ($0.53) |
| 2 | Stroke | Stroke | 1,534 | 16/20 (80%) | 26.29 credits ($1.05) |
| 3 | Chronic obstructive pulmonary disease | Chronic obstructive pulmonary disease | 2,086 | 17/20 (85%) | 34.16 credits ($1.37) |
| 4 | Lower respiratory infections | Lower respiratory tract infection | 193 | 19/20 (95%) | 3.85 credits ($0.15) |
| 5 | Alzheimer disease and other dementias | Dementia | 1,931 | 19/20 (95%) | 31.93 credits ($1.28) |
| 6 | Diabetes mellitus | Diabetes | 1,173 | 46/50 (92%) | 10.81 credits ($0.43) |
| 7 | Trachea, bronchus and lung cancers | Lung cancer | 1,205 | 18/20 (90%) | 19.31 credits ($0.77) |
| 8 | Hypertensive heart disease | Hypertension | 977 | 42/50 (84%) | 9.19 credits ($0.37) |
| 9 | Kidney diseases | Chronic kidney disease | 553 | 18/20 (90%) | 10.52 credits ($0.42) |
| 10 | Diarrhoeal diseases | Diarrhea | 739 | 17/20 (85%) | 12.63 credits ($0.51) |

Cost precision: Diabetes and Hypertension are estimates from a shared ledger run. Every other
build cost is recorded per stage. Answer samples come from questions generated from the same
source sentences, not a held-out set.

Hypertension is the requested representative for hypertensive heart disease; the concepts are
related but not identical. Build every catalog page, or selected ids, with:

```
uv run aspmed-page top
uv run aspmed-page top --only stroke lung_cancer
```

The web API discovers every current `asp/<id>.lp`, so a completed page becomes a tab locally
without a code change. The deployed image bakes in the theory, source sentences, generated
questions and build-cost metadata; redeploy after adding a page.

## Steps 1 to 3: sentences and question-answer pairs

1. `aspmed.wikipedia` downloads a page and splits it into sentences. The splitter is SaT (the
   `wtpsplit` package, model `sat-12l-sm`), which needs no abbreviation list. `--splitter punkt`
   uses NLTK's Punkt splitter instead, with no extra dependencies.
2. `aspmed.decontext` rewrites each sentence to stand alone, with the page topic and the previous
   three sentences used to resolve references. A lexical check rejects rewrites that add or drop
   facts; a rejected rewrite keeps the original sentence.
3. `aspmed.qa_extract` has an LLM write question-answer pairs from each rewritten sentence. A
   grounding check (`aspmed.qa_check`) keeps only pairs whose question and answer use nothing
   outside that sentence. The extractor is told the page topic, so questions may name it. The
   pairs are the test cases for step 7. Their answers are written by an LLM and are used only
   for grading.

## Step 4: formalization

An LLM translates the rewritten sentences into ASP facts and rules in batches (`--batch-size`,
default 64) and chooses its own predicate names. There is no fixed schema. One program results.

### Checks on every statement

Each statement must parse and ground under clingo and pass the naming checks below. A statement
that fails is sent back with the reason, up to three times. What still fails is listed in
`asp/<title>.rejects.txt`, and `--retry-rejects` sends those back again without translating the
batches again.

- No quoted text: a string cannot be matched or unified, so everything is a snake_case constant,
  an integer or a variable.
- A constant names one thing in at most four words. A longer one is a frozen phrase and is
  rejected, with a hint on how to split it into arguments.
- A quantity is never part of a name. The number is an integer argument, and its unit and
  comparison are separate constants, as in
  `associated_with(sodium_intake(above,3,g,daily),high_risk,death)`. A name such as
  `sodium_intake_3_g_day` is rejected.
- A range keeps both bounds in one term (`plasma_glucose(between,78,111,tenth_mmol_per_l)`), and a
  value written as a pair keeps both numbers (`blood_pressure(below,140,90,mmhg)`).
- clingo has integers only, so a decimal is a scaled integer with the scale in its unit: 7.8
  mmol/L is `78,tenth_mmol_per_l` and a relative risk of 2.8 is `28,tenths`. A quoted or bare
  decimal is rejected.
- A definition, threshold or quantified condition is a fact, as in
  `defined_as(impaired_fasting_glucose,fasting_glucose(between,61,69,tenth_mmol_per_l))`. A
  question can ask for a number in a fact but not for one in a rule's condition, so a rule with a
  number in a condition is rejected.

### Negation and hedges

A statement that denies something uses classical negation (`-treats(a,b).`). Hedges use two
wrappers that compile to plain ASP: `possibly(A)` becomes the choice rule `{ A }.` (possible, not
certain) and `usually(A)` becomes the default `A :- not -A.` (holds unless explicitly denied).

### Quantity words

Two predicates carry the words some, many, most, few, several, half and majority:
`proportion(Group,Property,most)` gives a share of a group, and `has_many(Owner,Thing,many)` says
that one thing has many of another, as in `has_many(warfarin,drug_interaction,many)`.

A second LLM call reads each statement that carries such a word against its sentence: the word
has to count the same thing in both. "Providers face many obstacles" written as
`proportion(providers,faces_obstacle,many)` counts providers. This check reports and changes no
statement. Its verdicts are right about half the time, so they are listed in
`asp/<title>.quantity_report.json` for a person to read, each with the sentence, the statement,
and what each of the two counts.

### One name per thing

Batches are translated independently, so the same relation or entity can get two names.

- A reconcile pass proposes renames for duplicate predicates across batches.
- Constants that name the same thing are merged: within a batch for constants used once there,
  then across batches.
- Each proposed rename or merge is checked by a second LLM call against the statements and
  sentences that use the two names, and each merge by rules in code as well. A proposal the
  check does not confirm is not made.

`asp/<title>.predicate_map.json` lists the renames, and `asp/<title>.constant_map.json` the
merges and the refused proposals. `--no-unify-constants` turns the merging off. `--reuse-vocab`
shows each batch the predicates used so far and asks it to reuse them.

### Shared statements

A statement that several sentences make is stored once, under the first of them.
`asp/<title>.shared.json` lists it for the others, so the faithfulness check judges each sentence
on everything written for it.

### Saved work and rebuilding

Every LLM decision is saved, so building again costs nothing and writes the same program.

| File | Holds | Reused while |
|---|---|---|
| `asp/<title>/batch_*.jsonl` | the statements of one batch | the prompt and the batch's sentences stay the same |
| `asp/<title>/batch_*.rejects.txt` | what the batch left rejected | as above |
| `asp/<title>/batch_*.constants.json` | merges within the batch | the merge prompt stays the same |
| `asp/<title>/batch_*.quantity.json` | the quantity check's findings | the check's prompt and the batch's statements stay the same |
| `asp/<title>.unify.json` | renames, merges, refused proposals, and every name seen | always: a name seen before keeps its decision |

- A plain run reuses all of it and makes no LLM call.
- When some sentences change, only their batches are translated, and the LLM is asked only about
  names that are new.
- `--fresh` translates every batch again. It keeps `asp/<title>.unify.json`, so earlier rename
  and merge decisions still apply to names that come back.
- To build from nothing, delete `asp/<title>.unify.json` and run with `--fresh`. Two builds from
  nothing differ: about a third of the statements come out with the same text.
- `--check-saved` runs the quantity check on saved batches that have no findings yet.

## Steps 5 and 6: answering a question

`aspmed.roles` describes each predicate with named argument roles and a one-line gloss, from up
to three of its statements and their sentences. The query writer reads these descriptions.

`aspmed.query` answers a question in three parts:

1. An LLM that sees the whole theory and the predicate descriptions writes a query: rules with
   the head `ans(...)`. A query may use only the theory's predicates and constants. A rejected
   query is sent back once with the reason.
2. clingo solves the theory with the query. Certain answers are the cautious consequences.
   `ans(possible)` questions, and list questions with no certain answer, also use brave
   consequences and mark those answers as possible.
3. An LLM turns the returned terms into a sentence.

A yes/no answer needs direct support: `ans(yes)` and `ans(no)` rules may only use ground,
positive conditions, and `no` rests on an explicitly negated fact. An unstated fact gives no
answer. A query returns the subject with every value, so that two values of the same kind (a
rate for men and one for women) are not mixed up.

`docs/QUESTION-ANSWERING.md` follows one question through query generation, clingo and
verbalization. The web page exposes the same trace.

## Web page

The page has an information icon beside its title. It opens an overview of ASP, explicit
provenance, choice rules for possible claims, defaults for usual claims and clingo's deterministic
inference.

The leftmost **Simple Chat** tab searches across every micro-theory. Above its conversation it shows the
number of theories, construction cost per theory with population standard deviation, and total
construction cost. At service startup, Titan Text Embeddings V2 embeds each source document. Long
pages are split at sentence boundaries and averaged into one normalized vector. A question is
embedded once, the micro-theories are sorted by cosine similarity, and the query is tried against
them in that order until clingo returns an answer. Internal workings names the selected
micro-theory and lists the ones tried.

The adjacent **Agentic Chat** tab runs a model-directed ReAct loop with no fixed turn count. The
agent decomposes the original question into focused sub-questions and can derive follow-up or
sub-sub-questions from earlier results. Its one tool invokes the same vector-based router as Simple
Chat for each validated sub-question. The agent chooses when to search again and when to stop. Its
final answer synthesizes every tool result and may not add medical facts from outside those results.
An operational deadline ends work before the CloudFront response window closes. The UI shows each
tool call as soon as it starts, then fills in its indented Markdown-formatted answer when the call
finishes instead of waiting for the final synthesis. Internal workings retains the complete
tool-call order and results, not private model reasoning.

The remaining tabs come from each theory: every `asp/<id>.lp` whose name has no second dot, so the
kept builds such as `asp/diabetes.v25.lp` are not listed. Each theory tab has an × control;
the + control at the far right reopens a theory that is not currently shown. A new theory
file becomes available without a UI code change. The active tab uses an elevated attached-folder
surface with concave corner cutouts; the routed chat tabs keep their accent outline without a blue
fill. In a theory tab, a switch at the right moves
among three views, and each tab keeps its own conversation and filter.

- **Theory:** an information card gives sentence, statement and predicate counts; generated
  questions; answer and yes/no evaluation results; claim coverage; statement support; rejected
  statements; quantity findings; and recorded `kiro-cli` and Bedrock build costs. Each metric has
  an ⓘ explanation; quantity findings are report-only flags for human review and do not modify the
  theory. Below the card are
  every sentence and the statements written for it, as in the `.lp` file.
  A filter matches a word, a predicate or a sentence number (`s23`).
- **Chatbot:** each turn has three speech bubbles: the question, the internal workings, then the
  answer in words. Every bubble has a copy-to-clipboard icon. Copying the answer writes Markdown
  with `## Question` and `## Answer` headings. The internal-workings bubble is
  closed by default; its copy icon writes Markdown containing:
  - *Question in clingo:* the query the language model wrote, as it was run.
  - *Answer in clingo:* the `ans(...)` atoms clingo derived. An atom that holds in some answer
    sets only is marked as possible.
  - *Theory statements behind the answer:* the atoms that made the query's conditions true,
    each with the statement that asserts it and its sentence. The sentence number opens that
    sentence in the Theory view. An atom that a rule derived shows the rule instead.
  - *Time and cost:* wall-clock time, `kiro-cli` credits and their dollar value, Bedrock tokens and
    estimated dollars, and the combined model-cost total. Simple Chat includes its question
    embedding and every micro-theory tried. Agentic Chat keeps each Tool call speech bubble above
    Internal workings; the Internal workings panel shows cost and clingo input/output separately
    for every tool call without repeating its question and answer. Each tool-call bubble's copy icon
    copies those details as Markdown.
- **Source document:** a table with the original Wikipedia sentence beside the decontextualized
  sentence used to build the theory. **View in theory** switches to the sentence and its ASP
  encoding.

Every generated question in `data/qa/<id>.jsonl` appears in the **I'm feeling lucky** dropdown
to the right of the Ask button. Choosing one copies it into the question box and submits it.

To run it on your own computer, without signing in:

```
ASPMED_ENV=local ASPMED_AUTH_DISABLED=1 ASPMED_EMBEDDINGS_DISABLED=1 \
  uv run --extra web uvicorn aspmed.web.app:app --host 127.0.0.1 --port 8000
```

This local command disables cross-theory routing. To use Simple Chat or Agentic Chat locally, omit
`ASPMED_EMBEDDINGS_DISABLED`, provide AWS credentials, and allow
`bedrock:InvokeModel` for Titan Text Embeddings V2 and the configured Claude model.

The LLM calls use `kiro-cli` unless `ASPMED_LLM=bedrock` is set, so a question then costs credits.
`ASPMED_ASP_DIR`, `ASPMED_QA_DIR` and `ASPMED_SENTENCES_DIR` point at other folders for the
theories, questions and source documents.

### Deploy (AWS CDK)

`cdk/` creates a Cognito user pool (users are added by an administrator), one ARM64 Fargate
service behind an internal Application Load Balancer, and a CloudFront distribution that reaches
the ALB through a private VPC origin. The image contains the current micro-theories, predicate
roles, source sentences, generated questions, build metadata and quality summaries, so deploy
again after rebuilding or adding a page. The service answers with Amazon Bedrock and builds the
Titan source-document embedding index at startup; the account needs access to both the selected
Claude model and Titan Text Embeddings V2.

The app uses the isolated CDK qualifier `aspmed`; do not bootstrap it into the account's shared
default toolkit. First prepare the scoped CloudFormation execution policies and dedicated
CodeBuild role:

```
uv run --extra web python scripts/configure_aspmed_deploy_roles.py --profile "$PROFILE"
```

Run the `bootstrap_command` printed by the script. It uses the separate `AspmedCDKToolkit` stack,
the `aspmed` qualifier and every generated execution-policy chunk. To deploy from a machine with
Docker or Finch, install the locked Node dependencies and provide the managed-login settings:

```
cd cdk
npm ci
ASPMED_CALLBACK_URL="$CALLBACK_URL" \
ASPMED_COGNITO_DOMAIN_PREFIX="$COGNITO_DOMAIN_PREFIX" \
  npx cdk deploy AspmedStack --require-approval never
```

`ASPMED_CALLBACK_URL` must be the exact HTTPS site URL. For the first deployment in a new account,
use `http://localhost:8000` temporarily, take the `Url` stack output, then deploy again with that
HTTPS URL before signing in. `ASPMED_COGNITO_DOMAIN_PREFIX` must be globally unique. Select another
Claude model or inference profile by appending
`-c bedrockModelId=<model or inference profile ID>`. If the account uses VPC Block Public Access in
block-ingress mode, append `-c publicAccessExclusion=true` so the stack creates the required
subnet exclusions.

The stack outputs the site URL, user pool ID and client ID. After the final callback URL is deployed,
an administrator can create a user:

```
aws cognito-idp admin-create-user --user-pool-id "$USER_POOL_ID" --username "$EMAIL" \
  --user-attributes Name=email,Value="$EMAIL" Name=email_verified,Value=true
```

The new user sets a password and enrolls a TOTP authenticator through Cognito managed login at
first sign-in. The user pool is retained if the stack is deleted, so deletion cannot silently
remove accounts; remove an orphaned pool separately only after confirming it is no longer needed.

Without a local container engine, deploy through AWS CodeBuild. `cdk/buildspec.deploy.yml` installs
locked Python and Node dependencies, runs the frozen dependency audits and source-metadata check,
then deploys `AspmedStack`. The project needs this repository as its source, that file as its
buildspec, privileged mode, and a service role that can pull this repository, write the dedicated
build logs and assume only the four `cdk-aspmed-*` bootstrap roles. After running the printed
bootstrap command, activate that role with:

```
uv run --extra web python scripts/configure_aspmed_deploy_roles.py \
  --profile "$PROFILE" \
  --activate-project
```

Set `ASPMED_CALLBACK_URL`, `ASPMED_COGNITO_DOMAIN_PREFIX` and any account-specific CDK context in
the CodeBuild project. Context options go in `CDK_EXTRA_ARGS`; for example,
`-c publicAccessExclusion=true`. The stack waits for the ECR image scan and refuses deployment on a
critical finding or a high finding outside the documented exact exceptions before ECS can use the
new task definition.

The load balancer is always internal in private subnets. CloudFront reaches its port 80 listener
through a service-managed VPC-origin ENI with `HTTP_ONLY`; the ALB has no public route. Viewer
traffic remains HTTPS-only at CloudFront. The private origin leg is intentionally unencrypted to
avoid requiring a public DNS name and trusted certificate for an internal research deployment.
The threat model records the remaining risk to bearer tokens and medical questions on that private
AWS network path. The page, `/config.json` and `/healthz` are public; every `/api` route needs a
valid Cognito ID token.

## Security controls

The default application configuration applies these controls:

- Authentication fails closed outside `ASPMED_ENV=local`; Cognito managed login uses authorization
  code with PKCE, so the SPA never receives a password. ID tokens require the exact issuer,
  audience, `token_use=id`, subject, expiry and optional `ASPMED_COGNITO_GROUP`.
- TOTP MFA is required, refresh tokens last eight hours, and Cognito managed login handles password,
  first-password and authenticator enrollment/challenges. Cognito Plus threat protection is
  optional because it is paid.
- Per-user fixed-minute/day quotas, one in-flight request per user and exact request-cost
  reservations are stored in an encrypted, pay-per-request DynamoDB table with TTL cleanup, so
  limits survive task restarts and apply across tasks. A per-user daily Bedrock budget and the
  three-micro-theory Simple Chat cap limit model spend.
- Query and support clingo solves run in disposable workers with wall-time, memory and model-count
  limits. One shared solve slot bounds aggregate solver memory in the single-task deployment.
- Each request gets a temporary scratch directory that is deleted on completion. Every `/api`
  outcome, including authentication failures, validation failures and unmatched routes, records a
  correlation ID, verified subject or `unauthenticated` actor, route template, method, status and
  timing without question text. Ask events add selected theory and per-request cost.
- CloudWatch logs retain seven days. Optional paid metric filters and alarms cover quota blocks,
  server errors, authentication failures and validation-failure bursts;
  `-c enableSecurityAlarms=true` adds alarms; `ASPMED_ALARM_EMAIL=<account-admin-address>`
  supplies the SNS email subscription without putting personal data in deployment arguments.
- CloudFront sends a hash-based CSP without inline-script exceptions, plus HSTS, no-sniff,
  no-referrer and frame-deny headers. Client errors are generic; detailed exceptions remain
  server-side. CloudFront reaches the internal ALB only through its private VPC origin. That
  private leg uses HTTP on port 80; viewer traffic remains HTTPS-only at CloudFront, and the threat
  model records the accepted residual risk of plaintext bearer tokens and questions inside the VPC.
- No Amazon Bedrock Guardrail is attached. User and model text remain delimited as untrusted data;
  query predicates, constants, structure and head values are allow-listed; clingo derives the
  answer; source support is visible; and every response carries the fixed professional-review
  warning. Authentication, request quotas, one-in-flight enforcement and daily Bedrock spending
  limits remain mandatory production controls.
- The task role can invoke only the exact configured Claude profile and foundation-model resource;
  cross-region model access is conditioned on that profile ARN. Titan Text Embeddings V2 remains
  restricted to the deployment region.
- Wikipedia revisions, the Python base image, the privileged binfmt image and `uv` bootstrap
  wheels are pinned. The runtime image applies current Debian security updates. Source changes
  require a reviewed diff, and CodeBuild runs frozen Python/npm dependency audits. ECR scans every
  image before the ECS task definition can update; deployment fails on any critical finding or any
  high finding outside the documented exact exceptions in `cdk/lib/aspmed-stack.ts`.

Additional paid controls are implemented but off by default: `-c enableWaf=true` adds rate and
common rules; `-c enableBotControl=true` separately adds Common Bot Control and requires WAF;
`-c enableOriginProtection=true` adds a generated secret CloudFront-to-ALB header;
`-c enableThreatProtection=true` enables Cognito Plus threat protection;
`-c enableOperationalTelemetry=true` adds VPC Flow Logs, Container Insights, ALB and CloudFront
access logs with 30-day retention, and DynamoDB point-in-time recovery; and
`-c enableSecurityAlarms=true` adds CloudWatch metric alarms, with
`ASPMED_ALARM_EMAIL=<account-admin-address>` supplying the SNS email action. Origin protection is
available as defense in depth, but the internal ALB, private VPC-origin connection and HTTP listener
are always enabled.

Every CDK synthesis and deployment runs the AwsSolutions `cdk-nag` pack. Applicable controls are
implemented directly. Acknowledgements are scoped to the affected construct and explain either an
AWS API that cannot be resource-scoped, non-secret ECS configuration, a deliberate global audience,
or a paid control exposed through `enableOperationalTelemetry`; blanket acknowledgements are not
used.

`scripts/configure_codecommit_approval.py` creates and associates a one-approval CodeCommit rule
for pull requests into `main`. It can also attach an inline deny to each named human developer role
or user. The deny blocks direct Git pushes, console file changes and branch merges into `main`, but
leaves CodeCommit's pull-request merge APIs available after approval. Run it with an administrative
AWS profile and the actual human approver and developer principal names:

```
uv run --extra web python scripts/configure_codecommit_approval.py \
  --approver-arn "$APPROVER_ARN" \
  --protect-role "$DEVELOPER_ROLE" \
  --profile "$PROFILE"
```

Repeat `--protect-role` or `--protect-user` for every human principal that can update the repository.
Do not use the CodeBuild service role as the approver. `CODEOWNERS` remains a review hint because
CodeCommit does not enforce it.

The CDK app uses an isolated `aspmed` bootstrap qualifier. New environments should keep it in a
separate `AspmedCDKToolkit` stack rather than reusing the account's shared toolkit stack.
`cdk/policies/aspmed-cloudformation-execution-policy.json` grants CloudFormation only the AWS
services and exact actions present in the fully hardened stack. The configuration script omits
non-semantic `Sid` labels from the uploaded copies and balances statements across numbered
customer-managed policies when required by IAM's 6,144-character managed-policy quota. Writes are limited by `AspmedStack-*` ARN patterns or the
`Application=aspmed` resource/request tag; wildcard resources remain only for service operations
that do not support resource-level permissions, and each has a tag, region or service-name
condition. IAM role management is limited to `AspmedStack-*`. Prepare or update the managed
policies and dedicated CodeBuild role first:

```
uv run --extra web python scripts/configure_aspmed_deploy_roles.py --profile "$PROFILE"
```

Run the `bootstrap_command` printed by the script using the same administrative profile. The
command repeats `--cloudformation-execution-policies` for every policy chunk, so run it after any
execution-policy update as well as during initial setup. After the bootstrap roles exist and carry
all current policy chunks, activate the dedicated project role:

```
uv run --extra web python scripts/configure_aspmed_deploy_roles.py \
  --profile "$PROFILE" \
  --activate-project
```

The activation output includes the previous service-role and log configuration for rollback. The
dedicated role can pull only this repository, write only the aspmed build logs and assume only the
four `cdk-aspmed-*` publishing/deployment roles.

If bootstrap reports that the default `cdk-hnb659fds` bucket or ECR repository already exists after
a qualifier change, do not delete those asset stores. Run
`uv run --extra web python scripts/recover_shared_cdk_bootstrap.py`; it creates a separate shared
toolkit stack and imports the existing stores with retain policies. Then set
`EXECUTION_POLICY_ARN` to an account-scoped, least-privilege CloudFormation execution policy and
run the recovery script again with `--complete-bootstrap --execution-policy-arn
"$EXECUTION_POLICY_ARN"`; the completion stage rejects AWS-managed administrator policies, removes
the obsolete ACL property from the generated standard template and restores the default roles.

## Step 7: measuring

`aspmed.faithfulness` asks whether the theory says what each sentence says. An LLM judge reads
a sentence with its statements and reports:

- Coverage: the sentence's claims, and whether the statements capture each one (yes, partial,
  no), with how a claim was lost (negation, qualifier, quantity, list item, relation, other).
- Soundness: statements that say something the sentence does not say, with the kind of error.

`aspmed.evaluate` answers a random sample of the question-answer pairs (`--n`, default 50), or
every yes/no pair (`--yesno`). An LLM judge compares the returned terms with the reference
answer and labels each question correct, incorrect or no answer. `--tag` adds a suffix to the
output file name, so that runs on different builds are kept apart.

What these numbers can and cannot show:

- The judges are LLMs. The faithfulness judge disagrees with itself on about one sentence in
  seven, so one pass cannot show a change smaller than about 4 points. Two 50-question runs on
  the same theory differ by about 3 questions.
- The questions were written from the same sentences the theory was built from. They are not a
  held-out set.
- Translating a page again can change a large share of its statements, so a prompt change should
  be measured across multiple pages or builds rather than inferred from one retranslation.

### Detailed faithfulness results

Diabetes and Hypertension have full sentence-level faithfulness passes in addition to their answer
evaluations:

| | Hypertension | Diabetes |
|---|---|---|
| Sentences | 269 | 330 |
| Statements | 977 | 1,173 |
| Predicates | 426 | 578 |
| Statements left rejected | 0 | 0 |
| 50 sampled questions: correct, incorrect, no answer | 42, 8, 0 | 46, 2, 2 |
| Yes/no questions: correct, incorrect, no answer | 33, 1, 1 of 35 | 51, 0, 0 of 51 |
| Claims captured in full | 75.5% | 76.9% |
| Sentences with every claim captured | 53.5% | 55.3% |
| Statements the sentence supports | 82.0% | 85.6% |

Most claims that are not captured in full lose a qualifier: a condition, a degree or a hedge.
Most statements a sentence does not support say more than it does: a hedge is dropped, or a
claim about some cases is written as a claim about all.
The rows are in `data/eval/<title>-<n>.freq.jsonl`, `data/eval/<title>-<n>.yesno-freq.jsonl`
and `data/faithfulness/<title>.jsonl`.

## Credits

Each `kiro-cli` call is metered. `data/work/credits.json` keeps the total and one entry per call,
across all runs. When the total reaches `DEFAULT_BUDGET` in `src/aspmed/kiro.py`, the next call
raises `BudgetExceeded` instead of running. Bedrock calls are recorded separately in
`data/work/bedrock.json`, with input and output tokens and estimated USD. The default estimate
uses $1 per million input tokens and $5 per million output tokens; set
`ASPMED_BEDROCK_INPUT_USD_PER_MILLION` and `ASPMED_BEDROCK_OUTPUT_USD_PER_MILLION` when the
selected model or AWS pricing differs.

For the eight non-Diabetes/Hypertension pages, the five-stage pipeline used 151.84 credits ($6.07)
for 2,675 sentences, about 17.03 credits ($0.68) per 300 sentences; page complexity changes the
cost. Their eight 20-question answer evaluations used 56.78 credits ($2.27), about 7.10 credits ($0.28)
per theory. One question answered with `kiro-cli` is about 0.35 credits ($0.014); the deployed
Bedrock path records actual input/output tokens and an estimated USD amount per request.

## Troubleshooting

**`cognito-idp:UpdateUserPool ... no identity-based policy allows the action` while updating an
older stack**: the existing user pool predates the stack's `Application=aspmed` tag, so the
resource-tag condition cannot authorize its first tagged update. Apply that tag once with an
administrative profile, publish the current split execution policies with
`configure_aspmed_deploy_roles.py`, and continue any failed rollback before deploying again. The
execution policy permits rollback to restore or remove only the `Application=aspmed` network tag;
it does not grant unrestricted EC2 tag changes. New stacks and successfully migrated stacks
already carry the tag.

**Simple Chat or Agentic Chat returns `503 semantic router is unavailable`**: startup could not
build source-document embeddings. Check the task log for `embedding index unavailable`, verify every
theory has `data/sentences/<id>.decontext.jsonl`, and allow `bedrock:InvokeModel` for
`amazon.titan-embed-text-v2:0`. Set `ASPMED_EMBEDDINGS_DISABLED=1` only when routed chat is not
needed.

**A newly built theory appears locally but not on the deployed site**: the Fargate image contains
the theory files rather than reading this checkout. Commit the generated `asp/` and `data/`
artifacts and redeploy.

**The Theory information card says `Not measured`**: run
`uv run python -m aspmed.evaluate --title <id> --n 20 --tag .top10`, then
`uv run python -m aspmed.quality --title <id>` and redeploy.

**The site URL returns `504 Gateway Timeout` after a deploy that succeeded**: the account has VPC
Block Public Access in block-ingress mode, which drops CloudFront's requests before they reach
the load balancer. `aws ec2 describe-vpc-block-public-access-options` shows the mode. Deploy
again with `-c publicAccessExclusion=true`, which adds an exclusion to each public subnet.

**`BudgetExceeded: <spent> of <budget> credits already spent`**: the ledger total has reached the
limit. The total covers every run since the ledger was created, not the current one. Raise
`DEFAULT_BUDGET` in `src/aspmed/kiro.py`.

**A rebuild with `--fresh` still applies old renames or merges**: `--fresh` translates the
batches again but keeps the decisions in `asp/<title>.unify.json`. Delete that file to decide
every rename and merge again.

**`batches not checked: [...]` in the formalize output**: those saved batches have no quantity
findings, or the check got no verdict for them. Run `aspmed.formalize` with `--check-saved`.

**Evaluation results change between runs on the same theory**: the query writer, the
verbalizer and the judge are LLMs. Compare builds with the same `--seed` and treat a difference
of 3 questions in 50 as noise.

**`The default sentence splitter (SaT) needs the 'split' extra`** when running
`aspmed.wikipedia`: the `wtpsplit` package is not installed. Run `uv sync --extra split`, or pass
`--splitter punkt`. The two splitters do not always agree, so sentences fetched with one should
not be mixed with decontextualized sentences, question-answer pairs or a program built from the
other: sentence numbers can differ.

**`<title>.decontext.jsonl does not match <title>.txt; run aspmed.decontext again`**: the page was
fetched again and its sentences changed, by a page edit or a different splitter. Re-run the
pipeline from `aspmed.decontext` onwards for that page.

## Layout

- `src/aspmed/medicine.py`: WikiProject Medicine discovery and resumable page builds.
- `src/aspmed/embeddings.py`: Titan document embeddings and Über micro-theory ranking.
- `src/aspmed/quality.py`: answer, faithfulness and structural summaries for Theory info.
- `src/aspmed/wikipedia.py`, `sentences.py`: page download, sentence splitting and loading.
- `src/aspmed/decontext.py`, `qa_extract.py`, `qa_check.py`: standalone sentences and
  question-answer pairs.
- `src/aspmed/formalize.py`: translation, re-asking, the quantity check, renames and merges.
- `src/aspmed/asp.py`: ASP parsing, predicate inventory, renaming and the statement checks.
- `src/aspmed/roles.py`, `query.py`: predicate descriptions and question answering.
- `src/aspmed/agent.py`: model-directed ReAct orchestration with one routed-answer tool.
- `src/aspmed/faithfulness.py`, `evaluate.py`: the two measurements.
- `src/aspmed/llm.py`, `kiro.py`: one-shot LLM completion with credit metering.
- `src/aspmed/support.py`: the atoms and theory statements behind an answer, shown as clingo.
- `src/aspmed/web/`: the API (`app.py`), Cognito token check (`auth.py`) and the single page.
- `cdk/`: the AWS stack and the image the web page runs in.
- `asp/`: current theories, predicate roles, build/quality metadata and saved batch decisions.
  `data/`: the mortality catalog, source sentences, question-answer pairs, evaluation rows and
  faithfulness rows. `tests/`: the test suite (`uv run pytest`).

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md) before opening an issue or pull request and
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) for participation expectations. Potential vulnerabilities
must be reported privately as described in [SECURITY.md](SECURITY.md), not through a public issue.

## Attribution

The theories and supporting data include adaptations based on pinned English Wikipedia revisions.
[ATTRIBUTION.md](ATTRIBUTION.md) identifies those revisions, the applicable third-party license,
the automated transformations, and the WHO source used for the mortality-topic mapping.

## License

Original software and documentation in this repository are licensed under the
[MIT No Attribution License](LICENSE). Third-party content, including Wikipedia-derived artifacts,
remains subject to its original license and attribution requirements; see
[ATTRIBUTION.md](ATTRIBUTION.md).
