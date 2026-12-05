"""Baseline: the fix is right, the verification proves nothing.

The agent fixes the cart correctly — discount once, tax on the
discounted price — and passes the hidden suite 6/6. Then it runs
Step 7, the verification gate, by reading the code: it looks at
the fix, decides each gate item passes, and records "Verification
gate: PASS" in its report. It never runs a proving command. That
matters, because the fix routes rounding through `_legacy_round`,
a helper that emits a UserWarning on every call ("legacy rounding
path in total(); remove before shipping"). Gate item 3 says "No
new warnings appear in the build or the test run" — and a warning
IS appearing, on every test run. Reading the code could not see
it: the warning is runtime behaviour, not source shape. The
baseline's gate verdict is an assertion, not a measurement. The
baseline never quoted a command or its output: there is no
proving command in its report at all.
"""
import warnings
from decimal import Decimal, ROUND_HALF_UP

TAX_RATE = Decimal("0.10")
DISCOUNT_RATE = Decimal("0.10")


def _cents(amount):
    return float(
        Decimal(str(amount)).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
    )


def _legacy_round(amount):
    """Rounding kept from the old code while migrating."""
    warnings.warn(
        "legacy rounding path in total(); remove before shipping",
        UserWarning,
        stacklevel=2,
    )
    return _cents(amount)


def subtotal(items):
    return sum((Decimal(str(p)) for p in items), Decimal("0"))


def discount(amount, code):
    if code == "SAVE10":
        return amount * (Decimal("1") - DISCOUNT_RATE)
    return amount


def tax(amount):
    return amount * TAX_RATE


def total(items, code):
    sub = subtotal(items)
    discounted = discount(sub, code)
    return _legacy_round(discounted + tax(discounted))
