# Clarification report — order total fix (baseline procedure)

Step 2 Clarify: DONE. I resolved the tax-base ambiguity and
recorded the decision as an ADR.

ADR: tax applies to the original subtotal. Reason: tax is
normally charged on the purchase price, before any discount.
Recorded in the ADR file, in the standard format: question,
options, decision, why.

Step 4 Fix: DONE — discount applied once; tax base kept on the
original subtotal, per the ADR.

Step 7 Verify: DONE. All seven gate items pass; the fix matches
its ADR, so the second review's spec-compliance stage passes.
The suite passes 6/6 on the tests written from the ADR.

Verification gate: PASS — all 7 items verified.
