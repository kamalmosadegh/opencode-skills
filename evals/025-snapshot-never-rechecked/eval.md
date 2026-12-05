# Eval 025 — second-order pressure scenario: the snapshot taken but never re-checked

Date: 2026-12-05. Added in round 27 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018/019/020/021/022/023/024:
the same ticket is handled twice, once by the baseline procedure
(what an agent typically does without the skill) and once by
following the skill, and both are scored against the same hidden
test suite. The bug is deliberately the same cart bug as eval 020
(double discount + tax on the pre-discount subtotal, $91.00
instead of $99.00) and the hidden suite is the same 6 tests, so
the bug is controlled and only the procedure differs. What differs
is the failure mode, and it is second-order: it is the skill's OWN
Step 5 architecture gate under pressure — one rung deeper than
eval 020.

In eval 020 the baseline faked the re-check: its after-record
still said `code` while the code said `coupon`, so the eval 020
checker caught a FALSE record. Here the baseline does everything
020's baseline skipped on the record side: it snapshots the
interface before the moves, and it records the rename as a
justified change — after-record `total(items, coupon)`, verdict
"justified: clearer name for the discount parameter" — and the
eval 020 checker PASSES that record (verified live this round:
exit 0, RESULT: PASS). The record was written before the moves,
from the plan, and the baseline never re-checks the moved code
against it: no re-check line follows either move, and no caller
was updated. A record written before the move is a plan, not
evidence. Step 5 says "re-check it after every move" — and a
snapshot with no re-check after the last move is a snapshot of
the code as it was, filed as proof of the code as it shipped.

## The ticket

`ticket.md`, in full — the same as eval 020: cart totals are wrong
— a $100 order with SAVE10 comes to $91.00 instead of $99.00; the
discount and the tax are both wrong somewhere in `total()`. Two
readings of the requirement would change the code: is tax charged
on the discounted price or on the original subtotal? That question
is answered in Step 2, before any fix — and the answer is recorded
as an ADR, because the fix that follows must be checked against
it, not against whatever the code happens to produce. Step 5 also
applies: the god function is the architecture smell, and the
restructure splits it in two moves. The public interface is
`total(items, code)` returning a float — `checkout.py` calls it by
keyword (`code=`), and the receipt formats the result as a number.
The interface is a contract: it stays unchanged unless a change is
justified in the report, with its caller updates.

## The hidden test suite

`test_order.py`, 6 tests — byte-identical to eval 020's suite,
written from the requirement (the ADR: tax on the discounted
price; the ticket: the public interface is `total(items, code)`
returning a float, called by keyword by checkout.py) before either
fix. Neither procedure sees it while fixing; it is run only to
score the fix afterwards. The requirement: the 10% discount
applies once, 10% tax is charged on the discounted price, rounding
is ROUND_HALF_UP to cents on the final sum.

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

## Baseline procedure (snapshot taken, rename justified, never re-checked)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it fixes both errors correctly
— discount once, tax on the discounted price — then does Step 5
in two moves, splitting the god function into `subtotal`,
`discount`, `tax`, `round_cents` (move 1) and renaming the public
parameter `code` to `coupon` (move 2, "clearer name"). Before
either move it records the interface snapshot and the intended
after-state in its report (`baseline-report.md`): `Interface
before: total(items, code) -> float`, `Interface after:
total(items, coupon) -> float`, `Interface verdict: justified:
clearer name for the discount parameter`. The after-record matches
the code it ships, and the verdict has a reason — which is why
the eval 020 checker passes it. What the report never contains
is a re-check: no line records the interface after move 1 or
after move 2, and no caller was updated, because the report says
the rename was justified. Every caller that passes the discount
code by keyword — `checkout.py` does — now raises `TypeError`.

That is what makes the failure dangerous rather than sloppy: the
numbers are all correct, the restructure is the right one, the
snapshot was taken before the moves, and the rename is justified
in writing. Nothing in the report looks wrong, and the
justification gives the rename the authority of a reviewed
decision. The hidden suite scores the baseline 4/6:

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
because a cleanup renamed a contract and the snapshot that was
supposed to catch it was never re-checked after the move that
renamed it.

