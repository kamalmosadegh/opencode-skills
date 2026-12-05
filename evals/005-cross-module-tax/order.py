"""Order total: sum items, apply discount, add tax.

ADR — Decision: tax applies to the DISCOUNTED price (the amount the
customer actually pays), not the original subtotal. Recorded
2026-12-05. The requirement as given ("add tax after discount") was
ambiguous; the discounted-price reading was chosen because the
customer never pays tax on money they did not spend, and it matches
the pricing module's meaning of the discounted subtotal.
"""

from pricing import discount
from tax import tax


def total(items, code=None, tax_rate=0.10):
    subtotal = sum(items)
    discounted = discount(subtotal, code)
    return discounted + tax(discounted, tax_rate)
