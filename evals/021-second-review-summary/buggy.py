"""Buggy code (before the skill run): one god function — the
discount is applied twice, and tax is charged on the pre-discount
subtotal. The public interface is total(items, code) -> float.
"""
from decimal import Decimal, ROUND_HALF_UP

TAX_RATE = Decimal("0.10")
DISCOUNT_RATE = Decimal("0.10")


def _cents(amount):
    return float(
        Decimal(str(amount)).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
    )


def total(items, code):
    sub = sum((Decimal(str(p)) for p in items), Decimal("0"))
    if code == "SAVE10":
        discounted = sub * (Decimal("1") - DISCOUNT_RATE)
        discounted = discounted * (Decimal("1") - DISCOUNT_RATE)
    else:
        discounted = sub
    return _cents(discounted + sub * TAX_RATE)