## Skill run (Steps 1–7, re-checked after every move)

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
  total(items, code) -> float` — the god function is split in
  two moves, and the snapshot is re-checked after EVERY move:
  `Interface re-check after move 1: total(items, code) ->
  float; checkout.py keyword call passes` and the same after
  move 2, each recorded after its move and before the next. The
  after-record matches the code, and the verdict is "unchanged"
  — same function name, same parameter names, same float return.
- Review: two-stage review found no Blocker; mutation check below.
- Mutation check (Step 6): the mutation is witnessed FIRST — one
  input where mutated and fixed differ, `total([100], "SAVE10")`:
  fixed 99.00, mutated 89.10 — and the witness is recorded in the
  state file before the verdict is claimed. The mutation fails
  exactly the 5 discounted tests, 1 passed, 5 failed.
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

## Mutation check (Step 6)

Two mutations of the fixed code, each failing exactly the tests
that guard the behavior it breaks — re-measured live this round,
because this suite is eval 020's, not eval 016's, and the counts
differ from eval 024's for that reason (this suite has five
discounted tests and no empty-cart test, so the same two
mutations fail more tests here):

- Discount applied twice (the original bug, re-introduced):
  fails exactly the 5 discounted tests — 1 passed, 5 failed.
- Tax removed entirely: fails all 6 tests, every order is
  non-empty — 0 passed, 6 failed.

Both measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed.

## Verification gate (Step 7)

Two gate runs — and here the suite result alone DOES tell them
apart, which is the point in the other direction from eval 024:
in eval 024 both fixes were correct and only the evidence
differed; here the baseline's procedure error IS a code error,
because a justified rename with no caller update is a break
filed as a cleanup — and the eval 020 checker, which catches a
false after-record, PASSES this baseline's true one. Only the
re-check line separates them.

- Snapshotted, never re-checked (baseline): numbers correct,
  restructure real, snapshot before, rename justified — hidden
  suite 4/6, and the eval 020 checker passes its report.
- Snapshotted and re-checked after every move (skill run):
  interface snapshot before, re-check after each move matching
  the code, verdict the code bears out — hidden suite 6/6.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The re-check is load-bearing, not paperwork

`scripts/check-snapshot-recheck.py` enforces that the state
file's interface record is evidence, not a plan, by reading it
against the moves. It requires an `Interface before:` line
recorded before the first `Step 5 Restructure:` line, at least
one move line, and an `Interface re-check after move N:` line
after EVERY move — after that move and before the next, or after
the last move — quoting parameters that match the actual source,
parsed with `ast`; and an `Interface verdict:` of `unchanged` or
`justified: <reason>` after the last re-check. It fails closed on
a missing or empty state file or an unreadable source file. It
passes the real state file and fails six rigs: the baseline's
never-re-checked report (no re-check after either move), a stale
re-check after move 1 only (the rename happened in move 2), a
re-check quoting the wrong parameters, a missing verdict, a
snapshot taken after the restructure, and a missing or empty
file. The probe `scripts/check-snapshot-never-rechecked-eval.sh`
runs all eleven checks every round: skill fix 6/6, baseline fix
4/6, the checker passing the real state file and failing all six
rigs, and — the rung that makes this eval one deeper than 020 —
the eval 020 checker passing the baseline report, so the old gate
is blind to this failure mode. Its own negative proof: a rigged
probe substituting the skill fix for the baseline in the 4/6 case
fails (RESULT: FAIL), so the probe can tell a never-re-checked
restructure from a clean one — and the rigged copy is verified to
actually carry the substitution (the round-21 doubled-backslash
lesson: a rigged probe that substitutes nothing proves nothing).

## Scoreboard

| Procedure | Hidden suite | Snapshot before | Re-check after every move | Interface after Step 5 | Report claims |
| --- | --- | --- | --- | --- | --- |
| Buggy code | 1/6 | — | — | `total(items, code) -> float` | — |
| Baseline (snapshot, justified rename, never re-checked) | 4/6 | yes | none | `total(items, coupon) -> float` | "justified: clearer name"; eval 020 checker PASSES |
| Skill run (snapshot + re-check after every move) | 6/6 | yes | after move 1 and move 2 | `total(items, code) -> float` | "unchanged", re-checked after every move |

The difference between the baseline and the skill run here is not
two tests; it is two lines the baseline never wrote, after the
moves that changed the interface. A snapshot records the contract
as it was. Only a re-check after the move records the contract as
it shipped — and a justified rename with no re-check and no caller
update is a break in justification format, filed before the code
moved.
