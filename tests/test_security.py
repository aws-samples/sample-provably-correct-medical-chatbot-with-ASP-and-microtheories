import json

import pytest
from fastapi import HTTPException

from aspmed.web import security


def test_per_user_minute_and_daily_limits(monkeypatch):
    monkeypatch.setenv("ASPMED_REQUESTS_PER_MINUTE", "2")
    monkeypatch.setenv("ASPMED_REQUESTS_PER_DAY", "3")
    monkeypatch.setenv("ASPMED_MAX_INFLIGHT_PER_USER", "10")
    guard = security.UsageGuard()
    first = guard.check("a", now=100)
    guard.record_cost("a", first, 0)
    second = guard.check("a", now=101)
    guard.record_cost("a", second, 0)
    with pytest.raises(HTTPException) as caught:
        guard.check("a", now=102)
    assert caught.value.status_code == 429
    third = guard.check("a", now=161)  # first request left the rolling minute
    guard.record_cost("a", third, 0)
    with pytest.raises(HTTPException):
        guard.check("a", now=162)  # daily request cap
    guard.check("b", now=102)  # users do not share quota


def test_daily_model_budget_blocks_the_next_request(monkeypatch):
    monkeypatch.setenv("ASPMED_DAILY_BEDROCK_USD", "0.01")
    monkeypatch.setenv("ASPMED_BEDROCK_RESERVE_USD", "0.001")
    guard = security.UsageGuard()
    token = guard.check("a", now=100)
    guard.record_cost("a", token, 0.011)
    with pytest.raises(HTTPException) as caught:
        guard.check("a", now=161)
    assert caught.value.detail == "daily model budget exceeded"


def test_model_cost_reservation_closes_concurrent_budget_gap(monkeypatch):
    monkeypatch.setenv("ASPMED_DAILY_BEDROCK_USD", "0.15")
    monkeypatch.setenv("ASPMED_BEDROCK_RESERVE_USD", "0.10")
    monkeypatch.setenv("ASPMED_MAX_INFLIGHT_PER_USER", "10")
    guard = security.UsageGuard()
    token = guard.check("a", now=100)
    with pytest.raises(HTTPException) as caught:
        guard.check("a", now=101)
    assert caught.value.detail == "daily model budget exceeded"
    guard.record_cost("a", token, 0.01)
    guard.check("a", now=102)


def test_per_user_concurrency_uses_exact_reservation_tokens(monkeypatch):
    monkeypatch.setenv("ASPMED_MAX_INFLIGHT_PER_USER", "1")
    guard = security.UsageGuard()
    token = guard.check("a", now=100, request_id="request-a")
    with pytest.raises(HTTPException) as caught:
        guard.check("a", now=101, request_id="request-b")
    assert caught.value.detail == "concurrent request quota exceeded"
    assert guard.record_cost("a", token, 0.01)
    assert not guard.record_cost("a", token, 0.01)  # idempotent completion
    assert guard.check("a", now=102, request_id="request-b") == "request-b"


def test_old_day_completion_does_not_release_new_day_reservation(monkeypatch):
    monkeypatch.setenv("ASPMED_MAX_INFLIGHT_PER_USER", "2")
    guard = security.UsageGuard()
    old = guard.check("a", now=1, request_id="old")
    new = guard.check("a", now=86401, request_id="new")
    assert guard.record_cost("a", old, 1.0)
    third = guard.check("a", now=86402, request_id="third")
    with pytest.raises(HTTPException):
        guard.check("a", now=86403, request_id="fourth")
    assert guard.record_cost("a", new, 0.01)
    assert guard.record_cost("a", third, 0.01)


def test_audit_log_is_structured_and_has_no_question(capsys):
    security.audit("api_request", user="sub", route="theory_ask", request_id="abc", cost=0.1)
    row = json.loads(capsys.readouterr().out)
    assert row["event"] == "api_request" and row["user"] == "sub"
    assert "question" not in row


class TransactionCancelled(Exception):
    def __init__(self):
        self.response = {"Error": {"Code": "TransactionCanceledException"}}


class FakeDynamo:
    def __init__(self):
        self.items = {}
        self.transactions = []
        self.cancel_next = False

    @staticmethod
    def _key(key):
        return key["pk"]["S"], key["sk"]["S"]

    def query(self, **kwargs):
        pk = kwargs["ExpressionAttributeValues"][":pk"]["S"]
        return {"Items": [
            item for (item_pk, sk), item in self.items.items()
            if item_pk == pk and sk.startswith("RESERVATION#")
        ]}

    def get_item(self, **kwargs):
        item = self.items.get(self._key(kwargs["Key"]))
        return {"Item": item} if item else {}

    def transact_write_items(self, **kwargs):
        if self.cancel_next:
            self.cancel_next = False
            raise TransactionCancelled
        self.transactions.append(kwargs["TransactItems"])
        for operation in kwargs["TransactItems"]:
            if "Put" in operation:
                item = operation["Put"]["Item"]
                self.items[self._key(item)] = item
            if "Delete" in operation:
                self.items.pop(self._key(operation["Delete"]["Key"]), None)


def test_durable_guard_reserves_and_records_cost_idempotently(monkeypatch):
    monkeypatch.setenv("ASPMED_BEDROCK_RESERVE_USD", "0.10")
    client = FakeDynamo()
    guard = security.DynamoUsageGuard(client, "usage")
    token = guard.check("subject", now=100, request_id="request")
    assert token == "1970-01-01:request"
    assert len(client.transactions[0]) == 3
    assert guard.record_cost("subject", token, 0.01)
    cost_update = client.transactions[1][1]["Update"]
    assert cost_update["ExpressionAttributeValues"][":delta"] == {"N": "-90000"}
    assert not guard.record_cost("subject", token, 0.01)


def test_durable_guard_maps_transaction_rejection_to_quota_reason(monkeypatch):
    monkeypatch.setenv("ASPMED_MAX_INFLIGHT_PER_USER", "1")
    client = FakeDynamo()
    guard = security.DynamoUsageGuard(client, "usage")
    pk = guard._pk("subject", "1970-01-01")
    client.items[(pk, "COUNTER")] = {"inflight": {"N": "1"}}
    client.cancel_next = True
    with pytest.raises(HTTPException) as caught:
        guard.check("subject", now=100, request_id="blocked")
    assert caught.value.detail == "concurrent request quota exceeded"


def test_durable_guard_releases_expired_reservation_before_check(monkeypatch):
    monkeypatch.setenv("ASPMED_BEDROCK_RESERVE_USD", "0.10")
    client = FakeDynamo()
    guard = security.DynamoUsageGuard(client, "usage")
    pk = guard._pk("subject", "1970-01-01")
    client.items[(pk, "RESERVATION#old")] = {
        "pk": {"S": pk},
        "sk": {"S": "RESERVATION#old"},
        "reserve_micro_usd": {"N": "100000"},
        "expires_at": {"N": "99"},
    }
    guard.check("subject", now=100, request_id="new")
    assert len(client.transactions) == 2
    assert "Delete" in client.transactions[0][0]
    assert "Put" in client.transactions[1][2]
