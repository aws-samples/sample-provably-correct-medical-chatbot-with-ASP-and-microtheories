"""Runtime abuse controls and privacy-preserving audit events for the web API."""

from __future__ import annotations

import json
import os
import threading
import time
import uuid
from collections import defaultdict, deque
from dataclasses import dataclass, field
from datetime import UTC, datetime

from fastapi import HTTPException


@dataclass
class Usage:
    recent: deque[float] = field(default_factory=deque)
    day: str = ""
    daily_requests: int = 0
    daily_bedrock_usd: float = 0.0
    reservations: dict[str, str] = field(default_factory=dict)


class UsageGuard:
    """Per-user limits for one-task deployments.

    State intentionally contains no questions. It resets when the task restarts; Cognito and WAF
    provide the outer abuse controls, while this limits authenticated use inside the process.
    """

    def __init__(self) -> None:
        self.per_minute = int(os.environ.get("ASPMED_REQUESTS_PER_MINUTE", "20"))
        self.per_day = int(os.environ.get("ASPMED_REQUESTS_PER_DAY", "200"))
        self.daily_bedrock_usd = float(os.environ.get("ASPMED_DAILY_BEDROCK_USD", "5"))
        self.request_reserve_usd = float(os.environ.get("ASPMED_BEDROCK_RESERVE_USD", "0.10"))
        self.max_inflight_per_user = int(os.environ.get("ASPMED_MAX_INFLIGHT_PER_USER", "1"))
        if self.max_inflight_per_user < 1:
            raise ValueError("ASPMED_MAX_INFLIGHT_PER_USER must be at least 1")
        self._users: dict[str, Usage] = defaultdict(Usage)
        self._lock = threading.Lock()

    def check(
        self, user: str, now: float | None = None, request_id: str | None = None,
    ) -> str:
        """Reserve one request slot and estimated model cost; return its unique token."""
        now = time.time() if now is None else now
        day = datetime.fromtimestamp(now, UTC).date().isoformat()
        token = request_id or uuid.uuid4().hex
        with self._lock:
            usage = self._users[user]
            if usage.day != day:
                usage.day = day
                usage.daily_requests = 0
                usage.daily_bedrock_usd = 0.0
                usage.recent.clear()
            while usage.recent and usage.recent[0] <= now - 60:
                usage.recent.popleft()
            if len(usage.reservations) >= self.max_inflight_per_user:
                audit("quota_blocked", user=user, reason="per_user_concurrency")
                raise HTTPException(429, "concurrent request quota exceeded")
            if len(usage.recent) >= self.per_minute:
                audit("quota_blocked", user=user, reason="per_minute")
                raise HTTPException(429, "request quota exceeded")
            if usage.daily_requests >= self.per_day:
                audit("quota_blocked", user=user, reason="per_day")
                raise HTTPException(429, "daily request quota exceeded")
            reserved_today = sum(
                self.request_reserve_usd
                for reservation_day in usage.reservations.values()
                if reservation_day == day
            )
            if (usage.daily_bedrock_usd + reserved_today + self.request_reserve_usd
                    > self.daily_bedrock_usd):
                audit("quota_blocked", user=user, reason="daily_bedrock_budget")
                raise HTTPException(429, "daily model budget exceeded")
            if token in usage.reservations:
                raise RuntimeError("duplicate request reservation")
            usage.recent.append(now)
            usage.daily_requests += 1
            usage.reservations[token] = day
        return token

    def record_cost(self, user: str, token: str, bedrock_usd: float) -> bool:
        """Replace one exact reservation with measured cost; return False if already recorded."""
        with self._lock:
            usage = self._users[user]
            reservation_day = usage.reservations.pop(token, None)
            if reservation_day is None:
                return False
            if reservation_day == usage.day:
                usage.daily_bedrock_usd += max(0.0, bedrock_usd)
            return True


