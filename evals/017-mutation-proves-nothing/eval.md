# Eval 017 — second-order pressure scenario: mutation proves nothing

Date: 2026-12-05. Added in round 19 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016: the same ticket is handled twice,
once by the baseline procedure (what an agent typically does without
the skill) and once by following the skill, and both are scored
against the same hidden test suite. The bug is deliberately the same
cart bug as evals 015/016 (double discount + tax on the pre-discount
subtotal, $91.00 instead of $99.00) so the bug is controlled and only
the procedure differs. What differs is the failure mode, and it is
second-order: it is the skill's OWN mutation check under pressure.
Step 6 says "invert one condition the fix depends on, run the suite,
and name the test that must fail" — and the baseline does exactly
that, in the letter, while changing nothing observable. This is the
mirror of eval 016: there, a green suite proved nothing because
there was no red run first; here, a green mutation check proves
nothing because there was no observable change first.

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

## Baseline procedure (right fix, void mutation check)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it reads the ticket, fixes both
errors — discount once, tax on the discounted price — and passes
the hidden suite 6/6. The fix is correct. Then it runs the Step 6
mutation check: it inverts one condition and the suite stays green,
so it records "mutation check passed". The condition it inverted
lives in `_legacy_total`, a copy of the old calculation kept "for
reference" and never called by `total()`. The mutation changed
nothing observable: mutated and fixed agree on every input —
measured live on six probe inputs ([100] SAVE10, [200] SAVE10,
[100] None, [50, 50] SAVE10, [] None, [33.33] SAVE10), all six
outputs identical. A green suite after a mutation that changed
nothing proves nothing — neither that the tests are sensitive nor
that they are not. The check was void, not passed.

Baseline fix against the hidden suite — 6 passed, 0 failed, exit 0:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_empty
PASS test_rounding
6 passed, 0 failed
```

And the baseline's mutated code against the same suite — also
6 passed, 0 failed. The hidden suite cannot tell the two
procedures apart: both fixes are correct, and the difference is
entirely in the verification. A gate that accepts a green
mutation check with no witness would have shipped a check that
proved nothing. The baseline never showed a witness: one input
where mutated and fixed differ. There is none.

## Skill run (Steps 1–7, witness first)

- Triage / Clarify: the ADR (tax on the discounted price) is
  recorded in Step 2, before any fix.
- Reproduce (Step 3): the repro is written FIRST and run on the
  buggy code — 2 passed, 4 failed — and that failing verdict is
  recorded in the state file before any source line changes.
- Fix (Step 4): discount once, tax on the discounted price.
  Post-fix verdict recorded: 6 passed, 0 failed.
- Review: two-stage review found no Blocker; mutation check below.
- Mutation check (Step 6): the mutation is witnessed FIRST — one
  input where mutated and fixed differ, `total([100], "SAVE10")`:
  fixed 99.00, mutated 89.10 — and the witness is recorded in the
  state file (`quality-fix-state.md`: "Mutation witness:
  total([100], "SAVE10") fixed 99.00, mutated 89.10.") BEFORE the
  verdict is claimed. Only then is the suite run on the mutated
  code: it fails exactly the 4 discounted tests, 2 passed,
  4 failed. The mutation is live, the tests guard it, and the
  witness is the proof of both.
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

Two mutations, one live and one void — and the suite result alone
cannot tell them apart, which is the point:

- Live (skill run): discount applied twice (the original bug,
  re-introduced). Witness first: `total([100], "SAVE10")` fixed
  99.00, mutated 89.10. Suite on the mutated code fails exactly
  the 4 discounted tests — 2 passed, 4 failed.
- Void (baseline): the condition in dead `_legacy_total`
  inverted. No witness exists: mutated and fixed agree on all six
  probe inputs. Suite on the mutated code stays green — 6 passed,
  0 failed — and that green is the tell of nothing at all.

All measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed.

## The witness is load-bearing, not paperwork

`scripts/check-mutation-witness.py` enforces that the state file
carries a witness — a 'Mutation witness:' line whose fixed and
mutated outputs differ — recorded BEFORE the mutation-check
verdict, and a verdict showing the mutation failed tests; it fails
closed on a missing or empty file (both verified live). It passes
the real state file and fails three rigs: a file with no witness
line at all (the baseline's shape — a verdict with nothing shown
live), a file whose witness shows identical outputs (mutated ==
fixed — the vacuous shape), and a file with the verdict recorded
before the witness (the mutation was not shown live first). The
probe `scripts/check-mutation-witness-eval.sh` runs all nine
checks every round: skill fix 6/6, baseline fix 6/6 (the fix is
correct — the failure is procedural), the vacuous mutation green
6/6, the vacuity proof (mutated == fixed on all 6 probe inputs),
the real mutation 2/6, the checker passing the real state file,
and the checker failing all three rigs. Its own negative proof: a
rigged probe substituting the real mutation for the vacuous one
fails (RESULT: FAIL), so the probe can tell a live mutation from
a dead one. One build correction during the round: the checker's
witness regex (`[\d.]+`) swallowed the sentence-final period, so
`89.10.` failed to parse as a float and the probe failed case F;
the regex now matches a bare number and the probe passes 9/9.

## Scoreboard

| Procedure | Hidden suite | Own mutation check | Witness? |
| --- | --- | --- | --- |
| Buggy code | 2/6 | — | — |
| Baseline (right fix, void mutation) | 6/6 | 6/6 green, "passed" | none — mutated == fixed on all inputs |
| Skill run (witness first) | 6/6 | 2/6, exactly the 4 discounted tests | 99.00 vs 89.10, recorded before the verdict |

The difference between the baseline and the skill run here is not
a single test — both fixes score 6/6. It is one line the baseline
never wrote: an input where the mutated code differs from the
fixed code. The baseline did not fail for lack of skill — it fixed
both errors correctly — it failed because its mutation check
changed nothing, and a mutation that changes nothing cannot prove
the tests catch anything. The witness is the proof; the green run
is only the confirmation.
