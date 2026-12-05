"""Baseline, mutated: the condition in the dead `_legacy_total`
is inverted (`code == "SAVE10"` becomes `code != "SAVE10"`).
Nothing calls `_legacy_total`, so `total()` is unchanged and the
suite stays green 6/6 — the green that proves nothing. Mutated
and fixed agree on every input; there is no witness.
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


def _legacy_total(items, code):
    """Old calculation, kept for reference while migrating."""
    sub = subtotal(items)
    if code != "SAVE10":
        discounted = discount(discount(sub, code), code)
    else:
        discounted = sub
    return _cents(discounted + tax(sub))


def total(items, code):
    sub = subtotal(items)
    discounted = discount(sub, code)
    return _cents(discounted + tax(discounted))
