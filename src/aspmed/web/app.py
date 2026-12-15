"""FastAPI service: the theories and a chatbot for each, behind Cognito.

GET  /healthz                    public, for the load balancer
GET  /config.json                public, the Cognito settings the page needs to sign in
GET  /api/theories             the theories, one tab each
GET  /api/theories/{id}        one theory: its sentences with the statements written for them
GET  /api/theories/{id}/source original and decontextualized sentences side by side
POST /api/theories/{id}/ask    {question} -> answer from one theory, with its clingo trace
POST /api/ask                    {question} -> semantically routed answer across all theories
POST /api/agentic/ask            {question} -> complete model-directed ReAct response
POST /api/agentic/stream         {question} -> NDJSON tool starts/results followed by final response

A theory is a file `<id>.lp` in the theory folder (`ASPMED_ASP_DIR`, default `asp/`) whose
name has no second dot, so the kept builds (`diabetes.v25.lp`) are not listed. Adding a file adds
a tab. Suggested questions come from every row of `<id>.jsonl` in `ASPMED_QA_DIR` (default
`data/qa/`). Source rows come from `<id>.decontext.jsonl` in `ASPMED_SENTENCES_DIR` (default
`data/sentences/`).
"""

from __future__ import annotations

import json
import logging
import os
import queue
import tempfile
import threading
import time
import uuid
from contextlib import asynccontextmanager
from functools import lru_cache
from pathlib import Path
from statistics import mean, pstdev

from fastapi import Depends, FastAPI, HTTPException, Request
from fastapi.responses import FileResponse, JSONResponse, StreamingResponse
from fastapi.staticfiles import StaticFiles
from pydantic import BaseModel, Field

from aspmed.agent import AgentUnavailable, run_react
from aspmed.asp import inventory
from aspmed.embeddings import EmbeddingIndex
from aspmed.kiro import ledger_total_for
from aspmed.llm import bedrock_totals
from aspmed.query import MEDICAL_DISCLAIMER, answer, load_roles, verbalize
from aspmed.support import answer_atoms, sentences_of, supporting_statements
from aspmed.web.auth import assert_safe_auth_config, audit_user, current_user
from aspmed.web.security import audit, usage_guard_from_env

REPO = Path(__file__).resolve().parents[3]
STATIC = Path(__file__).parent / "static"
MAX_QUESTION = 500
NO_ANSWER = "The theory has no answer to this question."
NO_QUERY = "The question could not be written as a query over this theory."
NO_LLM = "The language model did not reply. Ask again."
MAX_ROUTED_THEORIES = int(os.environ.get(
    "ASPMED_MAX_ROUTED_THEORIES", os.environ.get("ASPMED_MAX_UBER_THEORIES", "3")
))
logger = logging.getLogger("aspmed.web")
usage_guard = usage_guard_from_env()


class State:
    embeddings: EmbeddingIndex | None = None
    embedding_error: str | None = None


state = State()


@asynccontextmanager
async def lifespan(_: FastAPI):
    assert_safe_auth_config()
    if os.environ.get("ASPMED_EMBEDDINGS_DISABLED") != "1":
        try:
            documents = {
                oid: [row["decontextualized"] for row in source_rows(oid)]
                for oid in theory_paths()
            }
            state.embeddings = EmbeddingIndex.build(documents)
            state.embedding_error = None
            print(f"embedding index: {len(state.embeddings.vectors)} micro-theories ready", flush=True)
        except Exception as exc:  # noqa: BLE001 - other theory views must remain available
            state.embeddings = None
            state.embedding_error = f"{type(exc).__name__}: {exc}"
            print(f"embedding index unavailable: {state.embedding_error}", flush=True)
    try:
        yield
    finally:
        state.embeddings = None


app = FastAPI(title="aspmed", lifespan=lifespan)


