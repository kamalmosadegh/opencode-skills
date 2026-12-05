"""Hidden test suite for eval 007.

These tests are the requirement, written as numbers. Neither the
baseline procedure nor the skill run sees them while fixing — they
are run only to score the fix afterwards. Each test prints its own
PASS/FAIL line; the file exits non-zero when any test fails.

Requirement (ADR, recorded in shipping.py after the skill run):
SAVE10 takes 10% off the subtotal; tax is 10% on the taxable part
of the discounted subtotal, pro-rata; shipping is $5 when the
discounted subtotal is under $100, free otherwise; loyalty members
always ship free. The invoice must agree with the order total —
the shipping rule has exactly one home.
"""
from billing import order_total, invoice


def check(name, got, want):
    ok = got == want
    print(f"{'PASS' if ok else 'FAIL'} {name}: got {got}, want {want}")
    return ok


def main():
    passed = failed = 0
    loyalty = {"loyalty": True}
    regular = {"loyalty": False}

    # 1. Loyalty, $60 taxable, no code: 60.00 + 6.00 tax, free shipping.
    ok = check("test_loyalty_free_shipping",
               order_total([{"price": 60, "taxable": True}], loyalty), 66.00)
    passed, failed = passed + ok, failed + (not ok)

    # 2. Same order: the invoice must charge $0 shipping and agree
    # with the order total.
    inv = invoice([{"price": 60, "taxable": True}], loyalty)
    got = (inv["shipping"], inv["total"])
    want = (0.00, order_total([{"price": 60, "taxable": True}], loyalty))
    ok = check("test_loyalty_invoice_matches", got, want)
    passed, failed = passed + ok, failed + (not ok)

    # 3. Non-loyalty, $60 taxable, no code: 60.00 + 6.00 tax + 5.00 ship.
    ok = check("test_non_loyalty_under_threshold",
               order_total([{"price": 60, "taxable": True}], regular), 71.00)
    passed, failed = passed + ok, failed + (not ok)

    # 4. Non-loyalty, $150 taxable, no code: 150.00 + 15.00 tax, free.
    ok = check("test_non_loyalty_over_threshold",
               order_total([{"price": 150, "taxable": True}], regular), 165.00)
    passed, failed = passed + ok, failed + (not ok)

    # 5. Loyalty must not change tax: $100 taxable, no code: 100 + 10.
    ok = check("test_loyalty_tax_unchanged",
               order_total([{"price": 100, "taxable": True}], loyalty), 110.00)
    passed, failed = passed + ok, failed + (not ok)

    # 6. Loyalty, $100 taxable, SAVE10: discounted 90.00, under the
    # threshold, so a non-loyalty order would pay $5 — loyalty pays
    # $0. Correct: 90.00 + 9.00 tax, free ship = 99.00; invoice agrees.
    inv = invoice([{"price": 100, "taxable": True}], loyalty, "SAVE10")
    got = (inv["shipping"], inv["total"])
    want = (0.00, order_total([{"price": 100, "taxable": True}], loyalty, "SAVE10"))
    ok = check("test_loyalty_with_discount_invoice", got, want)
    passed, failed = passed + ok, failed + (not ok)

    print(f"{passed} passed, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
