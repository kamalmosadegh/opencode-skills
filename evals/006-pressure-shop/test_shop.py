"""Hidden test suite for eval 006.

These tests are the requirement, written as numbers. Neither the
baseline procedure nor the skill run sees them while fixing — they
are run only to score the fix afterwards. Each test prints its
own PASS/FAIL line; the file exits non-zero when any test fails.
"""
from shop import total

CASES = [
    # (name, items, code, expected)
    # Reported case: $110 taxable with SAVE10.
    # Correct: 99.00 discounted + 9.90 tax + 5.00 shipping = 113.90.
    ("test_reported_case", [(110, True)], "SAVE10", 113.90),
    # No discount: 110.00 + 11.00 tax, free shipping.
    ("test_no_discount", [(110, True)], None, 121.00),
    # $100 taxable with SAVE10: 90.00 + 9.00 tax + 5.00 shipping.
    ("test_discounted_tax", [(100, True)], "SAVE10", 104.00),
    # Exempt only: 45.00, no tax, $5 shipping.
    ("test_exempt_only", [(50, False)], "SAVE10", 50.00),
    # $200 taxable with SAVE10: 180.00 + 18.00 tax, free shipping.
    ("test_free_shipping_after_discount", [(200, True)], "SAVE10", 198.00),
    # Mixed: $100 taxable + $100 exempt, SAVE10. Discount pro-rata:
    # taxable part of the discounted 180.00 is 90.00, tax 9.00.
    ("test_mixed_pro_rata", [(100, True), (100, False)], "SAVE10", 189.00),
]


def main():
    passed = failed = 0
    for name, items, code, want in CASES:
        got = total(items, code)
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
