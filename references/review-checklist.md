# Review checklist

Use this checklist for Step 6 of the skill. Review in two stages, in
order. Run the review as a fresh subagent with only the diff and the
requirement, or as a separate pass after a break.

## Stage 1: spec compliance

- Does the change do what the clarified requirement and the ADRs say?
- Does it do anything the requirement did not ask for?
- Is every assumption from the clarification step honored in the code?

A fix that passes its tests but answers the wrong requirement fails
here, whatever Stage 2 says.

## Stage 2: code quality — the five axes

### 1. Correctness

- Does the change do what the requirement asks, and nothing else?
- Are the edge cases covered: empty, zero, negative, huge, missing?
- Does the repro test fail before the fix and pass after it?

### 2. Tests

- Is there a regression test for the bug?
- Are the tests meaningful, or do they only assert the new behavior
  without checking the old failure?
- Was any test weakened, skipped, or silenced to get green?

### 3. Architecture

- Is the change small enough to review, about 100 lines?
- Is the public interface unchanged, or is the change justified?
- Did the change remove a smell, or add a new one?
- Is behaviour with its data, behind a small interface?

### 4. Clarity

- Can a stranger read the changed code and explain what it does?
- Are names honest: do they say what the thing is, not what it was?
- Is every assumption written down?

### 5. Security

- Does the change touch user input, auth, secrets, or external data?
- Is input validated at the boundary?
- Are secrets, tokens, or credentials kept out of logs and code?

## Mutation check

Invert one condition the fix depends on, run the suite, and name the
test that must fail. If nothing fails, the tests prove nothing: the
fix is not done. Restore the fix and re-run green before continuing.

## Severity labels

- Blocker: the fix must not ship until this is resolved.
- Should fix: resolve before shipping unless the report justifies
  deferring it.
- Nit: optional polish, never a reason to block.

## Exit

Zero Blocker findings and zero unresolved Should-fix findings. A
review that finds nothing is still a review: record that it ran.
