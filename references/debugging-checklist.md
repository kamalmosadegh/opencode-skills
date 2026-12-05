# Debugging checklist

Use this checklist for Step 3 of the skill. Work the steps in order.
Do not skip ahead.

## The five steps

### 1. Reproduce

- Write a test that fails on the current code and passes on correct code.
- If no test harness exists, write a minimal script that prints the wrong
  behavior and exits non-zero.
- Record the exact input, the expected output, and the actual output.

### 2. Localize

- Read the exact code path that produces the behavior.
- Trace the data from input to wrong output. Name the line where the
  value first goes wrong.
- Do not guess from the symptom. Do not fix the first suspicious line.

### 3. Reduce

- Shrink the repro to the smallest input that still fails.
- Remove setup, data, and branches that do not change the failure.
- A minimal repro makes the root cause visible and the fix reviewable.

### 4. Fix

- Change the root cause only.
- Make the smallest change that makes the repro pass.
- Do not refactor in the same change as the fix.

### 5. Guard

- Keep the repro as a permanent regression test.
- Name it after the bug: what failed, not how it was fixed.
- Place it next to the tests for the module it guards.

## Stop-the-line rule

When a fix breaks another test, or the repro passes before any change,
stop. The repro is wrong, the bug is elsewhere, or the problem was not
triaged correctly. Re-triage before continuing.

## Retry bound

A fix attempt that fails counts. After 3 failed fix attempts, stop
fixing: re-triage from Step 1, question whether the architecture is
the problem, and escalate to the user with what was tried and what
each attempt showed. A debugging loop with no bound grinds forever;
the bound is what ends it.

## Never

- Never weaken, skip, or silence a test to make a fix pass.
- Never fix a symptom and call it the root cause.
- Never claim a fix is verified when the suite did not run.
