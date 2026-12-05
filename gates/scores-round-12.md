# Round 12 scores — 2026-12-05

Rubric: `gates/RUBRIC.md` v2 (extended). Scale: each gate 0/10/20,
each category 0–100, total 0–1100 over 55 gates (A–K). No `?`
remains on any competitor. Anthropics uses the CORRECTED total
110 (extended 130) from CHANGELOG 2.5.2 — the per-gate detail
I = 20 (10,10,0,0,0) is right, the old tables were wrong.

Evidence: our skill re-read from its own files and re-run (all 8
seeded eval suites, the route test, all 6 mutation scripts, the
plugin test, the size and frontmatter gates). Competitors re-read
LIVE this round: every clone was fetched (`git fetch --depth 1`
in `reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (unchanged a seventh time; see
`reverse-engineering/open-issues-2026-12-05.md`, round-12
re-check section).

## Scores by category (original 50 gates)

| Category | Us v2.12 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (the verify-fails-mutations grep
hardening):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.12 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,487 bytes,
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

## Round-12 fixes (applied in this round, v2.12.0)

- Verify-fails-mutations grep hardening
  (`scripts/check-verify-fails-mutations.sh`, the round-11
  lesson — the cleanest next rung): all three bare display
  greps now carry `|| FAILURES=1` (baseline line 37, mutations
  lines 60/80; now lines 48/71/91 after the header grew). Before
  this, with no `set -e`, a grep that found no expected line
  exited 1 but recorded nothing, so a probe that failed without
  printing a FAIL line — or passed without printing RESULT:
  PASS — passed this script silently. The two mutation greps
  also DROP their `| head -3` pipe, and that drop is load-bearing,
  not cosmetic: a pipeline's exit status is the last command's,
  so `grep ... | head -3 || FAILURES=1` would never fire. Proved
  on the shell: `false | head -3` exits 0 (head's status, grep's
  1 lost), while a bare grep exits 1. The hardening is itself
  verified, not just asserted: one assertion was broken on
  purpose (mutation-A display grep pointed at
  `^FAIL-NEVER-MATCHES`) and the script exited 1 with RESULT:
  FAIL — and the broken run's mutation-A section printed NO
  `^FAIL` lines at all, which is exactly the silent-pass hole
  the fix closes. The file was then restored byte-identical
  (md5 `140fc9f77c7fd55c4258784885b533cb`, verified) and passes
  again (exit 0, RESULT: PASS). The fix changes nothing the
  script proves — the honest probe still fails both rigged
  verify.sh variants and passes the real one — it only closes
  the silent-pass hole. Header documents the hardening; SKILL.md
  cites it (19,487 bytes, still under the 20,000 limit, 513
  bytes of headroom).
- Bare-grep survey re-run precisely (grep command lines, not
  prose mentions): verify-fails-mutations now 0 bare;
  frontmatter-mutations 0 bare; route-probe 0 bare;
  route-mutations 0 bare; route-probe-probe-mutations 0 bare;
  size-mutations still 1 bare — line 49, the single display
  grep in the baseline-over true branch. That is round 13's
  job, per the one-fix-per-round rule. It is the LAST bare
  display grep in any mutation script.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the seventh round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted. The staged issue inputs and the runbook are
  untouched. What unblocks it: a provider credential configured
  for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API, search
  endpoint): UNCHANGED a seventh time — 212 / 216 / 475 / 51 /
  3, newest genuine open issues the same on all five repos
  (verified as issues, not PRs, via the `type:issue` search
  sorted by creation date). Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- SKILL.md cites the hardened verify-fails-mutations script
  (19,487 bytes, still under the 20,000 limit); README lists the
  hardening; CHANGELOG v2.12.0; README version line in sync at
  2.12.0.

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
check-route-mutations, check-frontmatter-mutations,
check-size-mutations, check-verify-fails-mutations (hardened,
re-run, plus the negative proof that a broken assertion now
fails it with exit 1), check-route-probe-mutations, and
check-route-probe-probe-mutations; check-size PASS (SKILL.md
19,487 bytes); check-frontmatter.py PASS (exit 0) — note there
is no `scripts/check-frontmatter.sh`; the checker is
`check-frontmatter.py`, and a bare `sh` invocation of the
`.sh` name fails with "cannot open", which is a wrong-path
mistake, not a skill failure; check-verify-fails PASS; plugin
test PASS (4 cases, exit 0) at the correct path
`plugins/test-quality-fix-plugin.mjs` — the path
`plugins/quality-fix/test-quality-fix-plugin.mjs` does not
exist (a first attempt with it failed MODULE_NOT_FOUND, also a
wrong-path mistake, not a skill failure). Eval 011 real-world:
BLOCKED (no provider credential — see above). `__pycache__`
created by this round's runs cleaned out (0 remaining outside
benchmark-exec).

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

## Lessons for round 13

- The hardening pattern held a fourth time: break it on purpose
  and watch it fail. The negative proof for the
  verify-fails-mutations script caught exactly the hole it
  closed — the broken run's mutation-A section printed no
  `^FAIL` lines at all, and before this round that silence
  would have passed. One fix, one proof, one re-run each: a
  regression still points at exactly one change.
- The pipe matters as much as the `|| FAILURES=1`. A display
  grep piped through `head` can never fail the script, because
  the pipeline's exit status is head's. Any future hardening
  must check for pipes, not just bare greps — the survey's
  "bare" test should treat `grep ... | ...` without a failure
  recording as bare too. This round's survey already did: the
  size script's remaining line 49 is a plain bare grep with no
  pipe, so it is the last one.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for seven
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- The `benchmark-exec/` anomaly is now seven rounds old. It is
  another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along). Flag it every round until the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
- SKILL.md headroom is down to 513 bytes (19,487 of 20,000).
  The round-11 warning stands and is now closer: if headroom
  drops below ~300 bytes, a round must trim prose before adding
  more. Round 13's single display-grep fix needs only one short
  citation sentence, which fits; anything beyond that should
  trim first.
- Path discipline: the frontmatter checker is
  `scripts/check-frontmatter.py` (there is no `.sh`), and the
  plugin test is `plugins/test-quality-fix-plugin.mjs` (not
  under `plugins/quality-fix/`). Both wrong paths were tried
  this round and both failures were the harness's, not the
  skill's — record the correct paths here so round 13 does not
  re-learn them.