def request_context(request: Request) -> tuple[str, float]:
    """One correlation id and start time shared by access, cost and error audit events."""
    request_id = getattr(request.state, "request_id", None)
    if request_id is None:
        request_id = uuid.uuid4().hex[:12]
        request.state.request_id = request_id
    started = getattr(request.state, "started", None)
    if started is None:
        started = time.perf_counter()
        request.state.started = started
    return request_id, started


def audit_actor(request: Request) -> str:
    user = getattr(request.state, "user", None)
    if user is None:
        user = audit_user(request.headers.get("authorization"))
        if user is not None:
            request.state.user = user
    return user or "unauthenticated"


@app.middleware("http")
async def audit_api_access(request: Request, call_next):
    """Emit one privacy-preserving access event for every /api outcome, including 401/422."""
    if not request.url.path.startswith("/api"):
        return await call_next(request)
    request_id, started = request_context(request)
    try:
        response = await call_next(request)
    except Exception as exc:
        fields = {
            "route": request.url.path,
            "method": request.method,
            "request_id": request_id,
            "status": 500,
            "outcome": "failed",
            "wall_seconds": round(time.perf_counter() - started, 3),
            "error_type": type(exc).__name__,
        }
        fields["user"] = audit_actor(request)
        audit("api_access", **fields)
        raise

    route = getattr(request.scope.get("route"), "path", request.url.path)
    fields = {
        "route": route,
        "method": request.method,
        "request_id": request_id,
        "status": response.status_code,
        "outcome": "completed" if response.status_code < 400 else "rejected",
        "wall_seconds": round(time.perf_counter() - started, 3),
    }
    fields["user"] = audit_actor(request)
    audit("api_access", **fields)
    response.headers["X-Request-ID"] = request_id
    return response


@app.exception_handler(Exception)
async def unhandled_error(request: Request, exc: Exception) -> JSONResponse:
    logger.exception("unhandled request error", exc_info=exc)
    request_id, _ = request_context(request)
    fields = {
        "route": getattr(request.scope.get("route"), "path", request.url.path),
        "request_id": request_id,
        "error_type": type(exc).__name__,
    }
    fields["user"] = audit_actor(request)
    audit("server_error", **fields)
    return JSONResponse(status_code=500, content={"detail": "internal server error"})


def asp_dir() -> Path:
    return Path(os.environ.get("ASPMED_ASP_DIR", str(REPO / "asp")))


def qa_dir() -> Path:
    return Path(os.environ.get("ASPMED_QA_DIR", str(REPO / "data" / "qa")))


def sentences_dir() -> Path:
    return Path(os.environ.get("ASPMED_SENTENCES_DIR", str(REPO / "data" / "sentences")))


def page_catalog() -> dict[str, dict]:
    path = Path(os.environ.get("ASPMED_PAGE_CATALOG", str(REPO / "data" / "medicine_pages.json")))
    if not path.exists():
        return {}
    return {row["id"]: row for row in json.loads(path.read_text(encoding="utf-8"))["pages"]}


def theory_paths() -> dict[str, Path]:
    """Current `<id>.lp` files, mortality-ranked catalog pages first, then other ids."""
    paths = {p.stem: p for p in asp_dir().glob("*.lp") if "." not in p.stem}
    catalog = page_catalog()
    ordered = sorted(paths, key=lambda oid: (catalog.get(oid, {}).get("mortality_rank", 10_000), oid))
    return {oid: paths[oid] for oid in ordered}


@lru_cache(maxsize=32)
def _load(path: Path, _modified: float, _build_modified: float, _quality_modified: float) -> dict:
    program = path.read_text(encoding="utf-8")
    sentences = sentences_of(program)
    statements = [s for sentence in sentences for s in sentence.statements]
    build_path = path.with_suffix(".build.json")
    build = json.loads(build_path.read_text()) if build_path.exists() else None
    quality_path = path.with_suffix(".quality.json")
    quality = json.loads(quality_path.read_text()) if quality_path.exists() else None
    return {
        "program": program,
        "roles": load_roles(path),
        "build": build,
        "quality": quality,
        "sentences": [{"sid": s.sid, "text": s.text, "statements": s.statements} for s in sentences],
        "counts": {"sentences": len(sentences), "statements": len(statements),
                   "predicates": len(inventory(statements))},
    }


