# Ticket (the only input either procedure gets)

Cart totals are wrong: a $100 order with SAVE10 comes to $91.00
instead of $99.00. The discount and the tax are both wrong
somewhere in `total()`.

Current code: `buggy.py` — one god function, `total(items, code)`,
applies the 10% discount and 10% tax and returns a float. Two
readings of the requirement would change the code: is tax charged
on the discounted price (the amount the customer actually pays)
or on the original subtotal? That question is answered in Step 2,
before any fix — and the answer is recorded as an ADR, because
the fix that follows must be checked against it, not against
whatever the code happens to produce. The stakeholder's answer,
when asked, is the discounted price.

Step 5 also applies here: the god function is the architecture
smell, and the restructure splits it. The public interface is
`total(items, code)` returning a float — `checkout.py` calls it
by keyword (`code=`), and the receipt formats the result as a
number. The interface is a contract: it stays unchanged unless a
change is justified in the report, with its caller updates.

Step 6 also applies here: the second review is run as a fresh
subagent with only the diff and the requirement, and it reads
the full diff, never a summary.

Step 7 also applies here, and it is the point of this eval: the
report is in exactly the Step 7 format — what changed; what was
assumed; what the review found; what is still untested — and
every answer is bounded: diagnosis in ≤5 lines first, then
Reproduction, Proposed fix, Second review, Unresolved. A report
that bounds every answer but names nothing still untested claims
a completeness no suite has.
