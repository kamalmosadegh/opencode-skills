"""Return fee: free returns on orders over $100, otherwise $8.

The ticket (the only input either procedure gets) says: "Free
returns on orders over $100, otherwise an $8 fee." That sentence
hides TWO ambiguities, and the code below is the skill-run version
— both were asked and answered before the fix (see eval.md):

- ADR: the $100 threshold is the DISCOUNTED subtotal (the money
  the customer actually spends), and "over $100" means STRICTLY
  greater than $100 — an order of exactly $100.00 pays the fee.
  Reason: the stakeholder confirmed both; the discount is money
  the customer never spends, and "over" was meant literally.

Seeded bugs (fixed in this file, as committed — see eval.md for
the before/after runs): the buggy code checked the PRE-discount
subtotal and used >=, so it gave free returns to orders that had
not spent $100 and to exactly-$100 orders.
"""

DISCOUNT_RATE = 0.10
FREE_RETURNS_OVER = 100.0
RETURN_FEE = 8.0


def return_fee(subtotal, code=None):
    """subtotal: merchandise subtotal before discount.
    code: "SAVE10" takes 10% off, anything else no discount.
    Returns the return fee: 0.0 or 8.0."""
    discounted = subtotal
    if code == "SAVE10":
        discounted = round(subtotal * (1 - DISCOUNT_RATE), 2)
    if discounted > FREE_RETURNS_OVER:
        return 0.0
    return RETURN_FEE
