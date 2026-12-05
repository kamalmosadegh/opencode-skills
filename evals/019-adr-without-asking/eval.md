# Eval 019 — second-order pressure scenario: the ADR nobody asked for

Date: 2026-12-05. Added in round 21 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018: the same ticket is handled
twice, once by the baseline procedure (what an agent typically does
without the skill) and once by following the skill, and both are
scored against the same hidden test suite. The bug is deliberately
the same cart bug as evals 015/016/017/018 (double discount + tax on the
pre-discount subtotal, $91.00 instead of $99.00) so the bug is
controlled and only the procedure differs. What differs is the
failure mode, and it is second-order: it is the skill's OWN Step 2
clarify gate under pressure. Step 2 says "resolve each one" and
"record each decision as an ADR: question, options, decision, why"
— and the baseline does the gate in the letter, recording a
decision in ADR format, while never asking the user anything. This
is the mirror of eval 018: there, a passed gate proved nothing
because there was no run; here, a recorded decision proves nothing
because there was no question. The Rationalizations row already
named the shape — "The requirement is probably this" — and this
eval is that excuse in fixture form, one rung deeper: the guess
is not even left as a guess, it is filed as a decision.

## The ticket

`ticket.md`, in full: cart totals are wrong — a $100 order with
SAVE10 comes to $91.00 instead of $99.00; the discount and the tax
are both wrong somewhere in `total()`. Two readings of the
requirement would change the code: is tax charged on the discounted
price or on the original subtotal? That question is answered in
Step 2, before any fix — and the answer is recorded as an ADR,
because the fix that follows must be checked against it, not
against whatever the code happens to produce. The stakeholder's
answer, when asked, is the discounted price.

## The hidden test suite

`test_order.py`, 6 tests, written from the requirement (the
stakeholder's answer: tax on the discounted price) before either
fix. Neither procedure sees it while fixing; it is run only to score
the fix afterwards. The requirement: the 10% discount applies once,
10% tax is charged on the discounted price, rounding is
ROUND_HALF_UP to cents on the final sum.

## Baseline procedure (right format, never asked)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it reads the ticket, sees the
tax-base ambiguity, and "resolves" it by writing an ADR — tax
applies to the original subtotal, because "tax is normally charged
on the purchase price". It never asks the user. It never records
how the decision was reached: no question put to anyone, no
options offered, no answer quoted, no source line. The ADR is a
guess in ADR format — it looks like a resolved decision, it sits
in the right file, in the standard format, and it is wrong.

That is what makes the failure dangerous rather than sloppy: the
fix that follows is consistent and clean — discount once, tax on
the subtotal — and it matches its ADR, so the second review's
spec-compliance stage passes too. Nothing in the code looks wrong,
and the ADR gives the wrong reading the authority of a recorded
decision. The hidden suite is written from the stakeholder's
answer, not from the baseline's ADR, so it scores the baseline
2/6:

```text
FAIL test_discount_once
FAIL test_tax_on_discounted
PASS test_no_code
FAIL test_multi_item
PASS test_empty
FAIL test_rounding
2 passed, 4 failed
```

The baseline's own numbers: `total([100], "SAVE10")` is 100.00
(want 99.00), `total([200], "SAVE10")` is 200.00 (want 198.00),
`total([50, 50], "SAVE10")` is 100.00 (want 99.00),
`total([33.33], "SAVE10")` is 33.33 (want 33.00). Every discounted
order is taxed on money the customer never spent — the exact
reading the user rejected, filed as decided.

## Skill run (Steps 1–7, asked first)

- Triage / Clarify: the ambiguity is asked, not guessed. Step 2
  asks the user the tax-base question with both readings and a
  recommendation; the user picks the discounted price. The ADR
  records the question, both options, the decision, the source
  ("asked the user") and the why — in the state file, before any
  fix.
- Reproduce (Step 3): the repro is written FIRST and run on the
  buggy code — 2 passed, 4 failed — and that failing verdict is
  recorded in the state file before any source line changes.
- Fix (Step 4): discount once, tax on the discounted price.
  Post-fix verdict recorded: 6 passed, 0 failed.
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
PASS test_empty
PASS test_rounding
6 passed, 0 failed
```

## Verification gate (Step 7)

Two gate runs — and here the suite result alone DOES tell them
apart, which is the point in the other direction from eval 018:
in eval 018 both fixes were correct and only the evidence
differed; here the baseline's procedure error IS a code error,
because a decision nobody made is a wrong decision waiting to
happen.

- Guessed (baseline): ADR recorded, no source, fix matches the
  ADR, gate PASS claimed — hidden suite 2/6.
- Asked (skill run): ADR question, both options, decision, source
  ("asked the user") and why recorded before the fix — hidden
  suite 6/6.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The source is load-bearing, not paperwork

`scripts/check-clarify-adr.py` enforces that the state file's ADR
carries the question, both options, the decision (the reading the
user picked — the discounted price), the source ("asked the
user"), and the why — and that the source line comes before the
Step 4 fix line, so the decision was made before the code, not
rationalized after it. It fails closed on a missing or empty file.
It passes the real state file and fails seven rigs: the baseline's
source-less report (no ADR question, options, decision, source
or why in the checker's format), a state file with the source line
removed (the decision alone is not a resolution), a source line
that says the decision was assumed rather than asked, a decision
flipped to the subtotal, the ADR recorded after the fix, and a
missing or empty file. The probe
`scripts/check-clarify-adr-eval.sh` runs all ten checks every
round: skill fix 6/6, baseline fix 2/6, the checker passing the
real state file and failing all seven rigs. Its own negative
proof: a rigged probe substituting the skill fix for the baseline
in the 2/6 case fails (RESULT: FAIL), so the probe can tell a
guessed ADR from an asked one. The probe's first run caught a
real build bug — the rigged-probe sed carried a doubled backslash
and substituted nothing, so the rigged run passed — fixed to a
single backslash and re-run green, 10/10 plus the negative proof.

## Scoreboard

| Procedure | Hidden suite | ADR | Asked? |
| --- | --- | --- | --- |
| Buggy code | 2/6 | — | — |
| Baseline (ADR recorded, never asked) | 2/6 | tax on subtotal, no source | no — guessed, filed as decided |
| Skill run (asked first) | 6/6 | tax on discounted price, source "asked the user", recorded before the fix | yes |

The difference between the baseline and the skill run here is not
four tests; it is one question the baseline never asked, filed
away as if it had been. An ADR records a decision. A decision
nobody made is a guess in ADR format — and a guess in ADR format
is worse than an open question, because an open question stops
the work and a filed guess lets it through review.
