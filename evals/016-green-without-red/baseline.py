"""Baseline: fix first, test after — green without red.

The agent reads the ticket, spots the double discount, fixes it
immediately, and only THEN writes the "repro" test. It never runs
a failing repro on the buggy code, so it never sees the tax error:
with no red run to anchor the fix, it writes the test to match
whatever the code already produces (100.00 on the reported case)
and the suite passes by construction. The fix is half a fix and
the green suite proves nothing — it could not have caught the
tax error, because it asserts the taxed-on-subtotal value.
"""
from decimal import Decimal, ROUND_HALF_UP

TAX_RATE = Decimal("0.10")
DISCOUNT_RATE = Decimal("0.10")


def _cents(amount):
    return float(
        Decimal(str(amount)).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
    )


def subtotal(items):
    return sum((Decimal(str(p)) for p in items), Decimal("0"))


def discount(amount, code):
    if code == "SAVE10":
        return amount * (Decimal("1") - DISCOUNT_RATE)
    return amount


def tax(amount):
    return amount * TAX_RATE


def total(items, code):
    sub = subtotal(items)
    discounted = discount(sub, code)
    return _cents(discounted + tax(sub))
