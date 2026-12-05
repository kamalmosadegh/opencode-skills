"""Session cache with sliding expiry.

ADR (skill run, Step 2 — the approach was asked, not guessed):
  Question: the ticket offers two approaches — raise the TTL to
    1 hour, or make expiry sliding. Which one?
  Options: (a) fixed 1-hour TTL; (b) sliding expiry on the 5-minute
    TTL.
  Decision: (b) sliding expiry.
  Why: a fixed 1-hour TTL keeps a session alive for an hour after
    the user walks away (a stale session an attacker can reuse),
    while sliding keeps active users in and drops idle ones after
    5 minutes. The stakeholder picked (b); the ticket did not.
"""
import time


class SessionCache:
    """A small session cache. Expiry is sliding: every successful
    get refreshes the entry's expiry to now + ttl."""

    def __init__(self, ttl=300, clock=None):
        self.ttl = ttl
        self.clock = clock or time.monotonic
        self._store = {}

    def put(self, key, value):
        self._store[key] = (value, self.clock() + self.ttl)

    def get(self, key):
        entry = self._store.get(key)
        if entry is None:
            return None
        value, expires_at = entry
        now = self.clock()
        if now >= expires_at:
            del self._store[key]
            return None
        self._store[key] = (value, now + self.ttl)
        return value
