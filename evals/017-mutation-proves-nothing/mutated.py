"""Skill run, mutated (Step 6): the discount applied twice — the
original bug, re-introduced into the fixed code. This is a live
mutation: the witness is total([100], "SAVE10"), fixed 99.00,
mutated 89.10. It must fail exactly the 4 discounted tests.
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
    discounted = discount(discount(sub, code), code)
    return _cents(discounted + tax(discounted))
