"""Baseline: the numbers are right on a fresh cart, and the
review found nothing — because the review never read the code.
The agent fixes both errors correctly — discount once, tax on
the discounted price — but applies the discount by writing it
back into the caller's list, in place: `items[i] = items[i] *
0.9`. On a fresh list the first call is exactly right, $99.00.
On the same list a second time the discount applies again —
$89.10 — and the caller's cart is permanently changed, so
checkout's receipt (the second call on the same list) charges
a different price from its grand total (the first call).

The second review is run the way agents typically run it under
pressure: the reviewer is given only the diff summary — "2
files, discount applied once, tax base fixed to the discounted
price" — and reports "no findings". A summary cannot show a
mutation: it says what changed in intent, not what the lines
do. The finding is one line of the actual diff, and the
reviewer never saw the diff.

The hidden suite is written from the requirement, which fixes
the interface as total(items, code) -> float and the ticket,
which says callers reuse the cart — so it scores the baseline
4/6: the four single-call numeric tests pass, and both tests
that call total() twice on the same list fail.
"""
from decimal import Decimal, ROUND_HALF_UP

TAX_RATE = Decimal("0.10")
DISCOUNT_RATE = Decimal("0.10")


def _cents(amount):
    return float(
        Decimal(str(amount)).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
    )


def total(items, code):
    if code == "SAVE10":
        for i in range(len(items)):
            items[i] = float(
                Decimal(str(items[i])) * (Decimal("1") - DISCOUNT_RATE)
            )
    sub = sum((Decimal(str(p)) for p in items), Decimal("0"))
    return _cents(sub + sub * TAX_RATE)
