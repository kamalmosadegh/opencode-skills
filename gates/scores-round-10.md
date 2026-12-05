# Round 10 scores — 2026-12-05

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
re-checked live from the GitHub API this round (unchanged a
fifth time; see `reverse-engineering/open-issues-2026-12-05.md`,
round-10 re-check section).

## Scores by category (original 50 gates)

| Category | Us v2.10 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (the route-mutations grep hardening):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.10 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,041 bytes,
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

## Round-10 fixes (applied in this round, v2.10.0)

- Route-mutations grep hardening (`scripts/check-route-mutations.sh`,
  the round-9 lesson): all 4 bare `grep` assertions now carry a
  failure recording. Before this, the two display greps
  (`grep "^FAIL" ...`) and the two count greps inside the echo
  lines were bare: with no `set -e`, a grep that found nothing
  exited 1 but recorded nothing, so a suite that failed with no
  FAIL lines — or a missing output file — passed silently. The
  display greps now carry `|| FAILURES=1`; the counts are captured
  once into FAIL_COUNT with `|| true` (grep -c prints 0 and exits
  1 on no match, so the guard keeps the 0) and the `[ ... ]` test
  still guards the count. The two greps inside the `[ ... ]`
  tests were already guarded and are now gone, replaced by the
  FAIL_COUNT test. The hardening is itself verified, not just
  asserted: one assertion was broken on purpose (mutation-A
  display grep pointed at `^FAIL-NEVER-MATCHES`) and the script
  exited 1 with RESULT: FAIL; the file was then restored
  byte-identical (md5 8e8b5924fe16764774fbfe839d2f2c0c, verified)
  and passes again. The fix changes nothing the script proves —
  the honest probe still fails on both rigs and passes on the
  real prompts — it only closes the silent-pass hole. RESULT:
  PASS. Header documents the hardening; SKILL.md cites it
  (19,041 bytes, still under the 20,000 limit, 959 bytes of
  headroom).
- Bare-grep survey re-run (counted precisely this round, not
  changed): `check-frontmatter-mutations.sh` 2/2 bare,
  `check-size-mutations.sh` 7/7 bare,
  `check-verify-fails-mutations.sh` 3/3 bare; route-probe
  re-confirmed 0 bare (8/8 hardened in round 9); route-mutations
  now 0 bare. These were NOT changed this round — one focused
  fix per round, each verified on its own. Note on the size
  script's 7: several sit in `if ... && grep -q ...` conditions
  whose else branch records the failure, so they are less exposed
  than a bare display grep — but they are still counted bare by
  the round-9 convention, and the next round should harden one
  script's display-style greps first (frontmatter's two display
  greps are the cleanest next rung).
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted. The staged issue
  inputs and the runbook are untouched. What unblocks it: a
  provider credential configured for OpenCode in the VM where the
  loop runs.
- Open-issue counts re-checked live (GitHub API, search endpoint):
  UNCHANGED a fifth time — 212 / 216 / 475 / 51 / 3, newest
  genuine open issues the same on all five repos (verified as
  issues, not PRs, via the `type:issue` search sorted by
  creation date). Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- SKILL.md cites the hardened route-mutations script (19,041
  bytes, still under the 20,000 limit); README lists the
  hardening; CHANGELOG v2.10.0; README version line in sync at
  2.10.0.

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

Evals via verify.sh: 001 (5 passed), 002 (3 passed), 003
(4 passed), 005 (6 passed), 006 (6 passed), 007 (6 passed), 009
(6 passed), 010 (6 passed) all RESULT: PASS; eval 004 route-test
21/21 PASS; mutation scripts RESULT: PASS —
check-route-mutations (hardened, re-run, plus the negative proof
that a broken assertion now fails it), check-frontmatter-mutations,
check-size-mutations, check-verify-fails-mutations,
check-route-probe-mutations, and check-route-probe-probe-mutations;
check-size PASS; check-frontmatter PASS (SKILL.md, router
SKILL.md, both command files); check-verify-fails PASS; plugin
test PASS (4 cases). Eval 011 real-world: BLOCKED (no provider
credential — see above). `__pycache__` created by this round's
runs cleaned out.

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

## Lessons for round 11

- The hardening pattern held a second time: break it on purpose
  and watch it fail. The negative proof for the route-mutations
  script caught exactly the hole it closed — a display grep that
  finds nothing now fails the script (exit 1, RESULT: FAIL) where
  before it would have sailed past silently. One fix, one proof,
  one re-run each: a regression still points at exactly one
  change.
- Counting method matters: this round's bare-grep survey was done
  precisely (grep command lines, not prose mentions in comments),
  which confirmed route-probe at 0 bare and route-mutations at 0
  bare. The remaining counts by the round-9 convention are
  frontmatter-mutations 2, size-mutations 7, verify-fails-mutations
  3. Round 11's depth candidate is frontmatter-mutations — its
  two bare greps are both display greps, the cleanest next rung —
  with its own negative proof, then re-run it. Do not harden all
  three remaining scripts in one round.
- The size script's 7 "bare" greps deserve a second look before
  hardening: several sit in `if ... && grep -q` conditions whose
  else branch already records failure, so the silent-pass exposure
  there is smaller than in a bare display grep. Round 11 should
  verify that claim by reading the script before choosing it as
  the next rung.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for five
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- The `benchmark-exec/` anomaly is now five rounds old. It is
  another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along). Flag it every round until the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
