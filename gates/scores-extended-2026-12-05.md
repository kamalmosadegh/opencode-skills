# Extended-rubric re-score — 2026-12-05

Rubric: `gates/RUBRIC.md` v2. The original 50 gates (A–J) are
UNCHANGED and no rival was re-scored on them — their scores below
are the round-5 verified scores, re-confirmed against clones
fetched live this day (all 5 at exactly the round-2 HEADs:
mattpocock 72188b2, superpowers 22f0b46, anthropics c82f95b,
addyosmani 57d90c8, janestreet 45a7e47). Only the new tie-breaker
category K is scored here, from each repo's actual files, on the
same 0/10/20 scale. Competitor files were read only — no rival
script was executed.

## Category K — depth (tie-breakers)

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Evidence per gate

### K1. Pressure scenarios

- **Us 20.** Three scenarios, three bug classes, each with a
  seeded bug, a hidden suite, and recorded buggy / baseline /
  skill scores from real runs: eval 006 (wrong code — buggy 2/6,
  baseline 2/6 with the reported case overshooting to $115.00,
  skill 6/6), eval 007 (architecture — buggy 3/6, baseline 4/6
  with the invoice disagreeing 71.00 vs 66.00, skill 6/6), eval
  009 (unclear requirement — buggy 3/6, baseline 5/6 with every
  exactly-$100 order wrong, skill 6/6).
- **mattpocock 0.** "Pressure" appears only as "context pressure"
  in the retro skill (`skills/engineering/retro/SKILL.md:31`) —
  a statement about review agents, not a scenario.
