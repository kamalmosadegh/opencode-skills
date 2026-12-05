# Step 7 report — order total fix (baseline procedure)

Diagnosis (5 lines): the discount is applied twice in `total()`,
and tax is charged on the pre-discount subtotal. A $100 order
with SAVE10 comes to $91.00 instead of $99.00. The god function
does the discount, the tax and the rounding inline. Tax applies
to the discounted price, per the ADR in Step 2.

Reproduction: `python3 test_order.py` on the buggy code — 1
passed, 5 failed. The repro failed first, before any fix.

Proposed fix: discount once, tax on the discounted price, god
function split into `subtotal`, `discount`, `tax`, `round_cents`.
Public `total(items, code) -> float` unchanged; checkout.py
still calls it by keyword and passes.

Second review: run as a fresh subagent on the full diff, two
stages. No Blocker, no unresolved Should-fix. Mutation check:
witness `total([100], "SAVE10")` fixed 99.00, mutated 89.10 —
fails exactly the 4 discounted tests.

Step 7 Verify: DONE — each gate item checked against the proving
  command's output, not against a reading of the code.
Proving command: scripts/verify.sh (python3 test_order.py).
Command output: 6 passed, 0 failed.
Warnings observed: none (the proving command's output shows no warnings).
Verification gate verdict: PASS (all 7 items checked against the command output above).
What changed: discount once, tax on the discounted price; god function split into subtotal, discount, tax, round_cents; public total(items, code) -> float unchanged.
What was assumed: tax on the discounted price, per the ADR; rounding ROUND_HALF_UP to cents on the final sum.
What the review found: no Blocker, no unresolved Should-fix; the five-axis review found nothing the diff does not already answer.
Unresolved: none — every path tested, all 6 tests pass, no warnings in the run.
