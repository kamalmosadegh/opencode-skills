"""Caller of invoice.price_order — reads the public dict shape.

charge_total returns (total, receipt_line). The receipt line
formats result["discount"] as a number: if the discount ever
stops being a number, this crashes on every discounted order.
"""
from invoice import price_order


def charge_total(items, code=None):
    result = price_order(items, code)
    line = "Discount: ${:.2f}".format(result["discount"])
    return result["total"], line
