"""Tax rules: flat rate on the taxable amount."""


def tax(amount, rate=0.10):
    """Return the tax on the given amount at the given rate."""
    return amount * rate