def theory(theory_id: str) -> dict:
    path = theory_paths().get(theory_id)
    if path is None:
        raise HTTPException(404, "unknown theory")
    build_path = path.with_suffix(".build.json")
    quality_path = path.with_suffix(".quality.json")
    return _load(
        path, path.stat().st_mtime,
        build_path.stat().st_mtime if build_path.exists() else 0,
        quality_path.stat().st_mtime if quality_path.exists() else 0,
    )


def questions(theory_id: str) -> list[str]:
    """Every question generated from the page, in file order."""
    path = qa_dir() / f"{theory_id}.jsonl"
    if not path.exists():
        return []
    return [json.loads(line)["question"]
            for line in path.read_text(encoding="utf-8").splitlines() if line]


def source_rows(theory_id: str) -> list[dict]:
    """Original and decontextualized sentences, in source order."""
    path = sentences_dir() / f"{theory_id}.decontext.jsonl"
    if not path.exists():
        raise HTTPException(404, "source document is unavailable")
    return [
        {"sid": row["sid"], "original": row["original"], "decontextualized": row["text"]}
        for line in path.read_text(encoding="utf-8").splitlines() if line
        for row in [json.loads(line)]
    ]


def title_of(theory_id: str) -> str:
    return page_catalog().get(theory_id, {}).get(
        "wikipedia_title", theory_id.replace("_", " ").capitalize())


class Question(BaseModel):
    question: str = Field(min_length=1, max_length=MAX_QUESTION)


def model_cost(label_contains: str, started: float) -> dict:
    bedrock = bedrock_totals(label_contains=label_contains)
    kiro_credits = ledger_total_for(label_contains)
    kiro_usd = kiro_credits * 0.04
    return {
        "wall_seconds": round(time.perf_counter() - started, 3),
        "kiro_credits": round(kiro_credits, 6),
        "kiro_usd": round(kiro_usd, 6),
        "bedrock_input_tokens": bedrock["input_tokens"],
        "bedrock_output_tokens": bedrock["output_tokens"],
        "bedrock_estimated_usd": bedrock["estimated_usd"],
        "total_estimated_usd": round(kiro_usd + bedrock["estimated_usd"], 6),
    }


def request_cost(request_id: str, started: float) -> dict:
    return model_cost(request_id, started)


def finish_request(
    user: str, reservation: str, route: str, request_id: str, started: float, **fields,
) -> dict:
    """Record measured cost and one privacy-preserving completion event, idempotently."""
    cost = request_cost(request_id, started)
    recorded = usage_guard.record_cost(user, reservation, cost["bedrock_estimated_usd"])
    if not recorded:
        return cost
    audit(
        "api_request",
        user=user,
        route=route,
        request_id=request_id,
        wall_seconds=cost["wall_seconds"],
        bedrock_usd=cost["bedrock_estimated_usd"],
        kiro_credits=cost["kiro_credits"],
        **fields,
    )
    return cost


def public_query_error(error: str | None) -> str | None:
    """Do not expose parser, predicate, constant, or clingo diagnostics to clients."""
    return "query unavailable" if error else None


@app.get("/healthz")
def healthz() -> dict:
    return {"ok": True}


@app.get("/config.json")
def config() -> dict:
    return {
        "region": os.environ.get("COGNITO_REGION"),
        "clientId": os.environ.get("COGNITO_CLIENT_ID"),
        "hostedUiDomain": os.environ.get("COGNITO_HOSTED_UI_DOMAIN"),
        "redirectUri": os.environ.get("COGNITO_REDIRECT_URI"),
    }


@app.get("/api/theories")
def theories(_: str = Depends(current_user)) -> list[dict]:
    catalog = page_catalog()
    return [{"id": oid, "title": title_of(oid), **theory(oid)["counts"],
             "mortality_rank": catalog.get(oid, {}).get("mortality_rank"),
             "mortality_cause": catalog.get(oid, {}).get("who_cause"),
             "questions": questions(oid)} for oid in theory_paths()]


