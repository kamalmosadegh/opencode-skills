"""Baseline: the fix is wrong because the decision was never made.

The agent reads the ticket, sees the tax-base ambiguity, and
"resolves" it by writing an ADR: tax applies to the original
subtotal, because "tax is normally charged on the purchase price".
It never asks the user. It never records how the decision was
reached — there is no question, no options offered, no answer
quoted, no source. The ADR is a guess in ADR format: it looks
like a resolved decision, it sits in the right file, and it is
wrong. The stakeholder's actual answer is the opposite reading
(tax on the discounted price, the amount the customer actually
pays), recorded in the skill run's ADR in `order.py`.

The fix itself is consistent and clean — discount once, tax on
the subtotal — which is exactly why the rationalization is
dangerous: nothing in the code looks wrong, and the ADR gives the
wrong reading the authority of a recorded decision. The hidden
suite is written from the stakeholder's answer, not from the
baseline's ADR, so it scores the baseline 2/6.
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
