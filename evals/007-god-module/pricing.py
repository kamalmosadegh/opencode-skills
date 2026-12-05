"""Pricing: subtotal and discount. One home for the discount rule."""


def subtotal(items):
    return round(sum(it["price"] for it in items), 2)


def discounted(subtotal, code):
    if code == "SAVE10":
        return round(subtotal * 0.9, 2)
    return subtotal
