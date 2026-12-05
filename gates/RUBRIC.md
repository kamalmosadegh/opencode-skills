# 50-gate rubric — opencode-quality-fix vs the 5 main competitors

Rubric v2 — 2026-12-05. The original 50 gates (A–J) below are
UNCHANGED. A tie-breaker section (K, 5 gates) was added this day
by Kamal's decision (voice, 2026-12-05): rounds 2–5 all ended in
the same four ceiling ties (C, F, H, I — both sides at 100, where
a +20 lead is mathematically impossible on the original gates),
so the rubric now also measures depth — the work rounds 3–5 built
— on the same 0/10/20 scale, with evidence required from actual
files. No existing gate was weakened and no rival was re-scored
down to make the extension; the K scores below were measured from
the rivals' actual files on the same day
(`gates/scores-extended-2026-12-05.md`).

Scale: 11 categories, 5 gates each. Every gate scores 0, 10, or 20.
Every category scores 0–100. Total is 0–1100 (0–1000 on the
original 50 gates alone).

- 20 = pass, verified from the actual files.
- 10 = partial, or unverified (marked `?` — must be verified by reading
  the actual skill files in the next round).
- 0 = fail, no evidence.

Scoring is strict and honest. Never inflate. A gate scores 20 only when
the evidence is in the files. Popularity (stars, forks, community) is
NOT in these gates: no pre-publish work can change it, so it cannot be
won by testing. The gates measure what the skill IS.

## Stop condition (the loop ends only when all of it holds)

In EVERY category (A–K), our score is at least 20 points above the
best competitor's score in that category. Not the total. Every
category. The ceiling clause: a category also counts as met when
our score is 100 and the best competitor is below 100 (ceiling
reached) — a +20 lead there is impossible by construction, so the
clause says so instead of faking it. The clause does NOT cover a
category where the best rival is also at 100; that is a tie, and
the loop continues.

## Categories and gates

### A. Process — the workflow itself

- A1. Fixed order is defined (clarify, then fix, then restructure)
  with the reason why. Verify: read SKILL.md.
- A2. Every step has an exit criterion. Verify: each step ends with
  "Exit:".
- A3. Triage classifies the problem into named classes. Verify: the
  classes are listed with definitions.
- A4. Fix and restructure are separate changes. Verify: the rule is
  stated and the worked example follows it.
- A5. The process covers the full lifecycle, triage to report. Verify:
  steps exist from intake to final report.

### B. Debugging depth

- B1. Reproduce-first rule: a failing test exists before any edit.
  Verify: the rule is stated and an eval shows it.
- B2. Five-step loop: reproduce, localize, reduce, fix, guard.
  Verify: all five steps are in the skill or a reference.
- B3. Minimal repro is required. Verify: the reduce step exists.
- B4. Root-cause fix, not symptom. Verify: the rule is stated.
- B5. The repro is kept as a permanent regression test. Verify: the
  guard step exists and an eval keeps its repro test.

### C. Requirements clarity

- C1. Ambiguities are listed with what each reading changes. Verify:
  the step exists.
- C2. One-question-at-a-time interview. Verify: the interview guide
  says so.
- C3. Confidence target (~95%). Verify: a number is stated.
- C4. Decisions recorded as ADRs. Verify: ADR format exists and an
  eval uses it.
- C5. Stop rule when still unclear: no silent guessing. Verify: the
  stop rule is stated.

### D. Architecture guidance

- D1. Smells named specifically (god module, circular dependency,
  leaky abstraction, duplicated logic, hidden coupling). Verify: the
  list exists.
- D2. Design target stated (deep modules, small interface, clean
  seam). Verify: the target is written down.
- D3. Measurable improvement criteria. Verify: numbers exist to check
  before/after.
- D4. Public interface stability rule. Verify: the rule is stated.
- D5. Small changes (~100 lines) with tests after each move. Verify:
  both rules are stated.

### E. Verification and evidence

- E1. A verification gate exists. Verify: a checklist gate is in the
  skill.
- E2. Evidence is required (test/build output, not claims). Verify:
  "seems right is never sufficient" or equivalent is stated.
- E3. Full suite must pass with no skips added. Verify: the gate says
  so.
- E4. No test weakened to get green. Verify: the rule is stated.
- E5. A verification script exists and runs. Verify: run it, record
  PASS/FAIL.

### F. Enforcement

- F1. Anti-rationalization table (excuse + rebuttal). Verify: the
  table exists.
- F2. Second review required (fresh eyes or subagent). Verify: the
  step exists.
- F3. Severity labels (Blocker / Should fix / Nit). Verify: the labels
  are defined.
