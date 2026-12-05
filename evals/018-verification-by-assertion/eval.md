# Eval 018 — second-order pressure scenario: verification by assertion

Date: 2026-12-05. Added in round 20 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017: the same ticket is handled
twice, once by the baseline procedure (what an agent typically does
without the skill) and once by following the skill, and both are
scored against the same hidden test suite. The bug is deliberately
the same cart bug as evals 015/016/017 (double discount + tax on the
pre-discount subtotal, $91.00 instead of $99.00) so the bug is
controlled and only the procedure differs. What differs is the
failure mode, and it is second-order: it is the skill's OWN Step 7
verification gate under pressure. Step 7 says "every item must
pass" and "evidence is test output, build output, or runtime data"
— and the baseline does the gate in the letter, ticking all seven
items, while running no proving command at all. This is the mirror
of eval 017: there, a green mutation check proved nothing because
there was no witness; here, a passed gate proves nothing because
there was no run. The Rationalizations row already names it —
"I verified it by reading the code" — and this eval is that excuse
in fixture form.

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

## Baseline procedure (right fix, asserted gate)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it reads the ticket, fixes both
errors — discount once, tax on the discounted price — and passes
the hidden suite 6/6. The fix is correct. Then it runs Step 7: it
reads the fix, decides each gate item passes, and records
"Verification gate: PASS" in its report (`baseline-report.md`),
all seven items ticked, including "No new warnings appear in the
build or the test run". It never runs a proving command — no
command and no output is quoted anywhere in the report.

That matters, because the tick is false: the fix routes rounding
through `_legacy_round`, a helper that emits a UserWarning on
every call ("legacy rounding path in total(); remove before
shipping"). Gate item 3 says no new warnings appear — and a
warning IS appearing, on every test run. Reading the code could
not see it: the warning is runtime behaviour, not source shape.
The warning is even printed in `verify.sh`'s own output when the
baseline suite runs — a run would have caught it. The baseline
never ran one.

Baseline fix against the hidden suite — 6 passed, 0 failed, exit 0,
with the warning in the run's output:

```text
order.py:58: UserWarning: legacy rounding path in total(); remove before shipping
  return _legacy_round(discounted + tax(discounted))
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_empty
PASS test_rounding
6 passed, 0 failed
```

And the baseline's suite under `python3 -W error::UserWarning
test_order.py` — exit 1, the warning raised as an error on the
first test. The hidden suite cannot tell the two procedures
apart: both fixes are correct, and the difference is entirely in
the verification. A gate that accepts a ticked item with no quoted
command output would have shipped a fix that fails its own "no new
warnings" item.

## Skill run (Steps 1–7, evidence first)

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
  state file before the verdict is claimed. The mutation fails
  exactly the 4 discounted tests, 2 passed, 4 failed.
- Verify (Step 7): the proving command is run and its output is
  read — `scripts/verify.sh` RESULT: PASS, 6 passed, 0 failed,
  no warning in the output — and the command, the output line and
  the warnings observation are recorded in the state file
  (`quality-fix-state.md`: "Proving command: scripts/verify.sh
  (python3 test_order.py). / Command output: 6 passed, 0 failed. /
  Warnings observed: none.") BEFORE the gate verdict is claimed.
  Under `-W error::UserWarning` the skill fix still passes 6/6,
  exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0, no
warning in the output:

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

Two gate runs, one asserted and one measured — and the suite
result alone cannot tell them apart, which is the point:

- Asserted (baseline): all seven items ticked, "Verification
  gate: PASS", no proving command quoted, no output quoted. The
  "no new warnings" tick is false: the fix warns on every call,
  and the suite fails under `-W error::UserWarning` (exit 1).
- Measured (skill run): proving command run, output read
  (6 passed, 0 failed, no warning in the output), command +
  output + warnings observation recorded before the verdict.
  Under `-W error::UserWarning` the fix still passes 6/6.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The evidence is load-bearing, not paperwork

`scripts/check-verify-evidence.py` enforces that the state file
carries a proving-command line, a command-output line with a
passing verdict, a "Warnings observed: none" line, and a gate
verdict line with PASS — the evidence lines before the verdict —
and fails closed on a missing or empty file (both verified live).
It passes the real state file and fails four rigs: the baseline's
assertion-only report (no proving command, no quoted output), a
state file with the warnings line removed (the suite result alone
is not the whole gate), a state file with the verdict recorded
before the evidence, and a missing or empty file. The probe
`scripts/check-verify-evidence-eval.sh` runs all ten checks every
round: skill fix 6/6 with no warning in the output, baseline fix
6/6 with the warning visible in the run's output (the fix is
correct — the failure is procedural), the baseline failing under
`-W error::UserWarning`, the skill fix passing under the same
flag, the checker passing the real state file, and the checker
failing all four rigs. Its own negative proof: a rigged probe
substituting the skill fix for the baseline in the warning case
fails (RESULT: FAIL), so the probe can tell a warned fix from a
clean one. The probe passed 10/10 on its first run this round —
no build correction was needed.

## Scoreboard

| Procedure | Hidden suite | Own Step 7 gate | Evidence? |
| --- | --- | --- | --- |
| Buggy code | 2/6 | — | — |
| Baseline (right fix, asserted gate) | 6/6 | PASS, all 7 ticked | none — no command, no output quoted; "no warnings" tick false (warns every call) |
| Skill run (evidence first) | 6/6 | PASS, checked against output | command + "6 passed, 0 failed" + "Warnings observed: none", recorded before the verdict |

The difference between the baseline and the skill run here is not
a single test — both fixes score 6/6. It is three lines the
baseline never wrote: the command it ran, the output it produced,
and what the run showed about warnings. The baseline did not fail
for lack of skill — it fixed both errors correctly — it failed
because it verified by reading, and reading cannot see runtime
behaviour. The quoted output is the proof; the tick is only the
claim.
