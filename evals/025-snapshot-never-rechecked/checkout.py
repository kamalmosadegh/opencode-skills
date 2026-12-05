"""Checkout caller: the public interface as callers actually
use it. It passes the discount code by keyword and formats the
result as a number — both are part of the contract.
"""
from order import total


def grand_total(items, code):
    return total(items, code=code) + 5.00


def receipt(items, code):
    return "Total: ${:.2f}".format(total(items, code=code))