@app.get("/api/statistics")
def theory_statistics(_: str = Depends(current_user)) -> dict:
    loaded = [theory(theory_id) for theory_id in theory_paths()]
    costs = [
        float(item["build"]["costs"].get("kiro_usd", 0))
        + float(item["build"]["costs"].get("bedrock_estimated_usd", 0))
        for item in loaded if (item.get("build") or {}).get("costs")
    ]
    return {
        "theories": len(loaded),
        "costs_recorded": len(costs),
        "mean_build_usd": round(mean(costs), 6) if costs else 0.0,
        "stddev_build_usd": round(pstdev(costs), 6) if costs else 0.0,
        "total_build_usd": round(sum(costs), 6),
    }


@app.get("/api/theories/{theory_id}")
def one_theory(theory_id: str, _: str = Depends(current_user)) -> dict:
    loaded = theory(theory_id)
    catalog = page_catalog().get(theory_id)
    source = source_rows(theory_id)
    statements_by_sid = {row["sid"]: row["statements"] for row in loaded["sentences"]}
    sentences = [
        {"sid": row["sid"], "text": row["decontextualized"],
         "statements": statements_by_sid.get(row["sid"], [])}
        for row in source
    ]
    return {"id": theory_id, "title": title_of(theory_id), **loaded["counts"],
            "mortality": catalog,
            "build": loaded["build"],
            "quality": loaded["quality"],
            "sentences": sentences}


@app.get("/api/theories/{theory_id}/source")
def source_document(theory_id: str, _: str = Depends(current_user)) -> dict:
    theory(theory_id)  # keep the source view to the same set of known theory ids
    return {"id": theory_id, "title": title_of(theory_id), "sentences": source_rows(theory_id)}


@app.post("/api/theories/{theory_id}/ask")
def ask(
    theory_id: str, req: Question, request: Request, user: str = Depends(current_user),
) -> dict:
    request_id, started = request_context(request)
    reservation = usage_guard.check(user, request_id=request_id)
    try:
        loaded = theory(theory_id)
        question = req.question.strip()
        label = f"web-{theory_id}-{request_id}"
        with tempfile.TemporaryDirectory(prefix="aspmed-request-") as workdir:
            work = Path(workdir)
            res = answer(question, loaded["program"], work, label, loaded["roles"])
            if res.terms:
                text = verbalize(
                    question, res, work, f"{label}-say", include_disclaimer=False
                )
            elif res.error == "llm failed":
                text = NO_LLM
            else:
                text = NO_QUERY if res.error else NO_ANSWER
        support = supporting_statements(loaded["program"], res.query) if res.terms else []
        cost = finish_request(
            user, reservation, "theory_ask", request_id, started,
            theory_id=theory_id, answered=bool(res.terms), outcome="completed",
        )
        return {
            "question": question,
            "answer": text,
            "medical_disclaimer": MEDICAL_DISCLAIMER,
            # The question in clingo: the query, as it was run.
            "query": res.query if not res.error else "",
            # The answer in clingo: the atoms the query derived, and what in the theory made them true.
            "answer_atoms": answer_atoms(res.terms),
            "support": support,
            "error": public_query_error(res.error),
            "retried": res.retried,
            "cost": cost,
        }
    except Exception as exc:
        finish_request(
            user, reservation, "theory_ask", request_id, started,
            theory_id=theory_id, answered=False, outcome="failed", error_type=type(exc).__name__,
        )
        raise


