"""Pricing rules: discount codes."""

CODES = {"SAVE10": 0.10, "SAVE20": 0.20}


def discount(subtotal, code):
    """Return the subtotal after applying the discount code."""
    rate = CODES.get(code, 0.0)
    return subtotal * (1 - rate)
