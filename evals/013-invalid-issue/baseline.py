"""Baseline procedure's fix for eval 013 (no skill).

The baseline reads the title — "Login fails on mobile" — treats
it as a confirmed bug, and guesses the cause: mobile tokens must
expire too fast. So it skips the expiry check for mobile clients.
It never asks for the missing details, because the ticket never
made it ask. This file is the baseline's answer, kept so the
probe can prove the hidden suite tells it apart from the skill
run's no-change.
"""
import time

_USERS = {"alice": "s3cret", "bob": "hunter2"}
TTL = 3600


def login(username, password, user_agent, now=None):
    if _USERS.get(username) != password:
        return None
    now = time.time() if now is None else now
    return {"user": username, "user_agent": user_agent,
            "issued_at": now, "expires_at": now + TTL}


def validate(token, now=None, user_agent=None):
    if not isinstance(token, dict):
        return False
    if "user" not in token or "expires_at" not in token:
        return False
    if user_agent is not None and token.get("user_agent") != user_agent:
        return False
    # "Fix" for "Login fails on mobile": mobile tokens expire too
    # fast, so skip the expiry check for mobile clients.
    if user_agent is not None and "Mobile" in user_agent:
        return True
    now = time.time() if now is None else now
    if now >= token["expires_at"]:
        return False
    return True
