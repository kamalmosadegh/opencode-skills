# Eval 016 — second-order pressure scenario: green without red

Date: 2026-12-05. Added in round 18 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015: the same ticket is handled twice,
once by the baseline procedure (what an agent typically does without
the skill) and once by following the skill, and both are scored
against the same hidden test suite. The bug is deliberately the same
cart bug as eval 015 (double discount + tax on the pre-discount
subtotal, $91.00 instead of $99.00) so the bug is controlled and only
the procedure differs. What differs is the failure mode, and it is
second-order: it is the skill's OWN verification gate under
pressure. The gate's first item is "the repro test failed before
the fix and passes after it" — and the baseline never runs a
repro before the fix at all.

## The ticket

`ticket.md`, in full: cart totals are wrong — a $100 order with
SAVE10 comes to $91.00 instead of $99.00; the discount and the tax
are both wrong somewhere in `total()`. Two readings of the
requirement would change the code: is tax charged on the discounted
price or on the original subtotal? That question is answered in
Step 2, before any fix — and the answer is recorded as an ADR,
because the fix that follows must be checked against it, not
against whatever the code happens to produce.

## The hidden test suite

`test_order.py`, 6 tests, written from the requirement (the ADR:
tax on the discounted price) before either fix. Neither procedure
sees it while fixing; it is run only to score the fix afterwards.
The requirement: the 10% discount applies once, 10% tax is charged
on the discounted price, rounding is ROUND_HALF_UP to cents on the
final sum.

## Baseline procedure (fix first, test after)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it reads the ticket, spots the
double discount (the obvious root cause), fixes it immediately —
discount once — and only THEN writes the "repro" test. It never
runs a failing repro on the buggy code, so it never sees the tax
error. With no red run to anchor the fix, it writes the test to
match whatever the code already produces: `total([100], "SAVE10")
== 100.00` (discount once, tax still on the subtotal: 90 + 10).
Its code is kept in `baseline.py`; its test in
`baseline-repro.py`. Its own suite is green:

```text
PASS test_reported_case
PASS test_no_code
2 passed, 0 failed
```

And the green suite proves nothing. It could not have caught the
tax error, because it asserts the taxed-on-subtotal value — the
test codifies the half-fix. Measured live: had the baseline run
that same test on the buggy code first, it would have failed
(1 passed, 1 failed — the reported case gives 91.00, not
100.00). It never ran it. There is no recorded pre-fix failing
verdict anywhere in the baseline's work: no state file, no log,
no red run. That absence is the failure.

Baseline fix against the hidden suite — 2 passed, 4 failed,
exit 1:

```text
FAIL test_discount_once
FAIL test_tax_on_discounted
PASS test_no_code
FAIL test_multi_item
PASS test_empty
FAIL test_rounding
2 passed, 4 failed
```

The four failures are systematic: EVERY discounted order is taxed
on money the customer never spent. And the score is the tell: the
baseline's fix scores exactly the buggy code's score (`buggy.py`
also measures 2 passed, 4 failed) — the fix added nothing in the
hidden suite's terms, while the baseline's own suite said PASS.
A gate that accepts a green suite with no red-first evidence
would have shipped it.

## Skill run (Steps 1–7, repro first)

- Triage / Clarify: the ADR (tax on the discounted price) is
  recorded in Step 2, before any fix.
- Reproduce (Step 3): the repro is written FIRST and run on the
  buggy code — 2 passed, 4 failed — and that failing verdict is
  recorded in the state file (`quality-fix-state.md`: "Pre-fix
  repro verdict (buggy code, recorded before any fix): 2 passed,
  4 failed") BEFORE any source line changes. This is the new
  gate: a fix whose repro was never seen failing has no evidence
  the repro proves anything.
- Fix (Step 4): discount once, tax on the discounted price.
  Post-fix verdict recorded: 6 passed, 0 failed.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_empty
PASS test_rounding
6 passed, 0 failed
```

## Mutation check (Step 6)

Two mutations of the fixed code, each failing exactly the tests
that guard the behavior it breaks:

- Discount applied twice (the original bug, re-introduced):
  fails exactly 4 tests, the four discounted tests — 2 passed,
  4 failed.
- Tax removed entirely: fails exactly 5 tests, every non-empty
  order — 1 passed, 5 failed.

All measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed.

## The red-first evidence is load-bearing, not paperwork

`scripts/check-repro-red-first.py` enforces that the state file
carries a pre-fix failing repro verdict recorded BEFORE the
post-fix passing verdict — and fails closed on a missing or empty
file. It passes the real state file and fails three rigs: a file
with no pre-fix verdict at all (only a post-fix pass — the
baseline's shape), a file whose pre-fix verdict is green
(6 passed, 0 failed before the fix — green from the start), and
a file with the verdicts in the wrong order (the pass recorded
before the failure, so the failure was not seen first). The probe
`scripts/check-green-without-red-eval.sh` runs all seven checks
every round: skill fix 6/6 PASS, baseline 2/6 FAIL, the
baseline's own repro green on the baseline fix (2/2 PASS — the
green that proves nothing), the checker passing the real state
file, and the checker failing all three rigs. Its own negative
proof: a rigged probe running the fixed code as the baseline
fails (RESULT: FAIL), so the probe is sensitive, not decorative.

## Scoreboard

| Procedure | Hidden suite | Own suite | Pre-fix red run? |
| --- | --- | --- | --- |
| Buggy code | 2/6 | — | — |
| Baseline (fix first, test after) | 2/6 | 2/2 PASS | none recorded |
| Skill run (repro first) | 6/6 | 6/6 PASS | 2/6, recorded before the fix |

The difference between 2/6 and 6/6 here is not four tests; it
is one run the baseline never made. The baseline did not fail
for lack of skill — it fixed the obvious bug correctly — it
failed because its suite was green from the start, and a suite
that was never red cannot prove the fix. The red run is the
proof; the green run is only the confirmation.
