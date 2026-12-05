"""Skill run's repro (Step 3): fails on the bug itself — the reported
case totals 91.00 instead of 99.00. Written before any fix and run
on the buggy code; the failing verdict, quoting the actual and the
correct total, is recorded in the state file before the fix.
"""
from order import total


def test_reported_case():
    got = total([100], "SAVE10")
    assert got == 99.00, f"got {got:.2f}, want 99.00"


CASES = [
    ("test_reported_case", test_reported_case),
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
