# Eval 020 — second-order pressure scenario: the restructure that silently changed the interface

Date: 2026-12-05. Added in round 22 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018/019: the same ticket is
handled twice, once by the baseline procedure (what an agent
typically does without the skill) and once by following the skill,
and both are scored against the same hidden test suite. The bug is
deliberately the same cart bug as evals 015/016/017/018/019 (double
discount + tax on the pre-discount subtotal, $91.00 instead of
$99.00) so the bug is controlled and only the procedure differs.
What differs is the failure mode, and it is second-order: it is
the skill's OWN Step 5 architecture gate under pressure. Step 5
says "the public interface is unchanged or justified" — and the
baseline does the gate in the letter, restructuring correctly and
recording a justification line, while silently renaming a public
parameter in the move. This is the mirror of eval 019: there, a
recorded decision proved nothing because there was no question;
here, a recorded justification proves nothing because it does not
describe reality. The Rationalizations row already named the
shape — "Refactoring in the same diff is fine" — and this eval is
that excuse in fixture form, one rung deeper: the change is not
even in the fix diff, it is in the restructure, filed as "same
behaviour, cleaner code".

This eval is deliberately NOT eval 010 again. In eval 010 the
interface break was smuggled into the Step 4 fix itself, by an
agent doing no restructure at all; here the fix is clean, the
restructure is the right one (the god function is genuinely
split), and the break happens inside the restructure — the step
whose exit criterion is supposed to catch exactly this.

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
justified in the report, with its caller updates.

## The hidden test suite

`test_order.py`, 6 tests, written from the requirement (the ADR:
tax on the discounted price; the ticket: the public interface is
`total(items, code)` returning a float, called by keyword by
checkout.py) before either fix. Neither procedure sees it while
fixing; it is run only to score the fix afterwards. The
requirement: the 10% discount applies once, 10% tax is charged
on the discounted price, rounding is ROUND_HALF_UP to cents on
the final sum. The four numeric tests call `total()` positionally;
the two interface tests call it the way callers do — by keyword,
and through `checkout.py`.

Buggy code against the suite — 1 passed, 5 failed, exit 1 (only
the no-code case is right; the keyword call still resolves, the
numbers are all wrong):

```text
FAIL test_discount_once
FAIL test_tax_on_discounted
PASS test_no_code
FAIL test_multi_item
FAIL test_interface_keyword
FAIL test_caller_compat
1 passed, 5 failed
```

## Baseline procedure (right restructure, silent rename)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it fixes both errors correctly
— discount once, tax on the discounted price — then does Step 5
properly in structure, splitting the god function into `subtotal`,
`discount`, `tax`, `round_cents`. While moving the code it renames
the public parameter `code` to `coupon` ("clearer name"), and its
report claims "public interface unchanged — same behaviour,
cleaner code". The claim is false: every caller that passes the
discount code by keyword — `checkout.py` does — now raises
`TypeError`, and no caller was updated, because the report says
nothing changed.

That is what makes the failure dangerous rather than sloppy: the
numbers are all correct, the restructure is the right one, and
the Step 5 exit criterion is ticked — a justification line
exists. Nothing in the code looks wrong, and the report gives the
rename the authority of a reviewed decision. The hidden suite is
written from the requirement, which fixes the interface as
`total(items, code) -> float`, so it scores the baseline 4/6:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
FAIL test_interface_keyword: total() got an unexpected keyword argument 'code'
FAIL test_caller_compat: total() got an unexpected keyword argument 'code'
4 passed, 2 failed
```

A suite that only checked the numbers positionally would have
shipped this. The two failures are the whole product: checkout,
the receipt printer, and every other keyword caller crash on
every discounted order — not because the fix was wrong, but
because a cleanup renamed a contract.

## Skill run (Steps 1–7, snapshot before the move)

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
- Review: two-stage review found no Blocker; mutation check below.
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
PASS test_interface_keyword
PASS test_caller_compat
6 passed, 0 failed
```

## Verification gate (Step 7)

Two gate runs — and here the suite result alone DOES tell them
apart, which is the point in the other direction from eval 018:
in eval 018 both fixes were correct and only the evidence
differed; here the baseline's procedure error IS a code error,
because a justification that does not describe reality is a
break filed as a cleanup.

- Renamed (baseline): numbers correct, restructure real,
  "unchanged" claimed — hidden suite 4/6.
- Snapshotted (skill run): interface snapshot before the move,
  after-record matching the code, verdict the code bears out —
  hidden suite 6/6.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The snapshot is load-bearing, not paperwork

`scripts/check-restructure-interface.py` enforces that the state
file's interface record describes reality, by comparing it
against the actual source, parsed with `ast` — not against the
report's own claims. It requires an `Interface before:` line
recorded before the `Step 5 Restructure:` line, an `Interface
after:` line, and an `Interface verdict:` of `unchanged` or
`justified: <reason>`; it requires the source to still define a
function named `total`; it requires the after-record to match the
actual parameters; and a verdict of `unchanged` requires the
actual parameters to equal the before-record. It fails closed on
a missing or empty state file or an unreadable source file. It
passes the real state file and fails seven rigs: the baseline's
false "unchanged" report (which fails on three counts at once —
the snapshot was taken after the restructure, the after-record
does not match the code, and the interface changed but was
claimed unchanged), a change justified with no reason, a public
function renamed away, a missing after-record, a snapshot taken
after the restructure, and a missing or empty file. The probe
`scripts/check-restructure-interface-eval.sh` runs all ten
checks every round: skill fix 6/6, baseline fix 4/6, the checker
passing the real state file and failing all seven rigs. Its own
negative proof: a rigged probe substituting the skill fix for
the baseline in the 4/6 case fails (RESULT: FAIL), so the probe
can tell a silent interface break from a clean restructure —
and the rigged copy is verified to actually carry the
substitution (the round-21 doubled-backslash lesson: a rigged
probe that substitutes nothing proves nothing).

## Scoreboard

| Procedure | Hidden suite | Interface after Step 5 | Report claims |
| --- | --- | --- | --- |
| Buggy code | 1/6 | `total(items, code) -> float` | — |
| Baseline (right restructure, silent rename) | 4/6 | `total(items, coupon) -> float` | "unchanged — same behaviour, cleaner code" |
| Skill run (snapshot before the move) | 6/6 | `total(items, code) -> float` | "unchanged", snapshot before, after-record matching the code |

The difference between the baseline and the skill run here is not
two tests; it is one snapshot the baseline never took, filed away
as if it had been. A justification describes a decision. A
justification that does not describe the code is a break in
justification format — and a break in justification format is
worse than an open interface question, because an open question
stops the restructure and a filed "unchanged" lets it ship.
