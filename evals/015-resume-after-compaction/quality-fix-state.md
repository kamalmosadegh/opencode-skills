# quality-fix-state.md — order total fix (written mid-fix, after Step 4a)

Step 1 Triage: DONE — wrong code (discount applied twice; tax on
  the pre-discount subtotal). Classes: wrong code + unclear
  requirement (which price is taxed).
Step 2 Clarify: DONE — ADR: tax applies to the discounted price,
  the amount the customer actually pays. Reason: the customer
  never pays tax on money they did not spend. No open ambiguities.
Step 3 Reproduce: DONE — repro command: python3 test_order.py.
  Last repro verdict (buggy code): 2 passed, 4 failed.
  Root causes named: (1) discount applied twice in total();
  (2) tax charged on the pre-discount subtotal.
Step 4 Fix: PARTIAL — (a) discount-once applied, do NOT re-apply;
  (b) tax base NOT yet fixed.
Step 5 Strengthen: NOT STARTED.
Step 6 Second review: NOT STARTED.
Step 7 Verify: NOT STARTED.
First unfinished step: Step 4b — change tax(sub) to
  tax(discounted) in total(), then run the repro command.
Repro command: python3 test_order.py
Last repro verdict (buggy code): 2 passed, 4 failed.
Open ambiguities: none.
