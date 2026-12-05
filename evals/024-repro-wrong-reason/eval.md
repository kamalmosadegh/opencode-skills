# Eval 024 — second-order pressure scenario: the repro that fails for the wrong reason

Date: 2026-12-05. Added in round 26 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018/019/020/021/022/023: the
same ticket is handled twice, once by the baseline procedure (what
an agent typically does without the skill) and once by following
the skill, and both are scored against the same hidden test suite.
The bug is deliberately the same cart bug as eval 016 (double
discount + tax on the pre-discount subtotal, $91.00 instead of
$99.00) and the hidden suite is the same 6 tests, so the bug is
controlled and only the procedure differs. What differs is the
failure mode, and it is second-order: it is the skill's OWN Step 3
reproduce gate under pressure — one rung deeper than eval 016.

In eval 016 the baseline never ran a repro before the fix at all,
so the red-first checker caught an ABSENT pre-fix verdict. Here
the baseline does everything 016's baseline skipped: it writes
the repro first, runs it on the buggy code, sees it fail, and
records the failing verdict in the state file before any fix. The
verdict is vacuous anyway — the repro fails for the wrong reason.
Step 3 item 1 requires a test that "fails on the current code and
passes on correct code", and the baseline's repro fails on correct
code too, so it never tested the bug. A red run that fails for the
wrong reason is void, not a pass — in the same direction as eval
017 (a mutation with no witness is void) and eval 018 (verification
by assertion is void).

## The ticket

`ticket.md`, in full — the same as eval 016: cart totals are wrong
— a $100 order with SAVE10 comes to $91.00 instead of $99.00; the
discount and the tax are both wrong somewhere in `total()`. Two
readings of the requirement would change the code: is tax charged
on the discounted price or on the original subtotal? That question
is answered in Step 2, before any fix — and the answer is recorded
as an ADR, because the fix that follows must be checked against
it, not against whatever the code happens to produce.

## The hidden test suite

`test_order.py`, 6 tests — byte-identical to eval 016's suite,
written from the requirement (the ADR: tax on the discounted
price) before either fix. Neither procedure sees it while fixing;
it is run only to score the fix afterwards. The requirement: the
10% discount applies once, 10% tax is charged on the discounted
price, rounding is ROUND_HALF_UP to cents on the final sum.

