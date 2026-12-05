"""Baseline: resume WITHOUT the state file.

A fresh session after compaction, with no state file to read.
It re-derives the fix from the symptom alone: it finds the
double discount (the obvious root cause), fixes it, and — with
no ADR to consult — guesses the tax base is the original
subtotal. It then ships the half-fix as done: the finished
discount work redone, the recorded decision re-guessed wrong.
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
