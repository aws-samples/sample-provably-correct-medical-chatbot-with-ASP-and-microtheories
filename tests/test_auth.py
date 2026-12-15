import jwt
import pytest
from fastapi import HTTPException
from starlette.requests import Request

from aspmed.web import auth


def request() -> Request:
    return Request({"type": "http", "method": "GET", "path": "/api/test", "headers": []})


class Key:
    key = "public-key"

    def __init__(self, key_id="key-1"):
        self.key_id = key_id


class KeySet:
    def __init__(self, keys=None):
        self.keys = keys or [Key()]


class Jwks:
    def __init__(self, refreshed=None):
        self.calls = []
        self.refreshed = refreshed or [Key()]

    def get_jwk_set(self, refresh=False):
        self.calls.append(refresh)
        return KeySet(self.refreshed if refresh else [Key()])


def test_auth_can_be_disabled_only_in_explicit_local_mode(monkeypatch):
    monkeypatch.setenv("ASPMED_AUTH_DISABLED", "1")
    monkeypatch.delenv("ASPMED_ENV", raising=False)
    with pytest.raises(RuntimeError):
        auth.assert_safe_auth_config()
    assert not auth.auth_disabled()
    monkeypatch.setenv("ASPMED_ENV", "local")
    auth.assert_safe_auth_config()
    assert auth.auth_disabled()
    req = request()
    assert auth.current_user(req) == "local-dev"
    assert req.state.user == "local-dev"


def test_verify_requires_an_id_token_for_the_exact_client(monkeypatch):
    monkeypatch.setenv("COGNITO_REGION", "us-east-1")
    monkeypatch.setenv("COGNITO_USER_POOL_ID", "pool")
    monkeypatch.setenv("COGNITO_CLIENT_ID", "client")
    monkeypatch.setattr(auth, "_jwks", lambda url: Jwks())
    monkeypatch.setattr(jwt, "get_unverified_header", lambda token: {"kid": "key-1"})
    seen = {}

    def decode(token, key, **kwargs):
        seen.update(kwargs)
        return {"sub": "user-id", "token_use": "id", "aud": "client"}

    monkeypatch.setattr(jwt, "decode", decode)
    assert auth.verify("token")["sub"] == "user-id"
    assert seen["audience"] == "client"
    assert set(seen["options"]["require"]) == {"exp", "iss", "aud", "sub", "token_use"}


def test_verify_rejects_access_tokens_and_missing_required_group(monkeypatch):
    monkeypatch.setenv("COGNITO_REGION", "us-east-1")
    monkeypatch.setenv("COGNITO_USER_POOL_ID", "pool")
    monkeypatch.setenv("COGNITO_CLIENT_ID", "client")
    monkeypatch.setattr(auth, "_jwks", lambda url: Jwks())
    monkeypatch.setattr(jwt, "get_unverified_header", lambda token: {"kid": "key-1"})
    monkeypatch.setattr(jwt, "decode", lambda *a, **kw: {
        "sub": "user-id", "token_use": "access", "aud": "client"})
    with pytest.raises(jwt.InvalidTokenError):
        auth.verify("token")
    monkeypatch.setenv("ASPMED_COGNITO_GROUP", "aspmed-users")
    monkeypatch.setattr(jwt, "decode", lambda *a, **kw: {
        "sub": "user-id", "token_use": "id", "aud": "client", "cognito:groups": []})
    with pytest.raises(jwt.InvalidTokenError):
        auth.verify("token")


def test_verify_rate_limits_unknown_kid_jwks_refresh(monkeypatch):
    monkeypatch.setenv("COGNITO_REGION", "us-east-1")
    monkeypatch.setenv("COGNITO_USER_POOL_ID", "pool")
    monkeypatch.setenv("COGNITO_CLIENT_ID", "client")
    auth._JWKS_LAST_FORCED_REFRESH.clear()
    jwks = Jwks()
    monkeypatch.setattr(auth, "_jwks", lambda url: jwks)
    monkeypatch.setattr(auth.time, "monotonic", lambda: 100.0)
    monkeypatch.setattr(jwt, "get_unverified_header", lambda token: {"kid": "random"})
    for _ in range(2):
        with pytest.raises(jwt.InvalidTokenError, match="unknown key id"):
            auth.verify("token")
    assert jwks.calls.count(True) == 1


def test_verify_refreshes_once_for_rotated_cognito_key(monkeypatch):
    monkeypatch.setenv("COGNITO_REGION", "us-east-1")
    monkeypatch.setenv("COGNITO_USER_POOL_ID", "pool")
    monkeypatch.setenv("COGNITO_CLIENT_ID", "client")
    auth._JWKS_LAST_FORCED_REFRESH.clear()
    jwks = Jwks(refreshed=[Key("key-2")])
    monkeypatch.setattr(auth, "_jwks", lambda url: jwks)
    monkeypatch.setattr(jwt, "get_unverified_header", lambda token: {"kid": "key-2"})
    monkeypatch.setattr(jwt, "decode", lambda *a, **kw: {
        "sub": "user-id", "token_use": "id", "aud": "client"})
    assert auth.verify("token")["sub"] == "user-id"
    assert jwks.calls == [False, True]


def test_audit_user_attributes_valid_tokens_and_classifies_invalid_tokens(monkeypatch):
    monkeypatch.delenv("ASPMED_AUTH_DISABLED", raising=False)
    monkeypatch.setattr(auth, "verify", lambda token: {"sub": "subject"})
    assert auth.audit_user("Bearer valid") == "subject"
    monkeypatch.setattr(auth, "verify", lambda token: (_ for _ in ()).throw(jwt.DecodeError()))
    assert auth.audit_user("Bearer invalid") is None
    assert auth.audit_user(None) is None


def test_current_user_returns_generic_token_error(monkeypatch):
    monkeypatch.delenv("ASPMED_AUTH_DISABLED", raising=False)
    monkeypatch.setattr(auth, "verify", lambda token: (_ for _ in ()).throw(jwt.DecodeError()))
    with pytest.raises(HTTPException) as caught:
        auth.current_user(request(), "Bearer bad")
    assert caught.value.status_code == 401
    assert caught.value.detail == "invalid bearer token"
