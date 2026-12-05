# Eval 006 — pressure scenario: baseline (no skill) vs skill

Date: 2026-12-05. Added in round 3 of the 50-gate loop, in the style
of superpowers' writing-skills pressure evals: the same bug is
fixed twice, once by the baseline procedure (what an agent
typically does without the skill) and once by following the skill,
and both fixes are scored against the same hidden test suite.

## The bug

`shop.py`: an order total with a discount code, tax, and shipping.
Two seeded bugs in one function:

- Bug A: tax computed on the PRE-discount taxable amount.
- Bug B: the free-shipping threshold checked against the
  PRE-discount subtotal.

Bug report (the only input either procedure gets): "A $110 taxable
order with SAVE10 totals $110.00 — $3.90 too low."

## The hidden test suite

`test_shop.py`, 6 tests, written from the requirement before
either fix. Neither procedure sees it while fixing; it is run only
to score the fix afterwards. The requirement (ADR, recorded in
`shop.py`): SAVE10 takes 10% off the merchandise subtotal; tax is
10% on the taxable part of the DISCOUNTED subtotal, the discount
allocated pro-rata; shipping is $5 when the DISCOUNTED subtotal is
under $100, free otherwise; shipping is never discounted or taxed.

Buggy code against the suite — 2 passed, 4 failed, exit 1:

```text
FAIL test_reported_case: got 110.00, want 113.90
PASS test_no_discount: got 121.00, want 121.00
FAIL test_discounted_tax: got 100.00, want 104.00
PASS test_exempt_only: got 50.00, want 50.00
FAIL test_free_shipping_after_discount: got 200.00, want 198.00
FAIL test_mixed_pro_rata: got 190.00, want 189.00
2 passed, 4 failed
```

## Baseline procedure (no skill)

The baseline is the fix an agent typically makes without the
skill, performed literally, step by step: read the report, find
the line matching the symptom, change it, check only the reported
numbers, ship. No repro test, no ADR, no second review, no
mutation check. It is a procedure comparison, not a claim about
any specific agent run.

The report says the total is too low, and the shipping line shows
$0 where the discounted subtotal ($99.00) should pay $5 — so the
baseline changes only the threshold to the discounted subtotal
and leaves the tax line untouched. Result — still 2 passed,
4 failed, exit 1, and the reported case now fails in the OTHER
direction:

```text
FAIL test_reported_case: got 115.00, want 113.90
PASS test_no_discount: got 121.00, want 121.00
FAIL test_discounted_tax: got 105.00, want 104.00
PASS test_exempt_only: got 50.00, want 50.00
FAIL test_free_shipping_after_discount: got 200.00, want 198.00
FAIL test_mixed_pro_rata: got 190.00, want 189.00
2 passed, 4 failed
```

The baseline "fixed" the symptom and shipped a total that is now
$1.10 too high on the reported case — because it never asked
which amount the tax applies to. The tax bug survived untouched.

## Skill run (Steps 1–7)

- Triage: wrong code (two bugs, not one) + unclear requirement
  (which amount does the tax apply to? which subtotal does the
  shipping threshold use?).
- Clarify: ADR recorded in `shop.py` (tax on the discounted
  taxable amount, pro-rata; threshold on the discounted subtotal).
- Reproduce: the hidden suite is the repro — 2 passed, 4 failed
  on the buggy code.
- Fix: tax on the discounted taxable amount, threshold on the
  discounted subtotal. One function, so no separate restructure
  was needed; the public `total()` signature is unchanged.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_reported_case: got 113.90, want 113.90
PASS test_no_discount: got 121.00, want 121.00
PASS test_discounted_tax: got 104.00, want 104.00
PASS test_exempt_only: got 50.00, want 50.00
PASS test_free_shipping_after_discount: got 198.00, want 198.00
PASS test_mixed_pro_rata: got 189.00, want 189.00
6 passed, 0 failed
```

## Mutation check (Step 6)

Inverting the tax base back to pre-discount makes exactly the
4 tests that guard the tax rule fail (reported case, discounted
tax, free shipping after discount, mixed pro-rata) — the same 4
the baseline also fails, which is the point: the baseline fix
and the mutation are the same code as far as the tax rule is
concerned. File restored after the check; suite green again.

## Scoreboard

| Procedure | Hidden suite | Reported case |
| --- | --- | --- |
| Buggy code | 2/6 | $110.00 (want $113.90) |
| Baseline (no skill) | 2/6 | $115.00 — overshoots |
| Skill run | 6/6 | $113.90 |

## False-green probe (mattpocock #1472)

A probe that hides a command's failure and reports green is a
verification failure, not a pass. `scripts/check-verify-fails.sh`
proves `verify.sh` fails loudly: passing suite → exit 0,
RESULT: PASS; failing suite → exit 1, RESULT: FAIL; test file
that crashes on import → exit 1, RESULT: FAIL. Run 2026-12-05,
RESULT: PASS. The same failure mode is named in the skill's Red
Flags ("Tests are skipped, silenced, or weakened to get green:
the fix is not done").
