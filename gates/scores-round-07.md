# Round 7 scores — 2026-12-05

Rubric: `gates/RUBRIC.md` v2 (extended). Scale: each gate 0/10/20,
each category 0–100, total 0–1100 over 55 gates (A–K). No `?`
remains on any competitor. Anthropics uses the CORRECTED total
110 (extended 130) from CHANGELOG 2.5.2 — the per-gate detail
I = 20 (10,10,0,0,0) is right, the old tables were wrong.

Evidence: our skill re-read from its own files and re-run (all 8
seeded eval suites, the route test, all 6 mutation scripts, the
plugin test, the size and frontmatter gates). Competitors re-read
LIVE this round: every clone was fetched (`git fetch --depth 1`)
and is at exactly the same HEAD round 2 verified — mattpocock
72188b2, superpowers 22f0b46, anthropics c82f95b, addyosmani
57d90c8, janestreet 45a7e47 — so no rival file changed since round
2 and every rival gate score below is the round-2 verified score,
re-confirmed against unchanged files. Open-issue counts were
re-checked live from the GitHub API this round (unchanged; see
`reverse-engineering/open-issues-2026-12-05.md`, round-7
re-check section, including a correction to round 6).

## Scores by category (original 50 gates)

| Category | Us v2.7 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A. Process | 100 | 30 | 50 | 0 | 60 | 0 | 60 addy | +40 |
| B. Debugging | 100 | 80 | 80 | 0 | 70 | 0 | 80 | +20 |
| C. Requirements | 100 | 10 | 40 | 0 | 100 | 0 | 100 addy | 0 ceiling tie |
| D. Architecture | 100 | 40 | 30 | 0 | 50 | 0 | 50 addy | +50 |
| E. Verification | 100 | 20 | 60 | 10 | 90 | 0 | 90 addy | +10 ceiling clause |
| F. Enforcement | 100 | 20 | 100 | 0 | 90 | 0 | 100 obra | 0 ceiling tie |
| G. Examples/docs | 100 | 70 | 50 | 20 | 60 | 0 | 70 matt | +30 |
| H. Executable | 100 | 30 | 30 | 30 | 100 | 0 | 100 addy | 0 ceiling tie |
| I. Installability | 100 | 100 | 100 | 20 | 100 | 40 | 100 | 0 ceiling tie |
| J. Packaging/proof | 100 | 60 | 70 | 30 | 70 | 40 | 70 | +10 ceiling clause |
| **Total** | **1000** | **460** | **610** | **110** | **790** | **120** | **790** | **+210** |

## Category K — depth (tie-breakers)

Unchanged from the extended re-score — no rival file moved, and
our depth work only deepens (the route-probe mutation check):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.7 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 18,111 bytes,
under the 20,000 limit).

- A: 20,20,20,20,20 / 0,10,10,0,10 / 0,10,10,10,20 / 0,0,0,0,0 /
  10,0,20,10,20 / 0,0,0,0,0
- B: 20,20,20,20,20 / 20,20,20,10,10 / 20,10,20,20,10 / 0,0,0,0,0 /
  20,10,10,20,10 / 0,0,0,0,0
- C: 20,20,20,20,20 / 0,0,0,10,0 / 20,20,0,0,0 / 0,0,0,0,0 /
  20,20,20,20,20 / 0,0,0,0,0
- D: 20,20,20,20,20 / 10,20,0,0,10 / 10,0,0,10,10 / 0,0,0,0,0 /
  10,0,0,20,20 / 0,0,0,0,0
- E: 20,20,20,20,20 / 0,10,0,0,10 / 20,20,10,0,10 / 0,0,0,0,10 /
  20,20,20,10,20 / 0,0,0,0,0
- F: 20,20,20,20,20 / 0,10,0,0,10 / 20,20,20,20,20 / 0,0,0,0,0 /
  20,20,20,20,10 / 0,0,0,0,0
- G: 20,20,20,20,20 / 10,0,20,20,20 / 10,0,20,10,10 / 0,0,20,0,0 /
  10,0,20,20,10 / 10,0,20,10,0
- H: 20,20,20,20,20 / 10,10,10,0,0 / 10,10,10,0,0 / 20,0,10,0,0 /
  20,20,20,20,20 / 0,0,0,0,0
- I: 20,20,20,20,20 / 20,20,20,20,20 / 20,20,20,20,20 / 10,10,0,0,0 /
  20,20,20,20,20 / 20,20,0,0,0
- J: 20,20,20,20,20 / 20,20,20,0,0 / 20,20,10,0,20 / 10,20,0,0,0 /
  20,20,0,20,10 / 20,20,0,0,0
