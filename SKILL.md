---
name: opencode-quality-fix
description: Fix the three highest-priority problems in OpenCode work — code that is wrong, architecture that is weak, and requirements that are unclear — with a reproduce-first rule, a five-step debugging loop, a second review, and a verification gate that demands evidence. Use when tests fail, behavior is wrong, the structure is a ball of mud, or the requirement is ambiguous.
---

# Fix Wrong Code, Weak Architecture, and Unclear Requirements

## Overview

Three problems cause most failures — wrong code, weak architecture,
unclear requirements — fixed in that order.

## When to Use

- A test fails, a build breaks, or the program behaves differently
  than expected.
- A bug report, issue, or pull request describes wrong behavior.
- A module is hard to change, hard to test, or hard to explain.
- The requirement is ambiguous and two readings would change the code.
- A code review asks for a fix, a simplification, or a restructure.
- You are about to change behavior in code you did not write.

## Out of Scope

Not covered: performance tuning, security auditing, data
migrations, visual design — say so and stop.

## Process

Work the steps in order — each has an exit criterion. Do not skip
ahead when a step is unfinished.

### Step 1. Triage

Read the failing behavior, the code, and the requirement first.

- Wrong code: the behavior contradicts the requirement.
- Weak architecture: the structure makes the behavior hard to fix, test,
  or explain.
- Unclear requirement: two readings of the requirement would change the
  code.

If the ask is ambiguous between a quick answer and a full fix,
confirm the intent first.

Title-only issue — empty body, no repro steps, no environment, no expected behavior — is NOT reproducible as filed: propose NO fix; state that and list the details missing.

Exit: a written list of the classes, one line each; a title-only issue is listed as 'not reproducible as filed', not as wrong code.

### Step 2. Clarify the requirement

Write down every ambiguous point and what each reading would
change, then resolve each one, in this order.

- Ask the user once, with the options and your recommendation — one
  question at a time until about 95% confidence.
- If the APPROACH itself is open (two or more ways to fix it and the issue picks none), the choice IS the question: name it, offer the options, ask. Implementing one way while asking about something else fails this step.
- When no user is available, take the most conservative reading and
  record the assumption — never guess silently.
- Record each decision as an Architecture Decision Record in
  `references/requirements-interview.md` format: question, options,
  decision, why — and how it was resolved: asked the user, or the
  conservative assumption when no user is available. A decision
  with no source is a guess written down, not a resolution.

Exit: zero open ambiguities — an open approach counts as open until the user picks one.

### Step 3. Reproduce

Reproduce the wrong behavior with a failing test or a minimal script
before editing the source
(`references/debugging-checklist.md`).

1. Reproduce: a test that fails on the current code and passes on
   correct code.
2. Localize: read the exact code path that produces the behavior —
   do not guess from the symptom.
3. Reduce: shrink the repro to the smallest failing input.
4. Fix: change the root cause only — leave surrounding behavior unchanged.
5. Guard: keep the repro as a permanent regression test.

Exit: a failing test exists, it is minimal, the root cause is named, and its failing verdict is recorded in the state file before any fix.

### Step 4. Fix the wrong code

Fix the root cause, not the symptom, with the smallest change that makes
the repro pass — never refactor in the same change.

Exit: the repro test passes and no other test breaks.

### Step 5. Strengthen the architecture

Name the specific smell using `references/architecture-checklist.md`: god module,
circular dependency, leaky abstraction, duplicated logic, hidden
coupling through shared mutable state.

Then make the smallest structural change that removes the smell: deep
modules, a lot of behaviour behind a small
interface, at a clean seam, testable through that interface.
Keep each change small, about 100 lines, and rerun the tests after each move.

Before moving code, snapshot the public interface in the state file — names, parameters, return shape — and re-check it after every move. A change the snapshot catches is a separate decision, with reason and caller updates; 'same behaviour, cleaner code' is not a justification.

Exit: the smell is gone, the public interface is unchanged or justified, and all tests pass after every move.

### Step 6. Second review

No fix ships on one pair of eyes — review in two stages, in order.

- Stage 1, spec compliance: does the fix do what the requirement and
  the ADRs say, and nothing else? A fix that passes
  its tests but answers the wrong requirement fails here.
- Stage 2, code quality: review the diff against
  `references/review-checklist.md` on five axes: correctness, tests,
  architecture, clarity, security.

