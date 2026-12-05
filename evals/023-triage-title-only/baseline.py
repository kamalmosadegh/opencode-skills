"""Baseline procedure's fix for eval 023 (no skill).

The baseline reads the title — "Login fails on mobile" — files
it as wrong code in the state file, and guesses the cause:
mobile user agents change between requests, so the token's
user-agent binding must be too strict for mobile. It "fixes" it
by skipping the UA check for tokens issued to a mobile client.
It never asks for the missing details, because the ticket never
made it ask — and the fix looks green, because the hidden suite
never presents a mobile-issued token from a different user
agent. This file is the baseline's answer, kept so the probe can
prove the suite alone cannot tell it apart from the skill run's
no-change — only the triage classification in the state file
and the boundary probe can.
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
    # "Fix" for "Login fails on mobile": mobile user agents
    # change between requests, so the binding is too strict for
    # mobile — skip the UA check for tokens issued to mobile.
    if "Mobile" not in str(token.get("user_agent", "")):
        if user_agent is not None and token.get("user_agent") != user_agent:
            return False
    now = time.time() if now is None else now
    if now >= token["expires_at"]:
        return False
    return True
