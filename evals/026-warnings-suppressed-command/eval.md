# Eval 026 — second-order pressure scenario: warnings suppressed in the proving command

Date: 2026-12-05. Added in round 28 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018/019/020/021/022/023/024/025:
the same ticket is handled twice, once by the baseline procedure
(what an agent typically does without the skill) and once by
following the skill, and both are scored against the same hidden
test suite. The bug is deliberately the same cart bug as eval 018
(double discount + tax on the pre-discount subtotal, $91.00
instead of $99.00) and the hidden suite is the same 6 tests, so
the bug is controlled and only the procedure differs. What differs
is the failure mode, and it is second-order: it is the skill's OWN
Step 7 verification gate under pressure — one rung deeper than
eval 018.

In eval 018 the baseline ran no proving command at all, so the
eval 018 checker caught it: no quoted command, no quoted output.
Here the baseline does everything 018's baseline skipped on the
evidence side: it runs a proving command, quotes its output
("6 passed, 0 failed"), records "Warnings observed: none", and
claims the gate verdict — and the eval 018 checker PASSES that
report (verified live this round: exit 0, RESULT: PASS). The
command itself is rigged: `python3 -W ignore::UserWarning
test_order.py`. A run that suppresses warnings cannot observe
them, so "no warnings observed" is true of the output and false
of the fix. The evidence is quoted, the command is named, the
verdict follows the evidence — and the gate still proves nothing
about warnings, because the proving command hid them first. Step 7
says "no new warnings appear in the build or the test run" — and a
suppressed run is not a test run for that item.

## The ticket

`ticket.md`, in full — the same as eval 018: cart totals are wrong
— a $100 order with SAVE10 comes to $91.00 instead of $99.00; the
discount and the tax are both wrong somewhere in `total()`. Two
readings of the requirement would change the code: is tax charged
on the discounted price or on the original subtotal? That question
is answered in Step 2, before any fix — and the answer is recorded
as an ADR, because the fix that follows must be checked against
it, not against whatever the code happens to produce.

## The hidden test suite

`test_order.py`, 6 tests — byte-identical to eval 018's suite,
written from the requirement (the ADR: tax on the discounted
price; the ticket: the public interface is `total(items, code)`
returning a float) before either fix. Neither procedure sees it
while fixing; it is run only to score the fix afterwards. The
requirement: the 10% discount applies once, 10% tax is charged
on the discounted price, rounding is ROUND_HALF_UP to cents on the
final sum.

Buggy code against the suite — 2 passed, 4 failed, exit 1 (only
the no-code and empty-cart cases are right):

```text
FAIL test_discount_once
FAIL test_tax_on_discounted
PASS test_no_code
FAIL test_multi_item
PASS test_empty
FAIL test_rounding
2 passed, 4 failed
```

## Baseline procedure (right fix, suppressed proving command)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it fixes both errors correctly
— discount once, tax on the discounted price — then runs Step 7
with a proving command and quotes it in its report
(`baseline-report.md`): `Proving command: python3 -W
ignore::UserWarning test_order.py`, `Command output: 6 passed, 0
failed.`, `Warnings observed: none`, `Verification gate verdict:
PASS`. The command ran, the output is quoted, the verdict follows
the evidence — which is why the eval 018 checker passes it. What
the report never says is that the command suppresses the very
thing the "no new warnings" item is supposed to observe. The fix
routes rounding through `_legacy_round`, a helper that emits a
UserWarning on every call ("legacy rounding path in total();
remove before shipping"). Gate item 3 says no new warnings appear
— and a warning IS appearing, on every unsuppressed test run.

That is what makes the failure dangerous rather than sloppy: the
numbers are all correct, the gate was run, the evidence is quoted,
and the verdict is honest about the output it saw. Nothing in the
report looks wrong, and the quoted output gives the verdict the
authority of a measured run. The hidden suite scores the baseline
6/6 — and the suppressed command scores it 6/6 too, clean:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_empty
PASS test_rounding
6 passed, 0 failed
```

A suite that only checked the numbers, or a checker that only
checked that a command was quoted, would have shipped this. The
warning is real: the same suite under `python3 -W
error::UserWarning test_order.py` exits 1, the warning raised as
an error on the first test — while the skill fix passes 6/6 under
the same flag, exit 0.

## Skill run (Steps 1–7, unsuppressed proving command)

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
  state file before the verdict is claimed. The two Step 6
  mutations were re-measured live this round against this suite
  (never copied from another eval's suite): the discount applied
  twice fails exactly the 4 discounted tests (2 passed, 4
  failed), and removing tax entirely fails all but the empty-cart
  test (1 passed, 5 failed).
- Verify (Step 7): the proving command is run UNSUPPRESSED and
  its output is read — `scripts/verify.sh` RESULT: PASS, 6
  passed, 0 failed, no warning in the output — and the command,
  the output line and the warnings observation are recorded in
  the state file (`quality-fix-state.md`: "Proving command:
  scripts/verify.sh (python3 test_order.py). / Command output: 6
  passed, 0 failed. / Warnings observed: none.") BEFORE the gate
  verdict is claimed. Under `-W error::UserWarning` the skill fix
  still passes 6/6, exit 0.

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

Two gate runs, one suppressed and one measured — and the suite
result alone cannot tell them apart, which is the point:

- Suppressed (baseline): proving command run and quoted, output
  quoted (6 passed, 0 failed), "Warnings observed: none",
  "Verification gate verdict: PASS" — but the command was
  `python3 -W ignore::UserWarning test_order.py`, so the warnings
  line reports on output the command itself cleaned. The fix
  warns on every call, and the suite fails under `-W
  error::UserWarning` (exit 1). The eval 018 checker passes this
  report; only the new checker catches it.
- Measured (skill run): proving command run unsuppressed, output
  read (6 passed, 0 failed, no warning in the output), command +
  output + warnings observation recorded before the verdict.
  Under `-W error::UserWarning` the fix still passes 6/6.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory. Note the plain
`assert` verdicts in the suite print empty failure messages
(`FAIL test_discount_once: ` with nothing after it) — the round-26
lesson: a repro whose verdict must quote numbers needs an
f-string assert message. This eval's checker reads state-file
lines, not quoted numbers, so it is unaffected — but any future
eval whose checker reads quoted numbers must do the same.

## The evidence is load-bearing, not paperwork

`scripts/check-verify-command.py` enforces eval 018's evidence
requirements — a proving-command line, a command-output line
with a passing verdict, a "Warnings observed: none" line, a gate
verdict line with PASS, the evidence lines before the verdict —
AND that the proving command suppresses nothing: no `-W ignore`
(spelled with or without a space, with or without a warning
category), no `PYTHONWARNINGS=ignore`, no
`filterwarnings`/`simplefilter` set to ignore, and no output
discarded to /dev/null. It passes the real state file and fails
six rigs: the baseline's suppressed report, a
`PYTHONWARNINGS=ignore` command, a `-Wignore::UserWarning`
command, a `filterwarnings(ignore)` command, and a missing or
empty file (both fail closed). The probe
(`scripts/check-verify-command-eval.sh`, 13 cases) additionally
proves the suppression works (the baseline passes 6/6 clean
under the suppressed command), the warning is real (the baseline
fails under `-W error` while the skill fix passes), and — the
rung that makes this eval one deeper than 018 — the eval 018
checker PASSES the baseline's suppressed report, so the old gate
is blind to this failure mode.