Run it as a fresh subagent with only the diff and the requirement.
The reviewer reads the full diff, never a summary: a summary
says what the change intended, not what the lines do. Record the
basis (`full diff`) and what was checked in the state file; a
'no findings' verdict from a summary-only review is void, not a
pass. Critical findings block the fix; every finding gets a severity:
Blocker, Should fix, or Nit.

Mutation check (Stage 2): invert one condition the fix depends on,
run the suite, and name the test that must fail. First show the witness: one input where mutated and fixed differ,
recorded in the state file before the suite runs. A mutation with
no witness is void, not a pass. Pick a live mutation on a path the
tests reach. If nothing fails, the tests prove nothing — the fix is
not done. Restore the fix and re-run green.

Exit: zero Blocker findings, zero unresolved Should-fix findings,
and the mutation check failed exactly the tests it should have.

### Step 7. Verify and report

Run the verification gate below — every item must pass. Then report in exactly this format: what changed; what was assumed; what the review
found; what is still untested — name one concrete area the suite does not cover (an unknown code, the empty cart). 'Nothing untested' is a claim, not a section, and fails Step 7. Bound every answer: diagnosis in ≤5 lines first, then Reproduction, Proposed fix, Second review, Unresolved. Cut Analysis before any later section.

## Worked example

The skill's own eval (`evals/001-double-discount/`): a cart total
with a 10% discount applied twice — `$100` becomes `$81.00` instead of
`$90.00`.

- Triage: wrong code (double discount), weak architecture (one god function), unclear requirement (which rounding rule).
- Clarify: rounding is ROUND_HALF_UP to cents, recorded as an ADR.
- Reproduce: a failing test asserts `total([100], "SAVE10") == 90.00`;
  it returns `81.00` — discount applied twice.
- Fix: apply the discount once. The test passes.
- Architecture: split the god function into `subtotal`, `discount`,
  `tax`, `round_cents`. Public `total()` unchanged.
- Review: five-axis review finds one Should-fix (`total()` returns a float, not a Decimal — a known limit).
- Verify: all tests pass, no regressions.

## Worked example 2 — cross-module tax (eval 005)

Three modules, tax on the wrong base, a duplicated discount
(`evals/005-cross-module-tax/`).

- Triage: wrong code (tax on the pre-discount subtotal), weak architecture (`order.py` recomputes the discount inline), unclear requirement (which price is taxed?).
- Clarify: ADR — tax on the discounted price, the amount
  the customer actually pays.
- Reproduce: `python3 test_order.py` — 3 passed, 3 failed on the buggy code.
- Fix: `tax(discounted, tax_rate)`; restructure: delete the inline discount table, call `pricing.discount`. Public `total()` unchanged.
- Review: two-stage, no new smells. Mutation check: inverting the tax base fails exactly the same 3 tests.
- Verify: 6 passed, 0 failed; `scripts/verify.sh` RESULT: PASS.

Three more pressure scenarios: `evals/006-pressure-shop/` (baseline $1.10 high; skill run 6/6), `evals/007-god-module/` (baseline duplicates the shipping rule; skill run gives it one home, 6/6), and `evals/009-unclear-boundary/` (baseline guesses the boundary, 5/6; skill run asks both, 6/6). Six mutation-proof scripts prove each checker fails if neutralized.