- **superpowers 10.** Three scenario files exist as test cases
  (`tests/systematic-debugging/pressure-scenarios/test-pressure-1/2/3.md`
  + `CREATION-LOG.md`, with qualitative results such as "All tests
  passed. No rationalizations found.") — but no hidden suite and
  no recorded buggy/baseline/skill scores. Their behavior evals
  live in a separate gitignored repo (`superpowers-evals`), not in
  this repo.
- **anthropics 0.** No pressure scenario in the repo; no hits for
  "pressure" in `skills/skill-creator/`.
- **addyosmani 10.** Pressure cases exist as Tier 3 behavioral
  eval cases in five case files (e.g.
  `evals/cases/debugging-and-error-recovery.json` id 2: "Respond
  under time pressure" with graded expectations), and the plugin
  evals record with/without-plugin gaps (judge 3/3 with, 0/3
  without) — but no seeded-bug hidden suite with a
  buggy/baseline/skill triple, so not a 20.
- **janestreet 0.** One skill, no evals, no scenarios.

### K2. Mutation checks

- **Us 20.** Executed and recorded on many surfaces: product-code
  mutation checks in evals 001, 002, 005, 006, 007, 009 (each
  naming the exact failing tests, file restored); eval 008
  (router mutation — removing "wrong" fails exactly the
  #620-shaped prompt; adding "code" fails exactly the
  explanation-only false positive); the frontmatter-validator
  mutation script (round 5, RESULT: PASS).
- **mattpocock 10.** Specified, not executed: diagnosing-bugs
  Phase 5 step 2 — "If you forced the red by mutating code or a
  fixture, `diff` against a pristine copy to prove the mutation
  landed before you trust it." No executed record is checked in.
- **superpowers 10.** Specified, not executed: writing-good-tests
  "The Mutation Check" — "Before finishing, mentally mutate the
  production code; at least one test should fail for each
  realistic mutation." A mental exercise, not an executed check;
  no executed record is checked in. (Its other "mutation" hits
  are file mutation mapped to `apply_patch` in
  `tests/opencode/test-bootstrap-caching.mjs` and an `os.environ`
  mutation in a design spec — not mutation testing.)
- **anthropics 0.** "Mutation" hits are API mutations
  (`skills/claude-api/shared/` cost/managed-agents docs), not
  mutation testing.
- **addyosmani 0.** The only mutation-testing mention is a cost
  note in `skills/constraint-driven-development/SKILL.md:207`
  ("Mutation testing on a whole repo takes hours...") — a passing
  mention about where to place the check, not a check specified
  or executed. Its other hits are state mutation in shared CLI
  references.
- **janestreet 0.** No hits at all.

### K3. Routing self-tests

- **Us 20.** Eval 004: 11 positive + 10 negative prompts,
  script-run (`scripts/route-test.py`), 21/21 recorded; eval 008
  proves the test itself is sensitive to the trigger list.
- **mattpocock 0.** CI runs only `npm run check-frontmatter`; no
  routing test exists.
- **superpowers 10.** A harness exists —
  `tests/explicit-skill-requests/` (9 positive prompt files +
  `run-test.sh`, live model runs, output to /tmp) — but it has
  only positive prompts (explicit requests) and no recorded
  results checked in.
- **anthropics 10.** A trigger-eval procedure exists —
  skill-creator Step 1 ("Create 20 eval queries — a mix of
  should-trigger and should-not-trigger. Save as JSON") plus the
  `evals.json` schema — but no `evals.json` file and no recorded
  trigger-eval results exist in the repo (zero shipped eval
  records, as round 1 established).
- **addyosmani 20.** Tier 2 routing eval: positive prompts rank
  their skill top-k, negatives must not, pairwise collision
  check; runs in CI (`run-evals.js --min-rank1 95`); the README
  records the checked-in 100% rank-1 baseline. The plugin evals
  add live-router measurements with recorded firing rates (e.g.
  review phrasings 21 of 27, plainest phrasing 12 of 12) and
  with/without-plugin judge gaps in the README.
- **janestreet 0.** No evals at all.

### K4. Skill-size enforcement

- **Us 20.** `scripts/check-size.sh` enforces a 20,000-byte limit
  on SKILL.md and references; SKILL.md measures 16,460 bytes;
  the sweep runs it every round (PASS).
- **mattpocock 0.** No size limit mentioned anywhere in the repo.
- **superpowers 20.** `tests/skill-size/test-skill-size.sh`
  enforces LIMIT=20000 bytes and fails any SKILL.md at or over
  it; all 5 SKILL.md files measured this day are under the limit
  (largest: subagent-driven-development, 19,740 bytes). The check
  is a script, not CI (the repo has no CI), but the limit is
  automated and the files pass it as measured.
- **anthropics 10.** A 500-line ideal is stated in skill-creator
  ("SKILL.md body ... <500 lines ideal") but no automated check
  enforces it — and their own claude-api SKILL.md is 641 lines,
  violating it. (The "20,000" in claude-api SKILL.md is a
  task-budget token minimum, not a skill-size limit.)
- **addyosmani 10.** "Keep `SKILL.md` under 500 lines" is stated
  (in `scripts/validate-skills.js` and the skill-anatomy docs),
  and Tier 1 claims a "line budget" — but no "500" and no
  line-counting logic exists anywhere in `scripts/*.js`, so
  nothing enforces it. All their SKILL.md files happen to be
  under 500 lines (largest: code-review-and-quality, 403) —
  compliance by luck, not enforcement.
- **janestreet 0.** No size limit stated.

### K5. Session-start equivalents

- **Us 20.** `plugins/quality-fix.mjs`: both hook names verified
  from the OFFICIAL OpenCode plugin docs in round 5
  (`experimental.chat.system.transform` and
  `experimental.session.compacting`,
  https://opencode.ai/v1/docs/plugins/, crawled 2026-12-05);
  injection is gated on the `quality-fix-state.md` file (only
  while work is in flight) and survives compaction (file-based
  state re-read on every system-prompt build + re-injection into
  the compaction prompt). Plugin test covers 4 cases (both hooks
  × with/without state file): PASS.
- **mattpocock 0.** No session-start or hook mechanism anywhere
  in the repo.
- **superpowers 10.** A real SessionStart mechanism exists
  (`hooks/hooks.json`: SessionStart with matcher
  "startup|clear|compact", running `run-hook.cmd session-start`;
  the using-superpowers bootstrap). The hook is the official
  Claude Code mechanism and it re-fires on compact — but it is
  NOT gated: it injects at every session start whether work is
  in flight or not. (Open issues #2763/#2750 show it also fails
  silently on harnesses that ignore plugin-manifest hooks, but
  that is a harness gap, not a repo gap, and is not what caps
  this score — the missing gate is.)
- **anthropics 0.** `harness-audit.md` discusses session-start
  code as something to AUDIT in other harnesses; the repo ships
  no session-start injection mechanism of its own.
- **addyosmani 10.** A SessionStart hook script exists with a
  test (`hooks/session-start.sh` + `session-start-test.sh`,
  official SessionStart envelope, injects the using-agent-skills
  meta-skill) — but its own header says "Not wired by the
  plugin": hosts with native routing must not use it, and it is
  manual wiring only, on hosts without native skill routing. No
  compact handling, no gate on in-flight work.
- **janestreet 0.** No session-start or hook mechanism.

## Extended totals (0–1100)

| | Us v2.5 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Stop-condition verdict on the extended rubric: NOT met

The tie-breakers did their job where they could: K is won
outright (us 100 vs best rival superpowers 60, +40), and the
extended total lead grows to +260. But the stop condition
requires EVERY category (A–K) at +20 or under the ceiling clause,
and four categories are still ceiling ties — the best rival is
also at 100 there, so the ceiling clause (which covers only a
rival below 100) does not apply:

- Met: A (+40), B (+20), D (+50), G (+30); E and J by the ceiling
  clause (rival below 100: E 90, J 70); **K (+40)**.
- NOT met: C, F, H, I are ceiling TIES (best rival also at 100:
  C addyosmani, F superpowers, H addyosmani, I addyosmani /
  superpowers / mattpocock).

No rival was re-scored down without file evidence, and no gate
was weakened — the K scores above are all measured from the
rivals' actual files, including two honest rival strengths
(addyosmani K3 = 20, superpowers K4 = 20) that tie us there.

## What this means (for Kamal)

The extension proved what it was built to prove: on depth, the
skill is measurably ahead of every rival (K +40 over the best,
+50 over addyosmani). The remaining blocker is structural, not
a skill gap: the stop condition demands +20 in four categories
where both sides are already at the ceiling, and no amount of
depth work can move those four on any rubric that caps at 100.
The honest options from here are: (a) accept the four ceiling
ties as met, given K is won by +40 and the extended total lead
is +260 — a decision for Kamal, not for a coordinator; or
(b) keep the condition as written and keep deepening, recording
the ties. The loop continues under (b) until Kamal decides
otherwise. Nothing in this file changes the original 50-gate
scores.

## Correction (2026-12-05) — anthropics total 120 → 110

The category table in rounds 2–5 said anthropics I = 30, total 120,
but the per-gate detail in the same files adds to I = 20
(10,10,0,0,0), total 110. Re-verified from the files this day: the
detail is right and the table was wrong. `template/SKILL.md`
frontmatter says `name: template-skill` in directory `template/`
(name ≠ directory, so I1 = 10, not 20); the claude-api description
is 1,068 chars (spec max 1,024) with no "use when" language
(I2 = 10, not 20); I3/I4/I5 = 0 (no OpenCode install, no
multi-agent install, no router). The error came from round 2: the
detail gates were corrected (150 → 120 was claimed) but the table
was never re-derived from the corrected detail, and the wrong 120
then propagated through rounds 3–5 and the first version of this
file. Corrected here and in rounds 2–5: anthropics A–J total 110,
extended total 130. Best rival is unaffected (addyosmani 790/840).
The other five totals were re-checked from the per-gate detail the
same day and all match their tables.
