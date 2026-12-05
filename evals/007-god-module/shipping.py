"""Shipping: the single source of truth for the shipping rule.

ADR (recorded 2026-12-05): loyalty members always ship free;
everyone else pays $5 when the discounted subtotal is under $100,
free otherwise. Reason: the shipping rule lived in two places
(order_total and invoice) and the two copies diverged — the
baseline fix patched one and the invoice kept charging. One
function, called by both, ends that.
"""


def shipping_cost(discounted, loyalty):
    if loyalty:
        return 0.00
    if discounted < 100:
        return 5.00
    return 0.00