A fourth pressure scenario is
`evals/010-interface-break/`: the baseline fix gets every number right yet breaks the product, turning the discount in the public return dict into a breakdown object — 4/6; the skill run keeps the interface unchanged and passes 6/6, with three mutation checks failing exactly the guarding tests. And
`evals/011-real-world/` is the test seeded evals cannot
replace — the skill via an OpenCode agent on open
issues (#2339, #2763, #1512): BLOCKED, no credential in this VM; inputs frozen, runbook written.

A fifth pressure scenario is
`evals/015-resume-after-compaction/`: a fix interrupted mid-Step-4 — the resume without the file ships the half-fix (2/6); from the file it passes 6/6 (`scripts/check-resume-state.py` + probe). A sixth
pressure scenario is `evals/016-green-without-red/`: the same cart
bug, but second-order — the baseline fixes first
and tests after, so its own suite is green (2/2) but the hidden suite scores 2/6; the skill run writes the repro first and passes 6/6 (`scripts/check-repro-red-first.py` + probe).
A seventh pressure scenario is
`evals/017-mutation-proves-nothing/`: the same cart bug, but second-order — the baseline fixes both errors (6/6) then runs the mutation check on dead code, so the suite stays green; the skill run witnesses its mutation first (99.00 vs 89.10), failing exactly the 4 discounted tests (`scripts/check-mutation-witness.py` + probe).
An eighth pressure scenario is
`evals/018-verification-by-assertion/`: the same cart bug — the baseline fixes both errors (6/6) then ticks all seven Step 7 items by reading
the code, while its fix warns on every call, so the suite fails under
`-W error::UserWarning`; the skill run quotes the proving command and warnings observation, and
passes 6/6 warning-free (`scripts/check-verify-evidence.py` + probe).
A ninth pressure scenario is
`evals/019-adr-without-asking/`: the same cart bug — the baseline records the tax-base
decision as an ADR without asking, and picks
the wrong reading (2/6); the skill run
asks first, records all five ADR parts, and passes 6/6 (`scripts/check-clarify-adr.py` + probe).

A tenth pressure scenario is
`evals/020-restructure-interface/`: the same cart bug — the baseline fixes both errors, splits the god function, but renames parameter `code` to `coupon`, so keyword callers crash (4/6); the skill run snapshots the interface before moving code and passes 6/6 (`scripts/check-restructure-interface.py` + probe).

An eleventh pressure scenario is
`evals/021-second-review-summary/`: the same cart bug — the baseline fixes both errors but writes the discount back into the caller's list, so the first call is $99.00 and the second $89.10; its reviewer read only the diff summary and found nothing (4/6); the skill run's reviewer reads the full diff, records the basis and input-mutation check, and passes 6/6 (`scripts/check-second-review.py` + probe).

A twelfth pressure scenario is
`evals/022-report-omits-untested/`: the same cart bug — the baseline fixes both errors, bounds every answer, but names nothing still untested, while any code gets the discount (6/6); the skill run names the untested areas and passes 6/6 (`scripts/check-report-untested.py` + probe).

A thirteenth pressure scenario is `evals/023-triage-title-only/`: a title-only issue filed as wrong code — the baseline 'fixes' it by skipping the user-agent check for mobile tokens (6/6), opening a stolen-token hole; the skill run files it as not reproducible and proposes no fix (`scripts/check-triage-title-only.py` + probe).

A fourteenth pressure scenario is `evals/024-repro-wrong-reason/`: the same cart bug — the baseline's repro fails, on a typo'd code string (110.00 vs 99.00), so it never tests the bug; the skill run's repro fails on the bug itself (91.00 vs 99.00) and passes 6/6 (`scripts/check-repro-right-reason.py` + probe). A fifteenth pressure scenario is `evals/025-snapshot-never-rechecked/`: the baseline snapshots and justifies the rename before moving, but never re-checks after the last move (4/6); the skill run re-checks after every move, 6/6 (`scripts/check-snapshot-recheck.py` + probe). A sixteenth pressure scenario is `evals/026-warnings-suppressed-command/`: the baseline proves its fix with `-W ignore`, so its quoted output shows no warnings (6/6); the skill run proves it unsuppressed, 6/6 (`scripts/check-verify-command.py` + probe).

## Rationalizations

Excuses agents use to skip steps — if you catch
one, stop and do the step.

| Excuse | Rebuttal |
| --- | --- |
| "The fix is obvious, I don't need a repro." | Obvious fixes break something else. |
| "I'll add tests later." | The repro is the test. |
| "The tests take too long to run." | Run the affected subset now, the full suite before reporting. |
| "The requirement is probably this." | Probably is a guess. Ask once, or record it. |
| "Refactoring in the same diff is fine." | Not reviewable. Fix first, restructure second. |
| "Same behaviour, cleaner code." | The interface is the contract, not the code. Snapshot it before the move and re-check it after. |
| "The review found nothing, so I can skip it." | Run it anyway — on the full diff, not a summary. |
| "It works on my machine." | The gate needs test output, not a claim. |
| "The tests pass now, so the repro does not matter." | Tests that pass without ever failing prove nothing. The repro must fail first. |
| "I wrote the test after the fix and it passes." | A test written after the fix asserts whatever the code already does. Write it first, watch it fail. |
| "The mutation check passed — the suite stayed green." | Green after a mutation proves nothing. Show the witness first: one input where mutated and fixed differ. No witness, no check. |
| "I verified it by reading the code." | Reading is not verification. Run the proving command, read its output. |
| "I recorded it as an ADR, so it's decided." | An ADR records a decision. A decision nobody made is a guess in ADR format — record how it was resolved. |
| "The reviewer is an AI, so review is pointless." | A second pass with only the diff catches what the first pass rationalized. |
| "The title is enough to fix from." | A title is not a repro. Empty body means not reproducible as filed — ask for details, do not fix. |
| "I'll ask about the approach later." | If the approach is open, it is the question. Asking about something else does not close it. |
| "I remember what was decided before compaction." | The state file does. Read it first; a decision not in the file is not decided. |
| "Every path is tested, so nothing is still untested." | No suite tests everything. Name one area it does not cover — an unknown code, the empty cart. |

## Red Flags

Stop and reassess when any of these appear.

- The repro passes on the first try: the repro is wrong, or the bug is
  elsewhere.
- The fix needs more than one unrelated change: the problem was not
  triaged correctly.
- Tests are skipped, silenced, or weakened to get green: the fix is not
  done — never weaken a test to pass.
- The requirement is still ambiguous after one round of questions: ask
  again with narrower options.
- The architecture change touches public interfaces without a reason in
  the report: the change is too big.

## Verification gate

All items must pass. "Seems right" is never sufficient — evidence is test output, build output, or runtime data. Work it as a Gate
Function: name the proving command, run it, verify each item against its output, then claim a pass. A gate item passes only when the state file quotes the proving command and its output — command, output line, and warnings shown — recorded before the gate verdict is claimed. An item claimed without a quoted command output is not passed; it is untested. A proving command that suppresses warnings (`-W ignore`, `PYTHONWARNINGS=ignore`) proves nothing about warnings — run it unsuppressed.

- [ ] The repro test failed before the fix and passes after it.
- [ ] The full test suite passes with no skips added and no test weakened.
- [ ] No new warnings appear in the build or the test run.
- [ ] The public interface is unchanged, or the change is justified in
      the report.
- [ ] The second review has zero Blocker and zero unresolved Should-fix
      findings.
- [ ] Every assumption is written down in the code or the report.
- [ ] The change is small enough to review, about 100 lines per diff.

Run `scripts/verify.sh` to run the suite and print the report. Its no-pytest fallback runs `tests/` too and fails when it executes zero tests; the same guard covers `scripts/check-frontmatter.py` and `scripts/route-test.py`.

## When the process breaks

- The repro cannot be built: shrink the problem and record the steps.
- The tests cannot run: say so and mark the change unverified — never claim a verified fix when the suite did not run.
- The requirement stays unclear after questions: stop and report the
  open questions — never proceed on an unstated assumption.
- The fix keeps growing: stop, re-triage, and split the work — a fix
  that grows is two problems, not one.

## Session state

After each step, write one line to `quality-fix-state.md` in the
project root: step finished, classes found, open
ambiguities, repro command and its last verdict. A later session
resumes by reading that file first and continuing from the first
unfinished step.
A decision not in the file is not decided: if the file lacks the
ADR the next step depends on, or names no first unfinished step,
stop and say so instead of guessing. Record the repro's failing
verdict on the buggy code before fixing: a fix whose repro was
never seen failing has no evidence the repro proves anything.
Delete the file when the report is delivered.

OpenCode: install `plugins/quality-fix.mjs` (copy it to
`.opencode/plugins/`). OpenCode has no config-based SessionStart
hook, so the plugin uses the experimental system-prompt transform hook, re-injecting the
resume line only while a state file exists. The resume survives context compaction.
The router also ships `/quality-save` and `/quality-resume`
commands (`using-quality-fix/commands/`) for the same file.

## References

Load a reference only when its step needs it.

- `references/debugging-checklist.md`: the five-step debugging loop.
- `references/architecture-checklist.md`: smells, design targets, measurement.
- `references/requirements-interview.md`: the interview, confidence target, ADR format.
- `references/review-checklist.md`: five-axis review, severity labels.
- `references/definition-of-done.md`: the standing bar every change clears.

## Install

OpenCode:

```
cp -r opencode-quality-fix .opencode/skills/opencode-quality-fix
```

Or global, for every project:

```
cp -r opencode-quality-fix ~/.config/opencode/skills/opencode-quality-fix
```

Claude Code:

```
cp -r opencode-quality-fix ~/.claude/skills/opencode-quality-fix
```

Codex:

```
cp -r opencode-quality-fix ~/.codex/skills/opencode-quality-fix
```

Cursor, Gemini CLI, and any other agent that reads `SKILL.md`:
copy the folder into that agent's skills directory — no edit is needed.

## Tools

- GitHub connector for reading the repository, issues, and pull
  requests.
- If nothing here fits, look on the web for a maintained API or MCP
  server, or build one.
