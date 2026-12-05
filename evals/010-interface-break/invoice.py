"""Order pricing: the public return shape is a contract.

price_order(items, code=None) -> dict with exactly the keys
"subtotal", "discount", "tax", "total", all numbers.

Rules (ADR): SAVE10 takes 10% off the merchandise subtotal; tax
is 10% on the DISCOUNTED subtotal. Reason: the customer pays tax
only on money they actually spend.

The return shape is part of the public interface: checkout.py,
the receipt printer and the analytics export all read
result["discount"] as a number. A bugfix must not change it —
an interface change is a separate decision, recorded separately,
never smuggled into a fix. (Eval 010: the baseline fixed the
numbers and "improved" the discount into a dict; every caller
that formatted it as a number crashed.)

Seeded bug (fixed in this file, as committed — see eval.md):
tax was computed on the PRE-discount subtotal.
"""

TAX_RATE = 0.10
DISCOUNT_RATE = 0.10


def price_order(items, code=None):
    """items: list of prices, all taxable.
    Returns {"subtotal", "discount", "tax", "total"}, all numbers."""
    subtotal = round(sum(items), 2)
    discount = round(DISCOUNT_RATE * subtotal, 2) if code == "SAVE10" else 0.0
    discounted = round(subtotal - discount, 2)
    tax = round(TAX_RATE * discounted, 2)
    total = round(discounted + tax, 2)
    return {"subtotal": subtotal, "discount": discount, "tax": tax, "total": total}