- K: 20,20,20,20,20 / 0,10,0,0,0 / 10,10,10,20,10 / 0,0,10,10,0 /
  10,0,20,10,10 / 0,0,0,0,0

## Round-7 fixes (applied in this round, v2.7.0)

- Mutation check for `check-route-mutations.sh` itself
  (`scripts/check-route-probe-mutations.sh`): the fourth rung of
  the mutation ladder — evals mutate product code, scripts mutate
  the validators, this script mutates the probe that watches the
  router. Two rigs, each removing one load-bearing prompt from
  `evals/004-routing/prompts.json` so one probe mutation becomes
  undetectable: rig A drops the "wrong"-only cart prompt (10
  positives left), rig B drops the explanation-only negative (9
  negatives left). Neutralizing the probe's own FAILURES=1 in
  branch A makes it PASS on rig A — a false green, it printed
  "mutation A: UNEXPECTED PASS" and went green anyway; same for
  branch B on rig B. The honest probe FAILs on both rigs (it
  catches the blind suite) and PASSes again on the real prompts.
  Probe and prompts.json restored byte-identical. RESULT: PASS.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted. The staged issue
  inputs and the runbook are untouched. What unblocks it: a
  provider credential configured for OpenCode in the VM where the
  loop runs.
- Open-issue counts re-checked live (GitHub API, search endpoint):
  UNCHANGED — 212 / 216 / 475 / 51 / 3, newest genuine open
  issues the same as the morning check. Correction to round 6's
  record: mattpocock #1533 and janestreet #29 are open pull
  requests, not issues (verified via the API: both carry a
  `pull_request` key); the same holds for the fixes #838 and
  #2344, which round 6 did not call issues. The counts were never
  affected — they come from the `type:issue` search, which
  excludes PRs. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- SKILL.md cites the new probe-mutation script (18,111 bytes,
  still under the 20,000 limit); README lists the new script;
  CHANGELOG v2.7.0; README version line in sync at 2.7.0.

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is STILL in the skill root
(`~/workspace/custom-skills/opencode-quality-fix/benchmark-exec/`,
now containing `DESIGN.md`, `README.md`, `blind/`, `clones/`,
`runner/`, `runs/`, `skills/`, `tasks/`). It is the separate
execution benchmark ordered by Kamal (voice ~10:48, DESIGN.md
v2.0) — not part of the 50-gate loop and not part of this skill.
I ran nothing inside it, opened nothing in it, and moved or
deleted nothing. It does not affect any gate, but it does not
belong in the skill folder for publishing. Please confirm whether
it should be moved out.

## Verification sweep this round (all run, all recorded)

Evals via verify.sh: 001, 002, 003, 005, 006, 007, 009, 010 all
RESULT: PASS; eval 004 route-test 21/21 PASS; mutation scripts
RESULT: PASS — check-route-mutations, check-frontmatter-mutations,
check-size-mutations, check-verify-fails-mutations, and the new
check-route-probe-mutations; check-size PASS; check-frontmatter
PASS (SKILL.md, router SKILL.md, both command files);
check-verify-fails PASS; plugin test PASS (4 cases). Eval 011
real-world: BLOCKED (no provider credential — see above).
`__pycache__` created by this round's runs cleaned out.

## Stop-condition verdict: NOT met

- Met: A (+40), B (+20), D (+50), G (+30); E and J by the ceiling
  clause (we are at 100, best rival below 100: E 90, J 70);
  K (+40).
- NOT met: C, F, H, I are ceiling TIES — the best rival is also at
  100 (C: addyosmani; F: superpowers; H: addyosmani; I: addyosmani,
  superpowers, mattpocock). On this rubric a +20 lead there is
  mathematically impossible, and the ceiling clause as written
  covers only rivals below 100. Recorded honestly, not faked. The
  loop continues under Kamal's standing condition until he decides
  otherwise.

## Lessons for round 8

- The mutation ladder now has four rungs: evals mutate product
  code, scripts mutate validators, the verify-fails script mutates
  the gate, and the new script mutates the probe that watches the
  router. Each rung's lesson is the same — a check that cannot go
  red is not a check — and each rung needs its own rig: the rig
  must break exactly one branch's expectation while the other
  branch still behaves, or the demonstration collapses into a
  single undifferentiated FAIL. Rig by removing one load-bearing
  prompt, not by stubbing the whole suite.
- The open-issues record needed a correction this round: the
  GitHub search endpoint with `type:issue` excludes PRs, but
  listing "newest" items from memory or from the issues page
  conflates them. From now on, verify each named item's type via
  the API (`pull_request` key present = PR) before writing it
  down as an issue. Counts were never wrong; labels were.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for two
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- The `benchmark-exec/` anomaly is now two rounds old. It is
  another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along). Flag it every round until the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
