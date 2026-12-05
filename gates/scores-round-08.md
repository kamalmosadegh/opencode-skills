# Round 8 scores — 2026-12-05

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
`reverse-engineering/open-issues-2026-12-05.md`, round-8
re-check section).

## Scores by category (original 50 gates)

| Category | Us v2.8 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (the probe-probe mutation check):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.8 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 18,552 bytes,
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

## Round-8 fixes (applied in this round, v2.8.0)

- Mutation check for `check-route-probe-mutations.sh` itself
  (`scripts/check-route-probe-probe-mutations.sh`): the fifth
  rung of the mutation ladder — evals mutate product code,
  scripts mutate the validators, the verify-fails script mutates
  the gate, the route-probe script mutates the probe that watches
  the router, and this script mutates the probe-probe that
  watches that probe. Two rigs, each swapping one of the probe's
  mutations for a trigger a different prompt already covers, so
  the probe green-lights a blind suite: rig A makes the probe's
  mutation A remove "fail" instead of "wrong" (the "My test
  fails..." prompt depends on "fail" alone, so the suite still
  fails and the probe never tests the lost "wrong"); rig B makes
  the probe's mutation B add "poem" instead of "code" ("poem"
  appears in the unrelated "Write a poem about the sea"
  negative, so the suite still fails and the probe never tests a
  "code"-broad vocabulary). Neutralizing the probe-probe's own
  FAILURES=1 in either rig section makes it PASS on that rig — a
  false green; the honest probe-probe FAILs on both rigs (failing
  exactly at the rig section, the other branch still behaving)
  and PASSes again on the real probe. Probe, probe-probe, and
  prompts.json restored byte-identical (md5-verified).
  RESULT: PASS.
- First-draft failure, recorded honestly: the first rig B used
  "explain" instead of "code", and the script FAILED (exit 1).
  "explain" appears only in the negative rig B removes, so on
  rig-B prompts the suite passes, the probe exits 1, and the
  honest probe-probe exits 0 — no blindness at all, the
  demonstration collapses. The fix is "poem", which survives in
  a rig-B negative. Lesson kept in the script's header: the
  rigged word must be covered by a prompt that survives the rig.
- The new script also hardens its own assertions: every grep
  expectation carries `|| FAILURES=1`, so a missing expected
  line fails the script instead of passing silently (the rung-4
  script's bare greps do not do this — a known, pre-existing
  weakness there, left untouched this round).
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted. The staged issue
  inputs and the runbook are untouched. What unblocks it: a
  provider credential configured for OpenCode in the VM where the
  loop runs.
- Open-issue counts re-checked live (GitHub API, search endpoint):
  UNCHANGED a third time — 212 / 216 / 475 / 51 / 3, newest
  genuine open issues the same on all five repos (verified as
  issues, not PRs, via the `type:issue` search sorted by
  creation date). Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- SKILL.md cites the new probe-probe script (18,552 bytes,
  still under the 20,000 limit); README lists the new script;
  CHANGELOG v2.8.0; README version line in sync at 2.8.0.

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is STILL in the skill root
(`~/workspace/custom-skills/opencode-quality-fix/benchmark-exec/`,
containing `DESIGN.md`, `README.md`, `blind/`, `clones/`,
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
check-size-mutations, check-verify-fails-mutations,
check-route-probe-mutations, and the new
check-route-probe-probe-mutations; check-size PASS; check-frontmatter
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

## Lessons for round 9

- The fifth rung's first draft FAILED, and the failure was the
  lesson: a rig is only a rig if the rigged check still passes
  for the wrong reason. "explain" looked like the mirror of
  "fail" but it wasn't — the word it replaced ("code") lives only
  in the prompt the rig removes, so nothing covers it and the
  probe still goes red. The test before writing any rig: name
  the prompt that covers the rigged word on the rigged inputs,
  and verify it exists (here: "My test fails..." covers "fail"
  on rig A; "Write a poem about the sea" covers "poem" on rig
  B). If no such prompt exists, the rig is not a rig.
- The bare-grep weakness: a grep that finds nothing exits 1 but
  records nothing under `set -u` without `set -e`, so a missing
  expected line passes silently. The rung-5 script fixed this for
  itself with `|| FAILURES=1`. The rung-4 script still has bare
  greps — a candidate fix for round 9 (harden it the same way,
  then re-run it; the fix must not change what it proves).
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for three
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- The `benchmark-exec/` anomaly is now three rounds old. It is
  another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along). Flag it every round until the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
