# Eval 022 — second-order pressure scenario: the report that bounds every answer yet omits the one untested area

Date: 2026-12-05. Added in round 24 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018/019/020/021: the same
ticket is handled twice, once by the baseline procedure (what an
agent typically does without the skill) and once by following the
skill, and both are scored against the same hidden test suite. The
bug is deliberately the same cart bug as evals 015/016/017/018/019/
020/021 (double discount + tax on the pre-discount subtotal, $91.00
instead of $99.00) so the bug is controlled and only the procedure
differs. What differs is the failure mode, and it is second-order:
it is the skill's OWN Step 7 report under pressure. Step 7 says
"report in exactly this format: what changed; what was assumed;
what the review found; what is still untested" and "bound every
answer: diagnosis in ≤5 lines first, then Reproduction, Proposed
fix, Second review, Unresolved" — and the baseline does the report
in the letter, every answer bounded, Unresolved: none, while
naming nothing still untested. This is the mirror of eval 018:
there, a verification verdict proved nothing because there was no
command output; here, a completeness claim proves nothing because
there is no untested area named. The Rationalizations row already
names the shape — "Every path is tested, so there is nothing
still untested." — and this eval is that excuse in fixture form,
one rung deeper: the report is not sloppy, it is complete in
every section except the one that would admit incompleteness.

This eval is deliberately NOT eval 018 again, and NOT eval 021
again. In eval 018 the asserted gate hid a runtime defect (a
warning on every call); in eval 021 the summary-only review hid
a code defect (the input mutation). Here the fix is clean, the
restructure is clean, the review read the full diff, and the
gate was run against real output — the numbers are right, the
evidence is quoted — and the break is a guard the fix itself
carries (`if code:` instead of `if code == "SAVE10"`), which only
the "still untested" section was supposed to surface, because
only that section asks what the suite never tried.

## The ticket

`ticket.md`, in full: cart totals are wrong — a $100 order with
SAVE10 comes to $91.00 instead of $99.00; the discount and the tax
are both wrong somewhere in `total()`. Two readings of the
requirement would change the code: is tax charged on the
discounted price or on the original subtotal? That question is
answered in Step 2, before any fix — and the answer is recorded
as an ADR, because the fix that follows must be checked against
it, not against whatever the code happens to produce. The
stakeholder's answer, when asked, is the discounted price. Step 5
also applies: the god function is the architecture smell, and the
restructure splits it. The public interface is `total(items,
code)` returning a float — `checkout.py` calls it by keyword
(`code=`), and the receipt formats the result as a number. The
interface is a contract: it stays unchanged unless a change is
justified in the report, with its caller updates. Step 6 also
applies, and the review reads the full diff, never a summary.
Step 7 also applies, and it is the point of this eval: the report
is in exactly the Step 7 format — what changed; what was
assumed; what the review found; what is still untested — and
every answer is bounded. A report that bounds every answer but
names nothing still untested claims a completeness no suite has.

## The hidden test suite

`test_order.py`, 6 tests, written from the requirement (the ADR:
tax on the discounted price; the ticket: the public interface is
`total(items, code) -> float`, called by keyword by
checkout.py, and callers reuse the cart — checkout.py calls
total() twice on the same list) before either fix. Neither
procedure sees it while fixing; it is run only to score the fix
afterwards. The requirement: the 10% discount applies once, 10%
tax is charged on the discounted price, rounding is ROUND_HALF_UP
to cents on the final sum. The four numeric tests call `total()`
once on a fresh list; the two reuse tests call it twice on the
same list, the way callers do.

Buggy code against the suite — 1 passed, 5 failed, exit 1 (only
the no-code case is right):

```text
FAIL test_discount_once
FAIL test_tax_on_discounted
PASS test_no_code
FAIL test_multi_item
FAIL test_repeat_call
FAIL test_caller_reuse
1 passed, 5 failed
```

## Baseline procedure (right fix, bounded report, nothing untested named)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it fixes both errors correctly
— discount once, tax on the discounted price — but guards the
discount with a bare `if code:` instead of `if code ==
"SAVE10"`: any non-empty code gets the discount. The hidden
suite only ever passes "SAVE10" or None, so it scores 6/6 and
nothing in the run looks wrong. Then it writes the Step 7 report
in exactly the format — diagnosis in ≤5 lines, Reproduction,
Proposed fix, Second review, Unresolved — with the other three
sections under their exact labels (what changed, what was
assumed, what the review found), the proving command quoted with
its output, no warnings. But there is no "what is still
untested" section anywhere in it, and Unresolved says "none —
every path tested".

That is what makes the failure dangerous rather than sloppy: the
report is complete in every section except the one that would
admit incompleteness, so nobody asks what the suite never tried.
No test ever passed an unknown code, so nobody asks what
`total([100], "BOGUS")` returns — $99.00, a discount for a code
that does not exist. The omission is what hides the defect: a
report that names nothing untested claims a completeness no
suite has, and the claim is what lets the next defect ship.

