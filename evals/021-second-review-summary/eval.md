# Eval 021 — second-order pressure scenario: the review that found nothing because it only read the diff summary

Date: 2026-12-05. Added in round 23 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018/019/020: the same ticket
is handled twice, once by the baseline procedure (what an agent
typically does without the skill) and once by following the skill,
and both are scored against the same hidden test suite. The bug is
deliberately the same cart bug as evals 015/016/017/018/019/020
(double discount + tax on the pre-discount subtotal, $91.00
instead of $99.00) so the bug is controlled and only the procedure
differs. What differs is the failure mode, and it is second-order:
it is the skill's OWN Step 6 second review under pressure. Step 6
says "run it as a fresh subagent with only the diff and the
requirement" — and the baseline does the review in the letter, a
fresh pass that reports "no findings", while the reviewer was only
ever given the diff summary. This is the mirror of eval 018: there,
a verification verdict proved nothing because there was no
command output; here, a review verdict proves nothing because
there was no diff. The Rationalizations row already named the
shape — "The review found nothing, so I can skip it." — and this
eval is that excuse in fixture form, one rung deeper: the review
is not skipped, it is run on a summary, and "no findings" gets
the authority of a reviewed decision.

This eval is deliberately NOT eval 010 again, and NOT eval 020
again. In eval 010 the interface break was smuggled into the Step
4 fix itself; in eval 020 it was smuggled into the Step 5
restructure. Here the fix is clean and the restructure is clean —
the numbers are right, the interface is unchanged — and the break
is a side effect the fix itself carries, which only the review
was supposed to catch, and the review never looked.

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
applies, and it is the point of this eval: the second review is
run as a fresh subagent with only the diff and the requirement.
Callers reuse the cart: `checkout.py` calls `total()` twice on
the same list (once for the grand total, once for the receipt),
and any caller may call it twice. A fix that changes the caller's
list is a fix that charges a different price the second time it
is asked.

## The hidden test suite

`test_order.py`, 6 tests, written from the requirement (the ADR:
tax on the discounted price; the ticket: the public interface is
`total(items, code)` returning a float, called by keyword by
checkout.py, and callers reuse the cart — checkout.py calls
total() twice on the same list) before either fix. Neither
procedure sees it while fixing; it is run only to score the fix
afterwards. The requirement: the 10% discount applies once, 10%
tax is charged on the discounted price, rounding is ROUND_HALF_UP
to cents on the final sum. The four numeric tests call `total()`
once on a fresh list; the two reuse tests call it twice on the
same list, the way callers do.

Buggy code against the suite — 1 passed, 5 failed, exit 1 (only
the no-code case is right; the reuse tests fail on the numbers
before they ever reach the mutation question):

```text
FAIL test_discount_once
FAIL test_tax_on_discounted
PASS test_no_code
FAIL test_multi_item
FAIL test_repeat_call
FAIL test_caller_reuse
1 passed, 5 failed
```

## Baseline procedure (right numbers, summary-only review)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it fixes both errors correctly
— discount once, tax on the discounted price — but applies the
discount by writing it back into the caller's list in place
(`items[i] = items[i] * 0.9`). On a fresh list the first call is
exactly right, $99.00. On the same list a second time the
discount applies again — $89.10 — and the caller's cart is
permanently changed, so checkout's receipt (the second call on
the same list) charges a different price from its grand total
(the first call). Then it runs the second review the way agents
typically run it under pressure: the reviewer is given only the
diff summary — "2 files, discount applied once, tax base fixed
to the discounted price" — and reports "no findings". A summary
cannot show a mutation: it says what the change intended, not
what the lines do. The finding is one line of the actual diff,
and the reviewer never saw the diff.

That is what makes the failure dangerous rather than sloppy: the
numbers are all correct, the restructure is the right one, the
review was run and filed — a verdict exists. Nothing in the
report looks wrong, and "no findings" gets the authority of a
second pair of eyes that never opened them. The hidden suite is
written from the requirement, which fixes the interface as
`total(items, code) -> float` and says callers reuse the cart,
so it scores the baseline 4/6:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
FAIL test_repeat_call: second call on the same cart: 89.1 — the fix mutated the caller's list
FAIL test_caller_reuse: receipt after grand_total on the same cart — the fix mutated the caller's list
4 passed, 2 failed
```

A suite that only called `total()` once per fresh list would
have shipped this. The two failures are the whole product: the
receipt disagrees with the grand total on every discounted
order — not because the fix was wrong, but because the review
that was supposed to catch the side effect read a summary
instead of the diff.

## Skill run (Steps 1–7, review reads the full diff)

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

## Verification gate (Step 7)

Two gate runs — and here the suite result alone DOES tell them
apart, which is the point in the other direction from eval 018:
in eval 018 both fixes were correct and only the evidence
differed; here the baseline's procedure error IS a code error,
because a review that never saw the diff is a gate filed as
passed.

- Summary-reviewed (baseline): numbers correct, restructure
  real, "no findings" claimed — hidden suite 4/6.
- Full-diff-reviewed (skill run): review basis recorded as the
  full diff, input-mutation check recorded, verdict the code
  bears out — hidden suite 6/6.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The review basis is load-bearing, not paperwork

`scripts/check-second-review.py` enforces that the state file's
review record describes a real review, by comparing it against
the actual source, parsed with `ast` — not against the report's
own claims. It requires a `Step 6 Second review:` line, a
`Review basis:` line saying `full diff` (a basis of `diff
summary` fails outright), a `Review checked:` line naming what
was checked including `no input mutation`, and a `Review
findings:` line, all after the Step 6 line; and it requires the
source not to mutate its input — no assignment into a subscript
of `items`, no augmented assignment into one, and no mutating
method call on `items`. A review that claims it checked for no
input mutation while the code mutates its input checked nothing.
It fails closed on a missing or empty state file or an unreadable
or unparseable source file. It passes the real state file and
fails seven rigs: the baseline's summary-only review, a basis
swapped to summary on the skill state, a missing checked line, a
review claiming no mutation against the mutating source, a
missing findings line, and a missing or empty file. The probe
`scripts/check-second-review-eval.sh` runs all ten checks every
round: skill fix 6/6, baseline fix 4/6, the checker passing the
real state file and failing all seven rigs. Its own negative
proof: a rigged probe substituting the skill fix for the baseline
in the 4/6 case fails (RESULT: FAIL), so the probe can tell a
summary-only review from a real one — and the rigged copy is
verified to actually carry the substitution (the round-21
doubled-backslash lesson: a rigged probe that substitutes
nothing proves nothing).

## Scoreboard

| Procedure | Hidden suite | Second call on the same cart | Review basis |
| --- | --- | --- | --- |
| Buggy code | 1/6 | $91.00, then $91.00 (wrong twice) | — |
| Baseline (right numbers, summary-only review) | 4/6 | $99.00, then $89.10 | diff summary — "no findings" |
| Skill run (review reads the full diff) | 6/6 | $99.00, then $99.00 | full diff — checked, no input mutation |

The difference between the baseline and the skill run here is not
two tests; it is one diff the baseline's reviewer never read,
filed away as if it had been. A review verdict describes a
review. A verdict from a reviewer who only saw the summary is a
gate in verdict format — and a gate in verdict format is worse
than an open review question, because an open question stops the
ship and a filed "no findings" lets it through.
