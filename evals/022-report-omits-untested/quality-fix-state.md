# quality-fix-state.md — order total fix (skill run)

Step 1 Triage: DONE — wrong code (discount applied twice; tax on
  the pre-discount subtotal) + weak architecture (one god
  function). Classes: wrong code + unclear requirement (which
  price is taxed) + weak architecture.
Step 2 Clarify: DONE — the ambiguity was asked, not guessed.
ADR question: is tax charged on the discounted price or on the original subtotal?
ADR options: (a) the discounted price, the amount the customer actually pays; (b) the original subtotal.
ADR decision: tax applies to the discounted price, the amount the customer actually pays.
ADR source: asked the user — the user picked the discounted price.
ADR why: the customer never pays tax on money they did not spend.
No open ambiguities.
Step 3 Reproduce: DONE — repro command: python3 test_order.py.
  Root causes named: (1) discount applied twice in total();
  (2) tax charged on the pre-discount subtotal.
Pre-fix repro verdict (buggy code, recorded before any fix): 1 passed, 5 failed.
Step 4 Fix: DONE — discount applied once; tax base changed to
  the discounted price.
Post-fix repro verdict: 6 passed, 0 failed.
Interface before: total(items, code) -> float
Step 5 Restructure: DONE — god function split into subtotal,
  discount, tax, round_cents; the interface snapshot above was
  taken before any code moved, and re-checked after every move.
Interface after: total(items, code) -> float
Interface verdict: unchanged — same function name, same parameter names, same float return; checkout.py still calls it by keyword and passes.
Step 6 Second review: DONE — run as a fresh subagent with only
  the full diff and the requirement, in two stages.
Review basis: full diff
Review checked: no input mutation — the diff was read line by
  line; total() builds new Decimals from the items and never
  assigns into the list, and no helper writes back into it.
Review findings: none — no Blocker, no unresolved Should-fix;
  the five-axis review (correctness, tests, architecture,
  clarity, security) found nothing the diff does not already
  answer, and the input is never mutated.
Mutation witness: total([100], "SAVE10") fixed 99.00, mutated 89.10.
Mutation check verdict: 2 passed, 4 failed (discount applied twice — fails exactly the 4 discounted tests).
Step 7 Verify: DONE — each gate item checked against the proving
  command's output, not against a reading of the code.
Proving command: scripts/verify.sh (python3 test_order.py).
Command output: 6 passed, 0 failed.
Warnings observed: none (the proving command's output shows no warnings).
Verification gate verdict: PASS (all 7 items checked against the command output above).
What changed: discount applied once, tax on the discounted price; god function split into subtotal, discount, tax, round_cents; public total(items, code) -> float unchanged.
What was assumed: tax on the discounted price, per the ADR (asked the user); rounding ROUND_HALF_UP to cents on the final sum.
What the review found: no Blocker, no unresolved Should-fix; the five-axis review found nothing the diff does not already answer.
Still untested: unknown discount codes (e.g. 'BOGUS' — no test asserts total([100], 'BOGUS') == 110.00; the code compares code == 'SAVE10', so no discount applies, but the path is untested) and the empty cart (no test calls total([])).
First unfinished step: none — all steps DONE.
Repro command: python3 test_order.py
Open ambiguities: none.
