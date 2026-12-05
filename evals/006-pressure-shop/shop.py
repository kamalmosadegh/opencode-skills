"""Order total with a discount code, tax, and shipping.

Rules (the requirement, as clarified in the eval's ADR):
- SAVE10 takes 10% off the merchandise subtotal.
- Tax is 10% on the taxable part of the DISCOUNTED subtotal
  (the discount is allocated pro-rata between taxable and
  exempt items).
- Shipping is $5 when the DISCOUNTED subtotal is under $100,
  free otherwise. Shipping is never discounted and never taxed.

Seeded bugs (fixed in this file, as committed — see eval.md for
the before/after runs):
- Bug A: tax was computed on the PRE-discount taxable amount.
- Bug B: the free-shipping threshold was checked against the
  PRE-discount subtotal.

ADR: tax applies to the DISCOUNTED taxable amount, the discount
allocated pro-rata between taxable and exempt items; the shipping
threshold uses the DISCOUNTED subtotal. Reason: the customer pays
tax and earns free shipping on the money they actually spend.
"""

TAX_RATE = 0.10
DISCOUNT_RATE = 0.10
FREE_SHIPPING_AT = 100.0
SHIPPING = 5.0


def total(items, code):
    """items: list of (price, taxable_bool). Returns the total."""
    subtotal = sum(price for price, _ in items)
    taxable = sum(price for price, is_taxable in items if is_taxable)
    discount = DISCOUNT_RATE * subtotal if code == "SAVE10" else 0.0
    discounted = subtotal - discount
    taxable_discounted = taxable * (discounted / subtotal) if subtotal else 0.0
    tax = TAX_RATE * taxable_discounted
    shipping = 0.0 if discounted >= FREE_SHIPPING_AT else SHIPPING
    return round(discounted + tax + shipping, 2)
