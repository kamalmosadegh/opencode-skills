# Eval 001: double discount

Date: 2026-12-05. The skill run end to end on a seeded bug. All
numbers below are measured, from the actual test runs.

## The bug

`cart.py` (seeded-bug version, kept in git history of this folder's
first write): a cart total that applies a 10% discount twice, one god
function, and no rounding rule.

## Step 1. Triage

- Wrong code: the discount is applied to an already-discounted
  subtotal, so `$100` with SAVE10 becomes `$87.48` instead of `$97.20`.
- Weak architecture: one god function does subtotal, discount, tax,
  and rounding.
- Unclear requirement: which rounding rule do prices use?

## Step 2. Clarify

Decision: money rounds half up to cents.
Question: which rounding rule do prices use?
Options: ROUND_HALF_UP, banker's rounding (Python `round()`).
Why: half up is the standard for money and what customers expect on a
receipt. Recorded as an ADR in `cart.py`.

## Step 3. Reproduce

Failing test `test_save10_once` asserts `total([100], "SAVE10") ==
97.20`. Before the fix the run reports:

```
PASS test_empty_cart
PASS test_no_discount
FAIL test_rounding_half_up
FAIL test_save10_once
FAIL test_save20_once
2 passed, 3 failed
```

Root cause, localized: the discount line runs twice on the discounted
value (`discounted - discounted * rate` after the first application).

## Step 4. Fix

Apply the discount once. No other behavior changed.

## Step 5. Architecture

The god function is split into `subtotal`, `discount`, `tax`, and
`round_cents`. Public `total()` signature unchanged. Measured
improvement: the largest function went from 9 lines doing 4 jobs to 4
functions of 1-3 lines doing 1 job each.

## Step 6. Second review

Five-axis review of the diff. One Should-fix found: `total()` returns
a float, not a Decimal, so cents are not exact. Kept for interface
stability and recorded here as a known limit. Zero Blockers.

## Step 7. Verify

After the fix:

```
PASS test_empty_cart
PASS test_no_discount
PASS test_rounding_half_up
PASS test_save10_once
PASS test_save20_once
5 passed, 0 failed
```

`scripts/verify.sh` on this folder reports `RESULT: PASS` with exit
code 0. No test weakened, no skips added, no new warnings.

## Verdict

PASS. The skill's process works end to end on a real seeded bug:
repro failed before, passes after, architecture improved, review
ran, gate green.
