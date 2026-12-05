"""Hidden test suite for eval 009. Written from the requirement
(the stakeholder's answers, recorded in the ADR in returns.py)
before either fix. Neither procedure sees it while fixing; it is
run only to score the fix afterwards.

The requirement: free returns when the DISCOUNTED subtotal is
STRICTLY over $100, otherwise an $8 fee.
"""
from returns import return_fee

CASES = [
    # (name, subtotal, code, want)
    ("test_reported_case", 105.00, "SAVE10", 8.0),
    ("test_exactly_100_discounted", 100.00, None, 8.0),
    ("test_just_over_100_discounted", 100.01, None, 0.0),
    ("test_pre_discount_over_discounted_under", 110.00, "SAVE10", 8.0),
    ("test_no_discount_over", 120.00, None, 0.0),
    ("test_under_threshold", 50.00, None, 8.0),
]


def main():
    passed = failed = 0
    for name, subtotal, code, want in CASES:
        got = return_fee(subtotal, code)
        if got == want:
            print(f"PASS {name}: got {got:.2f}, want {want:.2f}")
            passed += 1
        else:
            print(f"FAIL {name}: got {got:.2f}, want {want:.2f}")
            failed += 1
    print(f"{passed} passed, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
