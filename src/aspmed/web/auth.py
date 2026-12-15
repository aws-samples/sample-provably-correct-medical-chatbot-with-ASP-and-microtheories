"""Verify Cognito ID tokens sent as `Authorization: Bearer <jwt>`."""

from __future__ import annotations

import os
import threading
import time
from functools import lru_cache

import jwt
from fastapi import Header, HTTPException, Request


@lru_cache(maxsize=1)
def _jwks(url: str) -> jwt.PyJWKClient:
    return jwt.PyJWKClient(url, cache_keys=True)


_JWKS_REFRESH_LOCK = threading.Lock()
_JWKS_LAST_FORCED_REFRESH: dict[str, float] = {}


def _signing_key(issuer: str, kid: str):
    """Find a key, allowing at most one forced JWKS refresh per issuer per interval."""
    client = _jwks(issuer + "/.well-known/jwks.json")
    key = next((candidate for candidate in client.get_jwk_set().keys
                if candidate.key_id == kid), None)
    if key is not None:
        return key
    interval = float(os.environ.get("ASPMED_JWKS_REFRESH_SECONDS", "60"))
    with _JWKS_REFRESH_LOCK:
        now = time.monotonic()
        if now - _JWKS_LAST_FORCED_REFRESH.get(issuer, float("-inf")) >= interval:
            _JWKS_LAST_FORCED_REFRESH[issuer] = now
            keys = client.get_jwk_set(refresh=True).keys
        else:
            keys = client.get_jwk_set().keys
        key = next((candidate for candidate in keys if candidate.key_id == kid), None)
    if key is None:
        raise jwt.InvalidTokenError("unknown key id")
    return key


def assert_safe_auth_config() -> None:
    """Authentication may be disabled only when the process explicitly declares local mode."""
    if os.environ.get("ASPMED_AUTH_DISABLED") == "1" and os.environ.get("ASPMED_ENV") != "local":
        raise RuntimeError("ASPMED_AUTH_DISABLED is allowed only with ASPMED_ENV=local")


def auth_disabled() -> bool:
    return (os.environ.get("ASPMED_AUTH_DISABLED") == "1"
            and os.environ.get("ASPMED_ENV") == "local")


def verify(token: str) -> dict:
    """Return the token's claims, or raise `jwt.PyJWTError`."""
    region = os.environ["COGNITO_REGION"]
    pool = os.environ["COGNITO_USER_POOL_ID"]
    client = os.environ["COGNITO_CLIENT_ID"]
    issuer = f"https://cognito-idp.{region}.amazonaws.com/{pool}"
    header = jwt.get_unverified_header(token)
    kid = header.get("kid")
    if not isinstance(kid, str):
        raise jwt.InvalidTokenError("missing key id")
    # Unknown key IDs can trigger one rate-limited refresh for legitimate Cognito rotation without
    # letting every random-kid token cause a blocking outbound request.
    key = _signing_key(issuer, kid)
    claims = jwt.decode(
        token,
        key.key,
        algorithms=["RS256"],
        issuer=issuer,
        audience=client,
        options={"require": ["exp", "iss", "aud", "sub", "token_use"]},
    )
    if claims.get("token_use") != "id":
        raise jwt.InvalidTokenError("wrong token type")
    required_group = os.environ.get("ASPMED_COGNITO_GROUP")
    groups = claims.get("cognito:groups", [])
    if required_group and required_group not in groups:
        raise jwt.InvalidTokenError("required group missing")
    return claims


def audit_user(authorization: str | None) -> str | None:
    """Best-effort subject attribution for unmatched or pre-validation API outcomes."""
    if auth_disabled():
        return "local-dev"
    if not authorization or not authorization.lower().startswith("bearer "):
        return None
    try:
        return str(verify(authorization.split(" ", 1)[1])["sub"])
    except jwt.PyJWTError:
        return None


def current_user(request: Request, authorization: str | None = Header(default=None)) -> str:
    if auth_disabled():
        user = "local-dev"
        request.state.user = user
        return user
    if not authorization or not authorization.lower().startswith("bearer "):
        raise HTTPException(401, "missing bearer token")
    try:
        claims = verify(authorization.split(" ", 1)[1])
    except jwt.PyJWTError as exc:
        raise HTTPException(401, "invalid bearer token") from exc
    user = str(claims["sub"])
    request.state.user = user
    return user
