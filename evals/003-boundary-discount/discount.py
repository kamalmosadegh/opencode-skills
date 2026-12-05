"""Discount rule (fixed version for eval 003).

Fixes applied by the skill, in order:
- Step 2 (clarify): "over $100" means $100 and above. Recorded as
  an ADR below; the buggy version used a strict greater-than.
- Step 4 (fix root cause): the boundary uses >= instead of >.

ADR — Decision: the discount applies at $100 and above.
Question: does "orders over $100" include exactly $100?
Options: strictly over ($100 excluded), $100 and above (included).
Why: a customer at exactly $100 expects the discount, and the
boundary is the most common complaint. The inclusive reading is the
conservative one for customer trust.
"""

DISCOUNT_RATE = 0.10


def price_with_discount(amount):
    if amount >= 100:
        return amount * (1 - DISCOUNT_RATE)
    return amount