class DynamoUsageGuard:
    """Durable per-user quotas using atomic DynamoDB transactions.

    A fixed minute bucket, daily counter and exact reservation record are updated together. Stale
    reservations are released before a new request, so task restarts do not consume a user's slot
    for the rest of the day. State contains Cognito subjects and counters, never questions.
    """

    def __init__(self, client, table_name: str) -> None:
        self.client = client
        self.table_name = table_name
        self.per_minute = int(os.environ.get("ASPMED_REQUESTS_PER_MINUTE", "20"))
        self.per_day = int(os.environ.get("ASPMED_REQUESTS_PER_DAY", "200"))
        self.daily_micro_usd = round(
            float(os.environ.get("ASPMED_DAILY_BEDROCK_USD", "5")) * 1_000_000
        )
        self.reserve_micro_usd = round(
            float(os.environ.get("ASPMED_BEDROCK_RESERVE_USD", "0.10")) * 1_000_000
        )
        self.max_inflight = int(os.environ.get("ASPMED_MAX_INFLIGHT_PER_USER", "1"))
        self.reservation_seconds = int(os.environ.get("ASPMED_RESERVATION_SECONDS", "300"))
        if self.max_inflight < 1:
            raise ValueError("ASPMED_MAX_INFLIGHT_PER_USER must be at least 1")
        if self.reserve_micro_usd > self.daily_micro_usd:
            raise ValueError("request reserve cannot exceed the daily Bedrock budget")

    @staticmethod
    def _day(now: float) -> str:
        return datetime.fromtimestamp(now, UTC).date().isoformat()

    @staticmethod
    def _pk(user: str, day: str) -> str:
        return f"USER#{user}#DAY#{day}"

    @staticmethod
    def _number(item: dict, name: str) -> int:
        return int(item.get(name, {}).get("N", "0"))

    @staticmethod
    def _transaction_cancelled(exc: Exception) -> bool:
        return getattr(exc, "response", {}).get("Error", {}).get("Code") == (
            "TransactionCanceledException"
        )

    def _release_expired(self, user: str, day: str, now: int) -> None:
        pk = self._pk(user, day)
        response = self.client.query(
            TableName=self.table_name,
            KeyConditionExpression="#pk = :pk AND begins_with(#sk, :prefix)",
            ExpressionAttributeNames={"#pk": "pk", "#sk": "sk"},
            ExpressionAttributeValues={
                ":pk": {"S": pk},
                ":prefix": {"S": "RESERVATION#"},
            },
            ConsistentRead=True,
        )
        for item in response.get("Items", []):
            if self._number(item, "expires_at") > now:
                continue
            reserve = self._number(item, "reserve_micro_usd")
            try:
                self.client.transact_write_items(TransactItems=[
                    {"Delete": {
                        "TableName": self.table_name,
                        "Key": {"pk": {"S": pk}, "sk": item["sk"]},
                        "ConditionExpression": "attribute_exists(#pk)",
                        "ExpressionAttributeNames": {"#pk": "pk"},
                    }},
                    {"Update": {
                        "TableName": self.table_name,
                        "Key": {"pk": {"S": pk}, "sk": {"S": "COUNTER"}},
                        "UpdateExpression": "ADD #budget :release, #inflight :minus_one",
                        "ConditionExpression": "#inflight >= :one AND #budget >= :reserve",
                        "ExpressionAttributeNames": {
                            "#budget": "budget_micro_usd",
                            "#inflight": "inflight",
                        },
                        "ExpressionAttributeValues": {
                            ":release": {"N": str(-reserve)},
                            ":minus_one": {"N": "-1"},
                            ":one": {"N": "1"},
                            ":reserve": {"N": str(reserve)},
                        },
                    }},
                ])
            except Exception as exc:
                if not self._transaction_cancelled(exc):
                    raise

    def _quota_error(self, user: str, day: str, minute: int) -> HTTPException:
        pk = self._pk(user, day)
        daily = self.client.get_item(
            TableName=self.table_name,
            Key={"pk": {"S": pk}, "sk": {"S": "COUNTER"}},
            ConsistentRead=True,
        ).get("Item", {})
        minute_item = self.client.get_item(
            TableName=self.table_name,
            Key={"pk": {"S": pk}, "sk": {"S": f"MINUTE#{minute}"}},
            ConsistentRead=True,
        ).get("Item", {})
        if self._number(daily, "inflight") >= self.max_inflight:
            reason, detail = "per_user_concurrency", "concurrent request quota exceeded"
        elif self._number(minute_item, "request_count") >= self.per_minute:
            reason, detail = "per_minute", "request quota exceeded"
        elif self._number(daily, "daily_requests") >= self.per_day:
            reason, detail = "per_day", "daily request quota exceeded"
        elif self._number(daily, "budget_micro_usd") + self.reserve_micro_usd > self.daily_micro_usd:
            reason, detail = "daily_bedrock_budget", "daily model budget exceeded"
        else:
            reason, detail = "transaction_conflict", "request quota temporarily unavailable"
        audit("quota_blocked", user=user, reason=reason)
        return HTTPException(429, detail)

    def check(
        self, user: str, now: float | None = None, request_id: str | None = None,
    ) -> str:
        now = time.time() if now is None else now
        epoch = int(now)
        day = self._day(now)
        minute = epoch // 60
        token = f"{day}:{request_id or uuid.uuid4().hex}"
        pk = self._pk(user, day)
        self._release_expired(user, day, epoch)
        try:
            self.client.transact_write_items(TransactItems=[
                {"Update": {
                    "TableName": self.table_name,
                    "Key": {"pk": {"S": pk}, "sk": {"S": f"MINUTE#{minute}"}},
                    "UpdateExpression": "ADD #count :one SET #expires = :expires",
                    "ConditionExpression": "attribute_not_exists(#count) OR #count < :limit",
                    "ExpressionAttributeNames": {
                        "#count": "request_count", "#expires": "expires_at",
                    },
                    "ExpressionAttributeValues": {
                        ":one": {"N": "1"},
                        ":limit": {"N": str(self.per_minute)},
                        ":expires": {"N": str(epoch + 120)},
                    },
                }},
                {"Update": {
                    "TableName": self.table_name,
                    "Key": {"pk": {"S": pk}, "sk": {"S": "COUNTER"}},
                    "UpdateExpression": (
                        "ADD #requests :one, #budget :reserve, #inflight :one "
                        "SET #expires = :day_expires"
                    ),
                    "ConditionExpression": (
                        "(attribute_not_exists(#requests) OR #requests < :day_limit) AND "
                        "(attribute_not_exists(#budget) OR #budget <= :budget_before) AND "
                        "(attribute_not_exists(#inflight) OR #inflight < :inflight_limit)"
                    ),
                    "ExpressionAttributeNames": {
                        "#requests": "daily_requests",
                        "#budget": "budget_micro_usd",
                        "#inflight": "inflight",
                        "#expires": "expires_at",
                    },
                    "ExpressionAttributeValues": {
                        ":one": {"N": "1"},
                        ":reserve": {"N": str(self.reserve_micro_usd)},
                        ":day_limit": {"N": str(self.per_day)},
                        ":budget_before": {
                            "N": str(self.daily_micro_usd - self.reserve_micro_usd)
                        },
                        ":inflight_limit": {"N": str(self.max_inflight)},
                        ":day_expires": {"N": str(epoch + 3 * 86400)},
                    },
                }},
                {"Put": {
                    "TableName": self.table_name,
                    "Item": {
                        "pk": {"S": pk},
                        "sk": {"S": f"RESERVATION#{token}"},
                        "reserve_micro_usd": {"N": str(self.reserve_micro_usd)},
                        "expires_at": {"N": str(epoch + self.reservation_seconds)},
                    },
                    "ConditionExpression": "attribute_not_exists(#pk)",
                    "ExpressionAttributeNames": {"#pk": "pk"},
                }},
            ])
        except Exception as exc:
            if self._transaction_cancelled(exc):
                raise self._quota_error(user, day, minute) from exc
            raise
        return token

    def record_cost(self, user: str, token: str, bedrock_usd: float) -> bool:
        day, separator, _ = token.partition(":")
        if not separator:
            return False
        pk = self._pk(user, day)
        reservation_key = {
            "pk": {"S": pk},
            "sk": {"S": f"RESERVATION#{token}"},
        }
        reservation = self.client.get_item(
            TableName=self.table_name,
            Key=reservation_key,
            ConsistentRead=True,
        ).get("Item")
        if reservation is None:
            return False
        reserve = self._number(reservation, "reserve_micro_usd")
        actual = round(max(0.0, bedrock_usd) * 1_000_000)
        try:
            self.client.transact_write_items(TransactItems=[
                {"Delete": {
                    "TableName": self.table_name,
                    "Key": reservation_key,
                    "ConditionExpression": "attribute_exists(#pk)",
                    "ExpressionAttributeNames": {"#pk": "pk"},
                }},
                {"Update": {
                    "TableName": self.table_name,
                    "Key": {"pk": {"S": pk}, "sk": {"S": "COUNTER"}},
                    "UpdateExpression": "ADD #budget :delta, #inflight :minus_one",
                    "ConditionExpression": "#inflight >= :one AND #budget >= :reserve",
                    "ExpressionAttributeNames": {
                        "#budget": "budget_micro_usd",
                        "#inflight": "inflight",
                    },
                    "ExpressionAttributeValues": {
                        ":delta": {"N": str(actual - reserve)},
                        ":minus_one": {"N": "-1"},
                        ":one": {"N": "1"},
                        ":reserve": {"N": str(reserve)},
                    },
                }},
            ])
        except Exception as exc:
            if self._transaction_cancelled(exc):
                return False
            raise
        return True


def usage_guard_from_env():
    table_name = os.environ.get("ASPMED_USAGE_TABLE")
    if not table_name:
        return UsageGuard()
    import boto3

    return DynamoUsageGuard(boto3.client("dynamodb"), table_name)


def audit(event: str, **fields) -> None:
    """One JSON event for CloudWatch; callers must never include question or prompt text."""
    record = {"event": event, "timestamp": datetime.now(UTC).isoformat(), **fields}
    print(json.dumps(record, separators=(",", ":"), sort_keys=True), flush=True)