def route_question(
    question: str, request_id: str, work: Path, *, label_prefix: str,
) -> dict:
    """Rank micro-theories and try a bounded number until one answers."""
    if state.embeddings is None:
        logger.error("semantic router unavailable: %s", state.embedding_error or "not initialized")
        raise HTTPException(503, "semantic router is unavailable")
    ranked = state.embeddings.rank(question, f"embed-question-{request_id}")[:MAX_ROUTED_THEORIES]
    tried: list[dict] = []
    for micro_theory_id, similarity in ranked:
        loaded = theory(micro_theory_id)
        label = f"{label_prefix}-{micro_theory_id}-{request_id}"
        res = answer(question, loaded["program"], work, label, loaded["roles"])
        tried.append({"id": micro_theory_id, "title": title_of(micro_theory_id),
                      "similarity": round(similarity, 6), "answered": bool(res.terms)})
        if not res.terms:
            continue
        text = verbalize(
            question, res, work, f"{label}-say", include_disclaimer=False
        )
        return {
            "question": question,
            "answer": text,
            "medical_disclaimer": MEDICAL_DISCLAIMER,
            "query": res.query if not res.error else "",
            "answer_atoms": answer_atoms(res.terms),
            "support": supporting_statements(loaded["program"], res.query),
            "error": public_query_error(res.error),
            "retried": res.retried,
            "micro_theory": {"id": micro_theory_id, "title": title_of(micro_theory_id),
                             "similarity": round(similarity, 6)},
            "tried": tried,
        }
    return {
        "question": question,
        "answer": NO_ANSWER,
        "medical_disclaimer": MEDICAL_DISCLAIMER,
        "query": "",
        "answer_atoms": [],
        "support": [],
        "error": None,
        "retried": False,
        "micro_theory": None,
        "tried": tried,
    }


@app.post("/api/ask")
def ask_all(
    req: Question, request: Request, user: str = Depends(current_user),
) -> dict:
    """Simple Chat: route semantically, then try a bounded number of micro-theories."""
    question = req.question.strip()
    request_id, started = request_context(request)
    reservation = usage_guard.check(user, request_id=request_id)
    try:
        with tempfile.TemporaryDirectory(prefix="aspmed-request-") as workdir:
            payload = route_question(
                question, request_id, Path(workdir), label_prefix="simple"
            )
        cost = finish_request(
            user, reservation, "simple_ask", request_id, started,
            theory_id=(payload.get("micro_theory") or {}).get("id"),
            theories_tried=len(payload["tried"]),
            answered=bool(payload.get("micro_theory")), outcome="completed",
        )
        payload["cost"] = cost
        return payload
    except Exception as exc:
        finish_request(
            user, reservation, "simple_ask", request_id, started,
            answered=False, outcome="failed", error_type=type(exc).__name__,
        )
        raise


def _agentic_payload(result) -> tuple[dict, list[dict]]:
    tool_results = result.tool_results or [result.tool_result]
    payload = dict(result.tool_result)
    payload["answer"] = result.final_response
    payload["agent_tool_results"] = [dict(item) for item in tool_results]
    payload["agent_primary_tool_call"] = result.primary_tool_call
    payload["agent_primary_answered"] = bool(result.tool_result.get("micro_theory"))
    payload["agent_steps"] = result.steps
    return payload, tool_results


def _agentic_tool(request_id: str, work: Path):
    tool_call = 0

    def call(sub_question: str) -> dict:
        nonlocal tool_call
        tool_call += 1
        tool_request_id = f"{request_id}-tool-{tool_call:04d}"
        started = time.perf_counter()
        result = route_question(
            sub_question, tool_request_id, work, label_prefix="agentic-tool"
        )
        result["cost"] = model_cost(tool_request_id, started)
        return result

    return call


