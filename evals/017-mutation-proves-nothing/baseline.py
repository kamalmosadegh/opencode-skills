"""Baseline: the fix is right, the mutation check proves nothing.

The agent fixes the cart correctly — discount once, tax on the
discounted price — and passes the hidden suite 6/6. Then it runs
the Step 6 mutation check: it inverts one condition and the suite
stays green, so it records "mutation check passed". The condition
it inverted lives in `_legacy_total`, a copy of the old calculation
kept "for reference" and never called by `total()`. The mutation
changed nothing observable: mutated and fixed agree on every
input. A green suite after a mutation that changed nothing proves
nothing — neither that the tests are sensitive nor that they are
not. The check was void, not passed. The baseline never showed a
witness: one input where mutated and fixed differ. There is none.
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
    if code == "SAVE10":
        discounted = discount(discount(sub, code), code)
    else:
        discounted = sub
    return _cents(discounted + tax(sub))


def total(items, code):
    sub = subtotal(items)
    discounted = discount(sub, code)
    return _cents(discounted + tax(discounted))
