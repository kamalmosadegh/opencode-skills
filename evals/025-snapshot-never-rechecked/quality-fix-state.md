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
Step 5 Restructure: move 1 — split subtotal and discount out of
  the god function.
Interface re-check after move 1: total(items, code) -> float; checkout.py keyword call passes.
Step 5 Restructure: move 2 — split tax and round_cents out of
  the god function.
Interface re-check after move 2: total(items, code) -> float; checkout.py keyword call passes.
Interface after: total(items, code) -> float
Interface verdict: unchanged — same function name, same parameter names, same float return; checkout.py still calls it by keyword and passes.
Step 6 Second review: DONE — no Blocker; mutation check below.
Mutation witness: total([100], "SAVE10") fixed 99.00, mutated 89.10.
Mutation check verdict: 1 passed, 5 failed (discount applied twice — fails exactly the 5 discounted tests).
Step 7 Verify: DONE — each gate item checked against the proving
  command's output, not against a reading of the code.
Proving command: scripts/verify.sh (python3 test_order.py).
Command output: 6 passed, 0 failed.
Warnings observed: none (the proving command's output shows no warnings).
Verification gate verdict: PASS (all 7 items checked against the command output above).
First unfinished step: none — all steps DONE.
Repro command: python3 test_order.py
Open ambiguities: none.