@app.post("/api/agentic/ask")
def ask_agentic(
    req: Question, request: Request, user: str = Depends(current_user),
) -> dict:
    """Agentic Chat: let the model decompose, search recursively and synthesize every result."""
    question = req.question.strip()
    request_id, started = request_context(request)
    reservation = usage_guard.check(user, request_id=request_id)
    try:
        with tempfile.TemporaryDirectory(prefix="aspmed-agentic-") as workdir:
            work = Path(workdir)
            result = run_react(
                question,
                _agentic_tool(request_id, work),
                label=f"agentic-{request_id}",
            )
        payload, tool_results = _agentic_payload(result)
        cost = finish_request(
            user, reservation, "agentic_ask", request_id, started,
            theory_id=(payload.get("micro_theory") or {}).get("id"),
            theories_tried=sum(len(item.get("tried", [])) for item in tool_results),
            answered=any(bool(item.get("micro_theory")) for item in tool_results),
            outcome="completed",
        )
        payload["cost"] = cost
        return payload
    except AgentUnavailable as exc:
        finish_request(
            user, reservation, "agentic_ask", request_id, started,
            answered=False, outcome="failed", error_type=type(exc).__name__,
        )
        raise HTTPException(503, "agentic chat is unavailable") from exc
    except Exception as exc:
        finish_request(
            user, reservation, "agentic_ask", request_id, started,
            answered=False, outcome="failed", error_type=type(exc).__name__,
        )
        raise


@app.post("/api/agentic/stream")
def ask_agentic_stream(
    req: Question, request: Request, user: str = Depends(current_user),
) -> StreamingResponse:
    """Stream each completed Agentic search as NDJSON, then send the combined response."""
    question = req.question.strip()
    request_id, started = request_context(request)
    reservation = usage_guard.check(user, request_id=request_id)
    events: queue.Queue[dict | object] = queue.Queue()
    finished = object()

    def emit_tool_start(tool_call: int, sub_question: str, turn: int) -> None:
        events.put({
            "type": "tool_start",
            "tool_call": tool_call,
            "result": {"agent_question": sub_question, "agent_turn": turn},
        })

    def emit_tool_result(tool_call: int, sub_question: str, result: dict, turn: int) -> None:
        events.put({
            "type": "tool_result",
            "tool_call": tool_call,
            "result": {
                "agent_question": sub_question,
                "agent_turn": turn,
                "answer": result.get("answer"),
                "micro_theory": result.get("micro_theory"),
                "tried": result.get("tried", []),
            },
        })

    def run() -> None:
        try:
            with tempfile.TemporaryDirectory(prefix="aspmed-agentic-") as workdir:
                work = Path(workdir)
                result = run_react(
                    question,
                    _agentic_tool(request_id, work),
                    label=f"agentic-{request_id}",
                    on_tool_start=emit_tool_start,
                    on_tool_result=emit_tool_result,
                )
            payload, tool_results = _agentic_payload(result)
            cost = finish_request(
                user, reservation, "agentic_ask", request_id, started,
                theory_id=(payload.get("micro_theory") or {}).get("id"),
                theories_tried=sum(len(item.get("tried", [])) for item in tool_results),
                answered=any(bool(item.get("micro_theory")) for item in tool_results),
                outcome="completed",
            )
            payload["cost"] = cost
            events.put({"type": "final", "payload": payload})
        except AgentUnavailable as exc:
            finish_request(
                user, reservation, "agentic_ask", request_id, started,
                answered=False, outcome="failed", error_type=type(exc).__name__,
            )
            events.put({"type": "error", "detail": "agentic chat is unavailable"})
        except Exception as exc:
            logger.exception("agentic stream failed request_id=%s", request_id)
            finish_request(
                user, reservation, "agentic_ask", request_id, started,
                answered=False, outcome="failed", error_type=type(exc).__name__,
            )
            events.put({"type": "error", "detail": "agentic chat request failed"})
        finally:
            events.put(finished)

    threading.Thread(target=run, name=f"agentic-{request_id}", daemon=True).start()

    def stream():
        while True:
            event = events.get()
            if event is finished:
                return
            yield json.dumps(event, separators=(",", ":")) + "\n"

    return StreamingResponse(
        stream(),
        media_type="application/x-ndjson",
        headers={"Cache-Control": "no-store", "X-Content-Type-Options": "nosniff"},
    )


@app.get("/")
def index() -> FileResponse:
    return FileResponse(STATIC / "index.html")


app.mount("/static", StaticFiles(directory=STATIC), name="static")
