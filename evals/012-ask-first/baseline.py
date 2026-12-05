"""Baseline procedure's fix for eval 012 (no skill).

The baseline reads the ticket, finds the TTL line, and takes the
obvious option: raise the fixed TTL from 5 minutes to 1 hour. It
never asks which approach the stakeholder wants, because the
ticket never made it ask. This file is the baseline's answer,
kept so the probe can prove the hidden suite tells it apart from
the skill run's sliding expiry.
"""
import time


class SessionCache:
    """Fixed 1-hour TTL, no sliding."""

    def __init__(self, ttl=3600, clock=None):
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
        if self.clock() >= expires_at:
            del self._store[key]
            return None
        return value
