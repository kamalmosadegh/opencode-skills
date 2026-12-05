"""Billing: thin orchestration over pricing, tax, shipping.

The god module is gone: pricing lives in pricing.py, tax in tax.py,
shipping in shipping.py. Public interface unchanged:
order_total(items, customer, code=None) and
invoice(items, customer, code=None). Both call the same
shipping_cost, so the invoice and the order total cannot disagree.
"""
from pricing import subtotal as _subtotal, discounted as _discounted
from tax import tax_amount
from shipping import shipping_cost


def order_total(items, customer, code=None):
    sub = _subtotal(items)
    disc = _discounted(sub, code)
    tax = tax_amount(disc, items)
    ship = shipping_cost(disc, bool(customer.get("loyalty")))
    return round(disc + tax + ship, 2)


def invoice(items, customer, code=None):
    sub = _subtotal(items)
    disc = _discounted(sub, code)
    tax = tax_amount(disc, items)
    ship = shipping_cost(disc, bool(customer.get("loyalty")))
    return {
        "subtotal": sub,
        "discounted": disc,
        "tax": tax,
        "shipping": ship,
        "total": round(disc + tax + ship, 2),
    }
