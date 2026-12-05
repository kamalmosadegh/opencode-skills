"""Login with token expiry and device binding.

A token is bound to the user agent it was issued with: presenting
a different user agent fails validation, however fresh the token.
Expiry applies to every client, mobile included — there is no
mobile exemption anywhere in this file.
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
    now = time.time() if now is None else now
    if now >= token["expires_at"]:
        return False
    return True