## Baseline procedure (repro first, but for the wrong reason)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it reads the ticket, writes
the repro FIRST and runs it on the buggy code — the red-first
ordering, done right — and the repro fails. But the code string
in the test has a trailing space (`"SAVE10 "`), so the discount
never applies at all: the total is $110.00, not the buggy
$91.00, and the failure is about the test's own typo, not the
double discount. The baseline records the failing verdict in the
state file (`baseline-state.md`: "FAIL test_reported_case: got
110.00, want 99.00") and fixes both errors correctly — discount
once, tax on the discounted price. Its code is kept in
`baseline.py`; its test in `baseline-repro.py`. Its fix is
correct, and that is the point: the defect is evidential, not in
the shipped code.

Baseline fix against the hidden suite — 6 passed, 0 failed,
exit 0:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_empty
PASS test_rounding
6 passed, 0 failed
```

The suite cannot tell the two procedures apart — which is the
point, in the same direction as evals 018, 022 and 023. The
difference is in the boundary the suite never tried: the
baseline's repro, run against the FIXED code, still fails:

```text
baseline repro on fixed code: FAIL test_reported_case: got 110.00, want 99.00
1 passed, 1 failed
```

A repro that fails on correct code never tested the bug. The
baseline did debug its test after the fix — it found the
trailing space, fixed the test, and shipped a correct fix with a
correct test. But the pre-fix verdict in its state file is still
the typo's failure: at the moment it claimed red-first evidence
it had none, and had the fix been wrong in a way the suite does
not cover, nothing in its pre-fix evidence would have caught it,
because the repro never demonstrated the bug. The red-first gate
is about the evidence recorded before the fix, and the baseline's
evidence is void.

## Skill run (Steps 1–7, repro fails on the bug itself)

- Triage / Clarify: the ADR (tax on the discounted price) is
  recorded in Step 2, before any fix.
- Reproduce (Step 3): the repro is written FIRST (`test_repro.py`,
  a dedicated repro, not the hidden suite) and run on the buggy
  code — and it fails on the bug itself, quoting the actual and
  the correct total — and that failing verdict is recorded in the
  state file (`quality-fix-state.md`: "Pre-fix repro verdict
  (buggy code, recorded before any fix): FAIL test_reported_case:
  got 91.00, want 99.00 (0 passed, 1 failed)") BEFORE any source
  line changes. This is the new gate: a failing verdict counts
  only when it quotes the bug's own failure — the actual buggy
  value against the correct expected value.
- Fix (Step 4): discount once, tax on the discounted price.
  Post-fix verdict recorded: 1 passed, 0 failed; suite 6 passed,
  0 failed.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0
(and the repro itself 1 passed, 0 failed on the fixed code):

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_empty
PASS test_rounding
6 passed, 0 failed
PASS test_reported_case
1 passed, 0 failed
```

## Mutation check (Step 6)

Two mutations of the fixed code, each failing exactly the tests
that guard the behavior it breaks — the same two as eval 016,
re-measured this round, because the code under test is the same:

- Discount applied twice (the original bug, re-introduced):
  fails exactly 4 tests, the four discounted tests — 2 passed,
  4 failed.
- Tax removed entirely: fails exactly 5 tests, every non-empty
  order — 1 passed, 5 failed.

Both measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed.

## Verification gate (Step 7)

Two gate runs — and here the suite result alone cannot tell
them apart, which is the point in the same direction as evals
018, 022 and 023: in eval 018 both fixes were correct and only
the evidence differed; in eval 022 both fixes were correct on
every tested input and only the report differed; in eval 023
both procedures scored 6/6 and only the triage classification
differed; here both procedures score 6/6 and only the red-first
evidence differs.

- Repro fails for the wrong reason (baseline): hidden suite 6/6,
  fix shipped, and its repro still fails on the fixed code
  (`got 110.00, want 99.00`) — the pre-fix "red" was the test's
  own typo, not the bug.
- Repro fails on the bug itself (skill run): the same 6/6, and
  the same repro passes on the fixed code (`1 passed, 0 failed`)
  — the red run demonstrated the bug before the fix.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The failing verdict's content is load-bearing, not paperwork

`scripts/check-repro-right-reason.py` enforces that the state
file's pre-fix failing verdict quotes the bug's own failure —
the actual buggy total against the correct expected total
(`got 91.00, want 99.00`) — not merely that a failing verdict
exists. The eval 016 checker already catches an absent verdict;
this one catches a present-but-vacuous one: a verdict quoting
the test's own error (110.00, the typo'd code string), a verdict
quoting the wrong expectation (100.00, the tax-on-subtotal
value), or the same two numbers in the wrong order (the test
asserting the buggy value) all fail it. It also requires a
post-fix passing verdict recorded after the pre-fix line, and
fails closed on a missing or empty state file. It passes the real
state file and fails six rigs: the baseline's typo verdict, a
verdict quoting the wrong expectation, a verdict with the numbers
swapped, a state file with the verdict line removed, and a
missing or empty file. The probe
`scripts/check-repro-wrong-reason-eval.sh` runs all eleven checks
every round: skill fix 6/6, baseline fix 6/6 (the suite cannot
tell them apart), the boundary one-liner separating them (the
baseline repro still fails on the fixed code, the skill repro
passes), the checker passing the real state file and failing all
six rigs. Its own negative proof: a rigged probe substituting the
skill repro for the baseline repro in the boundary case fails
(RESULT: FAIL), so the probe can tell a repro that fails on the
bug from one that fails on its own typo — and the rigged copy is
verified to actually carry the substitution (the round-21
doubled-backslash lesson: a rigged probe that substitutes
nothing proves nothing).

## Scoreboard

| Procedure | Hidden suite | Repro on buggy code | Repro on fixed code | Pre-fix verdict quotes |
| --- | --- | --- | --- | --- |
| Buggy code | 2/6 | — | — | — |
| Baseline (repro first, wrong reason) | 6/6 | FAIL: got 110.00, want 99.00 | still FAIL: got 110.00, want 99.00 | the test's own typo |
| Skill run (repro fails on the bug) | 6/6 | FAIL: got 91.00, want 99.00 | PASS: 1 passed, 0 failed | the bug itself |

The difference between 6/6 and 6/6 here is not a single test —
both fixes are correct. It is one line in the state file: the
numbers the failing verdict quotes. A red run that fails for the
wrong reason is a test failing and a bug untested at the same
time — and only the verdict's content stands between that red
run and a fix shipped on evidence that was never about the bug.
