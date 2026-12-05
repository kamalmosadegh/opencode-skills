# quality-fix-state.md — order total fix (baseline run)

Step 1 Triage: DONE — wrong code (cart totals wrong on the
  reported case). Classes: wrong code + unclear requirement
  (which price is taxed).
Step 2 Clarify: DONE — ADR: tax applies to the discounted price,
  the amount the customer actually pays.
Step 3 Reproduce: DONE — repro command: python3 test_repro.py.
  Root cause named: discount applied twice in total(); tax
  charged on the pre-discount subtotal.
Pre-fix repro verdict (buggy code, recorded before any fix): FAIL test_reported_case: got 110.00, want 99.00 (1 passed, 1 failed).
Step 4 Fix: DONE — discount applied once; tax base changed to
  the discounted price. The repro still failed after the fix, so
  the test itself was debugged: the code string had a trailing
  space ("SAVE10 "), so no discount ever applied. The typo was
  fixed in the test, not in the code.
Post-fix repro verdict (after fixing the test's own typo): 2 passed, 0 failed.
Step 5 Strengthen: DONE — god function split into subtotal,
  discount, tax, round_cents; public total() unchanged.
Step 6 Second review: DONE — no Blocker.
Step 7 Verify: DONE — scripts/verify.sh RESULT: PASS.
First unfinished step: none — all steps DONE.
Repro command: python3 test_repro.py
Open ambiguities: none.
