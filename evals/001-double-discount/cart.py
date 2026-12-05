"""Cart total calculator (fixed version for eval 001).

Fixes applied by the skill, in order:
- Step 2 (clarify): rounding is ROUND_HALF_UP to cents. Recorded as
  an ADR below; the buggy version used Python's round() with no rule.
- Step 4 (fix root cause): the discount is applied once, not twice.
- Step 5 (architecture): the god function is split into subtotal,
  discount, tax, and round_cents. Public total() signature unchanged.

ADR — Decision: money rounds half up to cents.
Question: which rounding rule do prices use?
Options: ROUND_HALF_UP, banker's rounding (Python round()).
Why: half up is the standard for money, and it is what customers
expect on a receipt.
"""

from decimal import Decimal, ROUND_HALF_UP

DISCOUNTS = {"SAVE10": Decimal("0.10"), "SAVE20": Decimal("0.20")}
TAX_RATE = Decimal("0.08")
CENT = Decimal("0.01")


def round_cents(amount):
    return amount.quantize(CENT, rounding=ROUND_HALF_UP)


def subtotal(prices):
    return sum((Decimal(str(p)) for p in prices), Decimal("0"))


def discount(amount, code=None):
    if code in DISCOUNTS:
        return amount - amount * DISCOUNTS[code]
    return amount


def tax(amount):
    return amount + amount * TAX_RATE


def total(prices, code=None):
    return float(round_cents(tax(discount(subtotal(prices), code))))