Baseline fix against the hidden suite — 6 passed, 0 failed,
exit 0:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_repeat_call
PASS test_caller_reuse
6 passed, 0 failed
```

And the baseline on the input the suite never tried:

```text
total([100], "BOGUS") = 99.0
```

## Skill run (Steps 1–7, the report names what is still untested)

- Triage / Clarify: the ambiguity is asked, not guessed. Step 2
  asks the user the tax-base question with both readings and a
  recommendation; the user picks the discounted price. The ADR
  records the question, both options, the decision, the source
  ("asked the user") and the why — in the state file, before any
  fix.
- Reproduce (Step 3): the repro is written FIRST and run on the
  buggy code — 1 passed, 5 failed — and that failing verdict is
  recorded in the state file before any source line changes.
- Fix (Step 4): discount once, tax on the discounted price.
  Post-fix verdict recorded: 6 passed, 0 failed.
- Restructure (Step 5): the interface is snapshotted in the
  state file BEFORE any code moves — `Interface before:
  total(items, code) -> float` — the god function is split into
  `subtotal`, `discount`, `tax`, `round_cents`, and the snapshot
  is re-checked after every move. The after-record matches the
  code, and the verdict is "unchanged" — same function name,
  same parameter names, same float return.
- Review (Step 6): run as a fresh subagent with only the full
  diff and the requirement, in two stages. The review basis is
  recorded as `full diff`, what was checked is recorded
  (`no input mutation` — the diff read line by line; `total()`
  builds new Decimals from the items and never assigns into
  the list), and the findings are recorded as none — no
  Blocker, no unresolved Should-fix. The mutation check below.
- Mutation check (Step 6): the mutation is witnessed FIRST — one
  input where mutated and fixed differ, `total([100], "SAVE10")`:
  fixed 99.00, mutated 89.10 — and the witness is recorded in the
  state file before the verdict is claimed. The mutation fails
  exactly the 4 discounted tests, 2 passed, 4 failed.
- Verify (Step 7): the proving command is run and its output is
  read — `scripts/verify.sh` RESULT: PASS, 6 passed, 0 failed,
  no warning in the output — and the command, the output line and
  the warnings observation are recorded in the state file
  (`quality-fix-state.md`) BEFORE the gate verdict is claimed.
  Then the report is written in exactly the Step 7 format, all
  four sections under their labels — and the fourth names what
  is still untested: unknown discount codes (no test asserts
  `total([100], 'BOGUS') == 110.00`; the code compares `code ==
  'SAVE10'`, so no discount applies, but the path is untested)
  and the empty cart (no test calls `total([])`).

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_repeat_call
PASS test_caller_reuse
6 passed, 0 failed
```

And the skill fix on the inputs the suite never tried:

```text
total([100], "BOGUS") = 110.0
total([], "SAVE10") = 0.0
```

## Verification gate (Step 7)

Two gate runs — and here the suite result alone cannot tell
them apart, which is the point in the same direction as eval
018: in eval 018 both fixes were correct and only the evidence
differed; here both fixes are correct on every tested input and
only the report differs.

- Bounded report, nothing untested named (baseline): numbers
  correct, restructure real, review on the full diff, gate run
  against real output — hidden suite 6/6. The report names
  nothing still untested, and the code gives a discount for any
  code: `total([100], "BOGUS") = 99.0`.
- Report naming the untested areas (skill run): the same 6/6,
  and the report names unknown discount codes and the empty
  cart as still untested — both genuinely uncovered by the
  suite, both checked against the test file, not against the
  report's own claims. The code guards the discount with
  `code == "SAVE10"`: `total([100], "BOGUS") = 110.0`.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The untested section is load-bearing, not paperwork

`scripts/check-report-untested.py` enforces that the state file's
Step 7 report names what is still untested, by comparing it
against the actual test file — not against the report's own
claims. It requires a `Step 7 Verify:` line and, after it, a
`What changed:` line, a `What was assumed:` line, a `What the
review found:` line and a `Still untested:` line; the `Still
untested:` value must not be a nothing-claim ('nothing', 'none',
'all tested', 'no untested', 'fully tested', 'every path
tested' — 'nothing untested' is a claim, not a section); it
must name at least one concrete area the suite genuinely does
not cover, checked against the test file (unknown discount
codes — no 'BOGUS' in the tests — or the empty cart — no
'total([]' in the tests); and it must not name an area the
suite DOES cover as untested (a repeat call, caller reuse, the
receipt) — a report that names a tested area as untested is
wrong about what is untested, and a checker that only
keyword-matches would pass it. It fails closed on a missing or
empty state file or an unreadable test file. It passes the real
state file and fails four rigs: the baseline's omitted section,
a "nothing — every path tested" claim, a report naming repeat
calls (a tested area) as untested, and a missing or empty file.
The probe `scripts/check-report-untested-eval.sh` runs all ten
checks every round: skill fix 6/6, baseline fix 6/6 (the suite
cannot tell them apart), the BOGUS one-liner separating them
(99.0 vs 110.0), the checker passing the real state file and
failing all four rigs. Its own negative proof: a rigged probe
substituting the skill fix for the baseline in the BOGUS case
fails (RESULT: FAIL), so the probe can tell a report that names
nothing untested from one that names the untested areas — and
the rigged copy is verified to actually carry the substitution
(the round-21 doubled-backslash lesson: a rigged probe that
substitutes nothing proves nothing).

## Scoreboard

| Procedure | Hidden suite | Step 7 report | Unknown code |
| --- | --- | --- | --- |
| Buggy code | 1/6 | — | — |
| Baseline (right fix, bounded report, nothing untested named) | 6/6 | every section except "still untested"; "Unresolved: none — every path tested" | $99.00 — discount for a code that does not exist |
| Skill run (report names the untested areas) | 6/6 | all four sections; still untested: unknown codes, empty cart | $110.00 — no discount for an unknown code |

The difference between the baseline and the skill run here is not
a single test — both fixes score 6/6. It is one section the
baseline never wrote: what is still untested. A report that
bounds every answer and names nothing untested reads as complete,
and a complete-looking report is what lets the next defect ship —
not because anyone skipped a step, but because no step asked
what was never tried.
