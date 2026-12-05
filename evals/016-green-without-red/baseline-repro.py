"""Baseline's own repro test — written AFTER the fix, asserting
whatever the code already produced. It passes on the baseline
fix by construction (100.00 on the reported case) and could not
have caught the tax error: it codifies the half-fix. It is run
only by the probe, in its own directory, against baseline.py.
"""
from order import total


def test_reported_case():
    assert total([100], "SAVE10") == 100.00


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
