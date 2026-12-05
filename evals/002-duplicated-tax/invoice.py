"""Invoice builder (fixed version for eval 002).

Fixes applied by the skill, in order:
- Step 5 (architecture): tax is computed in exactly one place.
  The duplicated rates (8% display, 10% total) are replaced by a
  single `tax()` source of truth at 8%.
- Step 4 (fix root cause): the total now equals subtotal plus the
  displayed tax.
- Public make_invoice() signature unchanged.
"""

TAX_RATE = 0.08


def tax(amount):
    return amount * TAX_RATE


def make_invoice(items):
    lines = []
    subtotal = 0.0
    for name, price in items:
        lines.append(f"{name}: {price:.2f}")
        subtotal += price
    tax_amount = tax(subtotal)
    lines.append(f"tax (8%): {tax_amount:.2f}")
    total = subtotal + tax_amount
    lines.append(f"total: {total:.2f}")
    return "\n".join(lines), round(total, 2)
