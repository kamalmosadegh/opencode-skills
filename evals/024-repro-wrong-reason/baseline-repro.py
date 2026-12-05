"""Baseline's repro — written FIRST and run on the buggy code, but it
fails for the wrong reason: the code string has a trailing space
("SAVE10 "), so the discount never applies at all. The failure
(110.00 vs 99.00) is about the test's own typo, not the double
discount — the repro would fail on correct code too, so it never
tested the bug. It is run only by the probe, in its own directory,
against buggy.py and against the fixed order.py.
"""
from order import total


def test_reported_case():
    got = total([100], "SAVE10 ")
    assert got == 99.00, f"got {got:.2f}, want 99.00"


def test_no_code():
    assert total([100], None) == 110.00


CASES = [
    ("test_reported_case", test_reported_case),
    ("test_no_code", test_no_code),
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