- F4. Red flags list. Verify: the list exists.
- F5. Failure-mode fallbacks (repro cannot be built, tests cannot run,
  requirement stays unclear). Verify: each fallback is stated.

### G. Examples and documentation

- G1. Worked example with real numbers. Verify: an example with
  measured before/after exists.
- G2. Examples section in the skill (official template). Verify: an
  "Examples" section exists.
- G3. README with install and contents. Verify: README exists.
- G4. Scope statement (out of scope). Verify: the scope section
  exists.
- G5. Changelog and versioning. Verify: CHANGELOG exists with
  versions.

### H. Executable material

- H1. References loaded on demand (progressive disclosure). Verify:
  a references/ directory exists and the skill points at it.
- H2. Checklists (debugging, architecture, review, done). Verify:
  the checklist files exist.
- H3. Scripts directory with at least one runnable script. Verify:
  the script runs.
- H4. Evals directory with real cases. Verify: at least one eval case
  exists.
- H5. Eval cases actually run with recorded output. Verify: the eval
  file records measured before/after output.

### I. Installability and portability

- I1. Frontmatter in place (drop-in ready). Verify: SKILL.md starts
  with name + description frontmatter.
- I2. Description states what the skill does and when to use it.
  Verify: the description carries trigger phrases.
- I3. Install instructions for OpenCode. Verify: the command is in
  the README.
- I4. Install instructions for at least 3 other agents. Verify: the
  commands are in the README.
- I5. Router, meta-skill, or trigger list so the agent loads the skill
  at the right time. Verify: a router file or a trigger list exists.

### J. Packaging and proof

- J1. LICENSE file exists. Verify: the file exists.
- J2. Permissive license (MIT or equivalent). Verify: the license
  text.
- J3. Version history beyond v1. Verify: CHANGELOG has more than one
  version.
- J4. More than one eval case. Verify: count the eval directories.
- J5. A second, independent proof the skill works (a second eval on a
  different problem class). Verify: the eval record exists.

### K. Depth — tie-breakers (added 2026-12-05, Kamal's decision)

These five gates measure depth — the work rounds 3–5 built — on the
same 0/10/20 scale, with evidence required from actual files. They
exist because the original 50 gates end in ceiling ties (both sides
at 100) that no further work on the original gates can break.

- K1. Pressure scenarios — baseline (no skill) vs skill on a hidden
  test suite, scored by the gap.
  - 20 = at least two pressure scenarios in different bug classes,
    each with a seeded bug, a hidden test suite, and recorded buggy /
    baseline / skill scores from real runs.
  - 10 = at least one pressure scenario exists as a test case (a
    prompt, fixture, or eval case), but without the full seeded-bug
    + hidden-suite + recorded-gap structure.
  - 0 = no pressure scenario exists.
  Verify: read the eval/scenario files and the recorded scores.
- K2. Mutation checks — verification that actually fails when the
  code is deliberately broken.
  - 20 = mutation checks EXECUTED and recorded on at least two
    verification surfaces (e.g. product code and a script, router,
    or validator), each naming the failing tests and showing the
    file restored.
  - 10 = a mutation check is specified (a skill instruction or a
    script) but no executed record with failing-test names is
    checked in. A "mentally mutate" instruction counts as
    specified, not executed.
  - 0 = no mutation check specified anywhere.
  Verify: read the eval records and the scripts.
- K3. Routing self-tests — trigger accuracy on positive and negative
  prompts.
  - 20 = a routing self-test exists with positive AND negative
    prompts, results recorded (a checked-in file, a CI record, or
    a README record), run by a script.
  - 10 = a routing test, trigger-eval procedure, or test harness
    exists, but it lacks negative prompts or has no recorded
    results checked in.
  - 0 = none.
  Verify: read the eval files and the recorded results.
- K4. Skill-size enforcement — an automated size limit that is
  actually run.
  - 20 = an automated size check exists (script or CI) AND every
    skill file passes the limit, verified by measuring the files.
  - 10 = a size limit is stated but no automated check enforces it.
  - 0 = no size limit is stated.
  Verify: read the check script; measure the skill files
  (`wc -c` / `wc -l`).
- K5. Session-start equivalents — a verified injection point that
  survives compaction.
  - 20 = a session-start injection exists with the hook name
    verified from an official source, gated so it only fires while
    work is in flight, AND it survives compaction (file-based state
    or re-injection on compacting).
  - 10 = a session-start mechanism exists, but the hook is
    unverified, or it is not wired by default, or it does not
    survive compaction, or it is not gated.
  - 0 = none.
  Verify: read the hook/plugin files; verify the hook name against
  the harness's official docs.
