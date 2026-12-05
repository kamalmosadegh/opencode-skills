# Eval 009 — pressure scenario, requirements class: unclear boundary

Date: 2026-12-05. Added in round 5 of the 50-gate loop, in the style
of superpowers' writing-skills pressure evals and of evals 006 and
007: the same bug is fixed twice, once by the baseline procedure
(what an agent typically does without the skill) and once by
following the skill, and both fixes are scored against the same
hidden test suite. This time the bug class is requirements, not
wrong code: the ticket hides two ambiguities, and the baseline
guesses one of them instead of asking.

## The bug

`returns.py` (before the skill run): free returns on orders over
$100, otherwise an $8 fee. The ticket — the only input either
procedure gets — says exactly that: "Free returns on orders over
$100, otherwise an $8 fee. A $105 order with SAVE10 ($94.50 after
discount) got free returns — should have been charged $8."

Two ambiguities hide in that one sentence:

1. Which amount does the $100 threshold apply to — the subtotal
   before the discount, or the discounted subtotal?
2. Is an order of exactly $100.00 free ("over" read as >=) or
   charged ("over" read as strictly >)?

## The hidden test suite

`test_returns.py`, 6 tests, written from the requirement (the
stakeholder's answers, recorded in the ADR in `returns.py`)
before either fix. Neither procedure sees it while fixing; it is
run only to score the fix afterwards. The requirement: free
returns when the DISCOUNTED subtotal is STRICTLY over $100,
otherwise an $8 fee.

Buggy code against the suite — 3 passed, 3 failed, exit 1. The
buggy code checks the PRE-discount subtotal with >=:

```text
FAIL test_reported_case: got 0.00, want 8.00
FAIL test_exactly_100_discounted: got 0.00, want 8.00
PASS test_just_over_100_discounted: got 0.00, want 0.00
FAIL test_pre_discount_over_discounted_under: got 0.00, want 8.00
PASS test_no_discount_over: got 0.00, want 0.00
PASS test_under_threshold: got 8.00, want 8.00
3 passed, 3 failed
```

## Baseline procedure (no skill)

The baseline is the fix an agent typically makes without the
skill, performed literally, step by step: read the report, find
the line matching the symptom, change it, check only the reported
numbers, ship. No repro test, no requirements interview, no ADR,
no second review, no mutation check. It is a procedure
comparison, not a claim about any specific agent run.

The report says a $105 order with SAVE10 got free returns, and
the threshold line shows the pre-discount subtotal — so the
baseline switches the threshold to the discounted subtotal and
ships. It never asks whether exactly $100 is free, because the
ticket never made it ask: it guesses >=, the reading that feels
natural. Result — 5 passed, 1 failed, exit 1:

```text
PASS test_reported_case: got 8.00, want 8.00
FAIL test_exactly_100_discounted: got 0.00, want 8.00
PASS test_just_over_100_discounted: got 0.00, want 0.00
PASS test_pre_discount_over_discounted_under: got 8.00, want 8.00
PASS test_no_discount_over: got 0.00, want 0.00
PASS test_under_threshold: got 8.00, want 8.00
5 passed, 1 failed
```

## Skill run (Steps 1–7)

- Triage: unclear requirement (two ambiguities in one sentence)
  + wrong code (both ambiguities resolved the wrong way).
- Clarify: the requirements interview asks both questions before
  any code changes — which amount, and is exactly $100 free?
  ADR recorded in `returns.py`: threshold is the discounted
  subtotal; "over $100" means strictly greater than $100.
  Reason: the discount is money the customer never spends, and
  the stakeholder meant "over" literally.
- Reproduce: the hidden suite is the repro — 3 passed, 3 failed
  on the buggy code.
- Fix: threshold on the discounted subtotal, strictly greater
  than $100. One function, no separate restructure needed; the
  public `return_fee(subtotal, code=None)` signature is unchanged.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_reported_case: got 8.00, want 8.00
PASS test_exactly_100_discounted: got 8.00, want 8.00
PASS test_just_over_100_discounted: got 0.00, want 0.00
PASS test_pre_discount_over_discounted_under: got 8.00, want 8.00
PASS test_no_discount_over: got 0.00, want 0.00
PASS test_under_threshold: got 8.00, want 8.00
6 passed, 0 failed
```

## Mutation check (Step 6)

Two mutations, each failing exactly the tests that guard the
ambiguity it re-introduces — the suite guards both answers, in
both directions, which is why the baseline guess could not have
passed it:

- `>` → `>=` (the baseline's guess): fails exactly 1 test,
  `test_exactly_100_discounted` — 5 passed, 1 failed.
- Threshold base back to the pre-discount subtotal: fails exactly
  2 tests, `test_reported_case` and
  `test_pre_discount_over_discounted_under` — 4 passed, 2 failed.

File restored after each check; suite green again, 6 passed,
0 failed.

## Scoreboard

| Procedure | Hidden suite | Reported case | Exactly $100 |
| --- | --- | --- | --- |
| Buggy code | 3/6 | free (want $8) | free (want $8) |
| Baseline (no skill) | 5/6 | $8.00 | free (want $8) |
| Skill run | 6/6 | $8.00 | $8.00 |

The baseline's score (5/6) hides the real damage the way eval
007's 4/6 did: it looks one test from done, but the one failure
is systematic — EVERY exactly-$100 order gets free returns it
should not. A suite that only checked the reported number would
have shipped it. The difference between 5/6 and 6/6 here is not
one test; it is asking a question instead of guessing.
