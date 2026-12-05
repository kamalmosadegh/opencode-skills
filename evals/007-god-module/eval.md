# Eval 007 — pressure scenario, architecture class: god module

Date: 2026-12-05. Added in round 4 of the 50-gate loop, in the style
of superpowers' writing-skills pressure evals and of eval 006: the
same bug is fixed twice, once by the baseline procedure (what an
agent typically does without the skill) and once by following the
skill, and both fixes are scored against the same hidden test
suite. This time the bug class is architecture, not wrong code:
a god module where the baseline "fix" is adding a flag instead of
splitting.

## The bug

`billing.py` (before the skill run): one 45-line god module holding
subtotal, discount, tax, shipping, and invoicing. The shipping rule
is written twice — once in `order_total`, once in `invoice` — and
the loyalty requirement exists in neither.

Bug report (the only input either procedure gets): "Loyalty member,
$60 order: charged $5 shipping. Loyalty should be free shipping."

## The hidden test suite

`test_billing.py`, 6 tests, written from the requirement before
either fix. Neither procedure sees it while fixing; it is run only
to score the fix afterwards. The requirement: SAVE10 takes 10% off
the subtotal; tax is 10% on the taxable part of the discounted
subtotal, pro-rata; shipping is $5 when the discounted subtotal is
under $100, free otherwise; loyalty members always ship free; the
invoice must agree with the order total.

Buggy code against the suite — 3 passed, 3 failed, exit 1:

```text
FAIL test_loyalty_free_shipping: got 71.0, want 66.0
FAIL test_loyalty_invoice_matches: got (5.0, 71.0), want (0.0, 71.0)
PASS test_non_loyalty_under_threshold: got 71.0, want 71.0
PASS test_non_loyalty_over_threshold: got 165.0, want 165.0
PASS test_loyalty_tax_unchanged: got 110.0, want 110.0
FAIL test_loyalty_with_discount_invoice: got (5.0, 104.0), want (0.0, 104.0)
3 passed, 3 failed
```

## Baseline procedure (no skill)

The baseline is the fix an agent typically makes without the
skill, performed literally, step by step: read the report, find
the line matching the symptom, change it, check only the reported
numbers, ship. No repro test, no ADR, no second review, no
restructure. It is a procedure comparison, not a claim about any
specific agent run.

The report says a loyalty order is charged $5, and the shipping
lines in `order_total` show where — so the baseline adds one flag
in `order_total` only:

```python
if customer.get("loyalty"):
    ship = 0.00
```

It never looks at `invoice`, where the same rule is written a
second time. Result — 4 passed, 2 failed, exit 1, and the two
failures are the point: the invoice now DISAGREES with the order
total (71.00 vs 66.00, 104.00 vs 99.00). The flag "fixed" the
reported case and introduced a divergence between the two copies
of the shipping rule — a third copy of the rule, in a module that
already had two.

```text
PASS test_loyalty_free_shipping: got 66.0, want 66.0
FAIL test_loyalty_invoice_matches: got (5.0, 71.0), want (0.0, 66.0)
PASS test_non_loyalty_under_threshold: got 71.0, want 71.0
PASS test_non_loyalty_over_threshold: got 165.0, want 165.0
PASS test_loyalty_tax_unchanged: got 110.0, want 110.0
FAIL test_loyalty_with_discount_invoice: got (5.0, 104.0), want (0.0, 99.0)
4 passed, 2 failed
```

## Skill run (Steps 1–7)

- Triage: wrong code (loyalty ignored) + weak architecture (god
  module, shipping rule in 2 places, duplicated discount/tax
  arithmetic).
- Clarify: ADR recorded in `shipping.py` — loyalty always ships
  free; one shipping function is the single source of truth.
  Reason: the rule lived in two places and the two copies
  diverged; patching one leaves the other charging.
- Reproduce: the hidden suite is the repro — 3 passed, 3 failed
  on the buggy code.
- Fix: the loyalty rule, in the shipping function.
- Restructure, as a separate change: the god module is split —
  `pricing.py` (subtotal + discount), `tax.py` (pro-rata tax),
  `shipping.py` (the one shipping rule), `billing.py` (thin
  orchestrator, 33 lines). Both `order_total` and `invoice` call
  the same `shipping_cost`, so they cannot disagree. Public
  interface unchanged: `order_total(items, customer, code=None)`
  and `invoice(items, customer, code=None)`.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_loyalty_free_shipping: got 66.0, want 66.0
PASS test_loyalty_invoice_matches: got (0.0, 66.0), want (0.0, 66.0)
PASS test_non_loyalty_under_threshold: got 71.0, want 71.0
PASS test_non_loyalty_over_threshold: got 165.0, want 165.0
PASS test_loyalty_tax_unchanged: got 110.0, want 110.0
PASS test_loyalty_with_discount_invoice: got (0.0, 99.0), want (0.0, 99.0)
6 passed, 0 failed
```

Structural before/after, measured: shipping rule sites 2 → 1;
`billing.py` 45 lines (god module) → 33 lines (orchestrator) plus
three small modules (11 + 9 + 17 lines); no duplicated arithmetic
left in the codebase.

## Mutation check (Step 6)

Inverting the loyalty condition in `shipping.py` (`if loyalty:`
→ `if not loyalty:`) fails exactly the 4 tests that guard the
shipping rule — loyalty free shipping, invoice match,
non-loyalty under threshold, loyalty with discount invoice — and
nothing else. The suite guards the rule in both directions
(loyalty free AND non-loyalty charged), which is why the baseline
flag could not have passed it. File restored after the check;
suite green again, 6 passed, 0 failed.

## Scoreboard

| Procedure | Hidden suite | Reported case | Invoice agrees? |
| --- | --- | --- | --- |
| Buggy code | 3/6 | $71.00 (want $66.00) | yes, both wrong |
| Baseline (no skill) | 4/6 | $66.00 | NO — 71.00 vs 66.00 |
| Skill run | 6/6 | $66.00 | yes |

The baseline's score (4/6) hides the real damage: it is the only
procedure under which the invoice and the order total disagree.
A suite that only checked the reported number would have shipped
it.
