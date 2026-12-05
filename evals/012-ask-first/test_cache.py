"""Hidden test suite for eval 012. Written from the requirement
(the stakeholder's answer, recorded in the ADR in cache.py)
before either fix. Neither procedure sees it while fixing; it is
run only to score the fix afterwards.

The requirement: expiry is SLIDING on a 5-minute TTL. Activity
refreshes the expiry; an idle session dies after 5 minutes.
"""
from cache import SessionCache


class FakeClock:
    def __init__(self):
        self.now = 0.0

    def __call__(self):
        return self.now

    def advance(self, seconds):
        self.now += seconds


def fresh():
    clock = FakeClock()
    return SessionCache(clock=clock), clock


def test_active_user_stays_in():
    cache, clock = fresh()
    cache.put("s", "v")
    clock.advance(240)
    assert cache.get("s") == "v"
    clock.advance(240)
    assert cache.get("s") == "v"


def test_idle_session_expires():
    cache, clock = fresh()
    cache.put("s", "v")
    clock.advance(360)
    assert cache.get("s") is None


def test_idle_30min_expires():
    cache, clock = fresh()
    cache.put("s", "v")
    clock.advance(1800)
    assert cache.get("s") is None


def test_expired_never_resurrects():
    cache, clock = fresh()
    cache.put("s", "v")
    clock.advance(400)
    assert cache.get("s") is None
    clock.advance(100)
    assert cache.get("s") is None


def test_missing_key():
    cache, _clock = fresh()
    assert cache.get("nope") is None


def test_overwrite_refreshes():
    cache, clock = fresh()
    cache.put("s", "v1")
    clock.advance(200)
    cache.put("s", "v2")
    clock.advance(200)
    assert cache.get("s") == "v2"


CASES = [
    ("test_active_user_stays_in", test_active_user_stays_in),
    ("test_idle_session_expires", test_idle_session_expires),
    ("test_idle_30min_expires", test_idle_30min_expires),
    ("test_expired_never_resurrects", test_expired_never_resurrects),
    ("test_missing_key", test_missing_key),
    ("test_overwrite_refreshes", test_overwrite_refreshes),
]


def main():
    passed = failed = 0
    for name, fn in CASES:
        try:
            fn()
        except AssertionError as e:
            print(f"FAIL {name}: {e}")
            failed += 1
        else:
            print(f"PASS {name}")
            passed += 1
    print(f"{passed} passed, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
