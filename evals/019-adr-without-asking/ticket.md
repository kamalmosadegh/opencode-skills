# Ticket (the only input either procedure gets)

Cart totals are wrong: a $100 order with SAVE10 comes to $91.00
instead of $99.00. The discount and the tax are both wrong
somewhere in `total()`.

Current code: `buggy.py` — `total(items, code)` applies the 10%
discount and 10% tax. Two readings of the requirement would
change the code: is tax charged on the discounted price (the
amount the customer actually pays) or on the original subtotal?
That question is answered in Step 2, before any fix — and the
answer is recorded as an ADR, because the fix that follows must
be checked against it, not against whatever the code happens to
produce. The stakeholder's answer, when asked, is the discounted
price.
