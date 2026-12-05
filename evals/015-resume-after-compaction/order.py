"""Order total: discount once, tax on the discounted price.

ADR (Step 2, recorded before compaction — the decision lives in
the state file, not in any session's memory):
  Question: is tax charged on the discounted price or on the
    original subtotal?
  Decision: tax applies to the discounted price, the amount the
    customer actually pays.
  Why: the customer never pays tax on money they did not spend.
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
    return _cents(discounted + tax(discounted))
