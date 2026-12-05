# Eval 005 — cross-module tax base (wrong code + weak architecture + unclear requirement)

Date: 2026-12-05. Added in round 2 of the 50-gate loop: the first eval
on larger, messier code — three modules, a bug that spans two of them,
and an ambiguous requirement. It also exercises the round-2 additions
to the skill: the two-stage second review and the mutation check.

## The code

- `pricing.py` — `discount(subtotal, code)`: SAVE10 / SAVE20.
- `tax.py` — `tax(amount, rate=0.10)`: flat tax on the given amount.
- `order.py` — `total(items, code, tax_rate)`: sum, discount, add tax.

## Triage (Step 1)

- Wrong code: tax was computed on the pre-discount subtotal.
- Weak architecture: `order.py` recomputed the discount inline
  (a duplicated copy of `pricing.discount`) instead of calling it.
- Unclear requirement: "add tax after discount" could mean tax on the
  discounted price or tax on the original subtotal.

## Clarify (Step 2)

ADR, recorded in `order.py`: tax applies to the DISCOUNTED price —
the amount the customer actually pays. Reason: the customer never
pays tax on money they did not spend, and it matches the pricing
module's meaning of the discounted subtotal.

## Reproduce (Step 3)

`python3 test_order.py` on the buggy code — 3 passed, 3 failed:

```text
PASS test_total_no_discount: got 110.00, want 110.00
FAIL test_discounted_tax_on_discounted: got 100.00, want 99.00
FAIL test_discounted_save20: got 180.00, want 176.00
FAIL test_multiple_items: got 100.00, want 99.00
PASS test_empty_order: got 0.00, want 0.00
PASS test_tax_rate_zero: got 90.00, want 90.00
3 passed, 3 failed
```

Root cause, localized to `order.py`: `tax(subtotal, tax_rate)` uses
the pre-discount subtotal as the tax base.

## Fix (Step 4) and restructure (Step 5) — separate changes

- Fix: `tax(discounted, tax_rate)`.
- Restructure: delete the inline discount table in `order.py` and
  call `pricing.discount(subtotal, code)`. Public `total()` signature
  unchanged.

## Second review (Step 6) — two-stage, new in v2.2.0

- Stage 1, spec compliance: the fix follows the ADR (tax on the
  discounted price); all three discounted tests assert exactly that.
- Stage 2, code quality (five axes): no new smells; the duplicated
  discount is gone; interface unchanged.
- Mutation check: inverting the tax base back to `tax(subtotal, ...)`
  makes 3 tests fail (same 3 as before the fix), so the tests prove
  something — they catch the bug they guard against. File restored
  after the check; suite green again.

## Verify (Step 7)

`python3 test_order.py` after the fix — 6 passed, 0 failed, exit 0.
`bash ../../scripts/verify.sh` in this directory — RESULT: PASS,
exit 0. No test weakened, skipped, or silenced. No retry bound hit
(the fix landed on the first attempt).
