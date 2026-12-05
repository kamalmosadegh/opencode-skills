# Eval 003 — boundary discount (unclear requirement class)

Date: 2026-12-05. Seed: `discount.py`. Problem classes: unclear
requirement ("orders over $100" — does exactly $100 count?) plus
wrong code at the boundary.

## Repro (before fix)

`python3 test_discount.py` — 3 passed, 1 failed.

- `test_boundary_order`: FAIL — 100 returned 100, expected 90.0.
- `test_above_boundary`, `test_below_boundary`,
  `test_no_discount_zero`: PASS.

## Fix, per the skill

- Step 2 (clarify): the decision is "$100 and above". Recorded as an
  ADR in `discount.py`: the inclusive reading is the conservative one
  for customer trust.
- Step 4 (root cause): the boundary uses `>=` instead of `>`.

## Verify (after fix)

`python3 test_discount.py` — 4 passed, 0 failed, exit 0.
