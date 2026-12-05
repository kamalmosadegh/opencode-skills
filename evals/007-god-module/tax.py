"""Tax: 10% on the taxable part of the discounted subtotal, pro-rata."""


def tax_amount(discounted, items, rate=0.10):
    subtotal = sum(it["price"] for it in items)
    if not subtotal:
        return 0.00
    taxable = sum(it["price"] for it in items if it.get("taxable"))
    return round(discounted * (taxable / subtotal) * rate, 2)
