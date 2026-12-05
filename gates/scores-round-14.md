# Round 14 scores — 2026-12-05

Rubric: `gates/RUBRIC.md` v2 (extended). Scale: each gate 0/10/20,
each category 0–100, total 0–1100 over 55 gates (A–K). No `?`
remains on any competitor. Anthropics uses the CORRECTED total
110 (extended 130) from CHANGELOG 2.5.2 — the per-gate detail
I = 20 (10,10,0,0,0) is right, the old tables were wrong.

Evidence: our skill re-read from its own files and re-run (all 8
seeded eval suites, the route test, all 6 mutation scripts, the
new fallback probe, the plugin test, the size and frontmatter
gates, a clean-install test). Competitors re-read LIVE this
round: every clone was fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (UNCHANGED a ninth time — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-14
re-check section).

## Scores by category (original 50 gates)

| Category | Us v2.14 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (the verify.sh fallback fix and its
new probe):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.14 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,648 bytes,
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

## Round-14 fixes (applied in this round, v2.14.0)

- Verify.sh no-pytest fallback silent-pass fix — the round-13
  lesson, and a NEW depth class (the first audit of the
  non-mutation scripts: `check-size.sh`,
  `check-verify-fails.sh`, `verify.sh`). When pytest is not
  installed, verify.sh's fallback loop only ran top-level
  `test_*.py` files — but the "has tests" check also counts a
  `tests/` directory. A project whose tests live only in `tests/`,
  or an empty `tests/` directory, ran ZERO test files and still
  printed RESULT: PASS. Proved live on the CURRENT script before
  the fix (pytest is absent in this VM, so the fallback is the
  live path, no shim needed): an empty `tests/` dir → RESULT:
  PASS exit 0, and a failing test (`assert 1 + 1 == 3`, with a
  `__main__` guard, the same fixture shape
  `check-verify-fails.sh` uses) inside `tests/` → RESULT: PASS
  exit 0. Fix: the loop now also runs `tests/test_*.py` and
  `tests/*_test.py`, counts executions in RAN, and fails with
  "RESULT: FAIL (no test files executed)" exit 1 when RAN is 0.
  After the fix, same five cases: empty → FAIL exit 1, failing
  in `tests/` → FAIL exit 1, passing in `tests/` → PASS exit 0,
  top-level failing → FAIL exit 1, top-level passing → PASS
  exit 0. The fix changes what the fallback proves (tests/ now
  actually runs) and closes the zero-run hole.
- New permanent probe `scripts/check-verify-fallback.sh` (4
  cases: empty `tests/` → FAIL, failing test in `tests/` → FAIL,
  passing test in `tests/` → PASS, passing top-level test plus
  empty `tests/` → PASS): RESULT: PASS. Negative proof:
  neutralizing the zero-run guard in a /tmp copy of verify.sh
  (RAN test changed to a never-true comparison) makes the probe
  fail on the empty case (exit 1, RESULT: FAIL). During that
  proof a `sed -i` was aimed at the real probe file instead of
  the /tmp copy (it briefly pointed at /tmp/verify-rigged.sh);
  caught by a grep check immediately after, restored to
  `VERIFY="$HERE/verify.sh"`, and re-run PASS. The probe's
  assertions hold whether or not pytest is installed (with
  pytest, the empty case fails via pytest's own "no tests
  collected" exit 5), and the script records which path was
  exercised.
- The other two audited scripts are CLEAN, recorded so round 15
  does not re-audit them: `check-size.sh` (`set -eu`, every file
  checked, FAIL flag, final RESULT line) and
  `check-verify-fails.sh` (`grep -q` inside `if ... &&` with a
  failure-recording else branch, `set +e`/`set -e` around the
  probe) have no silent-pass shape. One cosmetic note, not a
  hole: if `references/*.md` matched nothing, check-size.sh
  would abort via `set -e` with no RESULT line — fail-closed,
  exit non-zero, left as-is.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the ninth round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted. The staged issue inputs and the runbook are
  untouched. What unblocks it: a provider credential configured
  for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API, search
  endpoint): UNCHANGED a ninth time — mattpocock 211,
  superpowers 216, anthropics 475, addyosmani 51, janestreet 3.
  Newest genuine open issues the same on all five repos
  (verified as issues, not PRs, via the `type:issue` search
  sorted by creation date). Most recently closed mattpocock
  issue is still #306 (closed 2026-12-05T07:40:39Z) — no new
  closure since round 13, and no #306 work has landed (all five
  HEADs unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- SKILL.md trimmed BEFORE adding the fallback citation (eight
  trims, ~210 bytes freed — pressure-scenario openers shortened,
  two Step 1/Step 5 sentences tightened, one probe-probe phrase
  cut; no meaning changed): 19,648 bytes, still under the 20,000
  limit, 352 bytes of headroom (was 317 — the file got SMALLER
  despite the new citation). README lists the new probe and
  CHANGELOG v2.14.0; README version line in sync at 2.14.0.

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
RESULT: PASS (exit 0); eval 004 route-test 21/21 PASS; mutation
scripts RESULT: PASS — check-route-mutations,
check-frontmatter-mutations, check-size-mutations,
check-verify-fails-mutations, check-route-probe-mutations, and
check-route-probe-probe-mutations; check-verify-fails PASS (3
cases); NEW check-verify-fallback PASS (4 cases, plus the
negative proof that a neutralized zero-run guard fails it);
check-size PASS (SKILL.md 19,648 bytes); check-frontmatter.py
PASS (exit 0) — the checker is `check-frontmatter.py`, there is
no `.sh`; plugin test PASS (4 cases, exit 0) at the correct path
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter and
size checks pass on the installed copy (benchmark-exec copied
along, as noted in round 6). Eval 011 real-world: BLOCKED (no
provider credential — see above). `__pycache__` created by this
round's runs cleaned out (0 remaining outside benchmark-exec;
1 remains inside benchmark-exec, untouched).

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

## Lessons for round 15

- The non-mutation audit found a REAL hole on its first outing
  (verify.sh fallback: zero tests run, PASS printed — and pytest
  is absent in this VM, so the fallback is the live path here,
  not a theoretical one). The next depth rung is the same audit
  extended one layer out: `scripts/check-frontmatter.py` and
  `scripts/route-test.py` for the same silent-pass shape (a
  check that reports PASS without having checked anything — e.g.
  an empty prompt list, a fixture directory that matches
  nothing), or a genuinely new eval. Do not re-audit
  check-size.sh, check-verify-fails.sh, or verify.sh — all three
  are now audited and clean/fixed.
- SKILL.md headroom is 352 bytes (19,648 of 20,000) — the trim
  discipline works (the file got smaller while gaining a
  citation), but every future citation still needs its trim
  first. The ~300-byte trim threshold still stands.
- Measurement discipline: piping a command's output to `tail`
  makes `$?` tail's exit code, not the command's — the first
  post-fix run reported "exit:0" for a FAIL case because of
  this. Capture with `out=$(...); ec=$?` instead. The before/after
  proof was re-run correctly and the numbers above are the
  corrected ones.
- Negative-proof discipline: when rigging a file for a negative
  proof, copy it to /tmp FIRST and sed the copy — the round-14
  proof briefly sed-edited the real probe file (caught by grep,
  restored, re-run PASS, no harm done). Verify the target path
  before any in-place edit.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for nine
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory.
- The `benchmark-exec/` anomaly is now nine rounds old. It is
  another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along, and this round's did too). Flag it every round until
  the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
- Path discipline: the frontmatter checker is
  `scripts/check-frontmatter.py` (there is no `.sh`), and the
  plugin test is `plugins/test-quality-fix-plugin.mjs` (not
  under `plugins/quality-fix/`). Recorded again so round 15
  does not re-learn them.
- CHAINING BLOCKER (for the parent agent): this coordinator runs
  at depth 2 with `can_spawn=no`, so it CANNOT spawn the
  round-15 coordinator itself, despite the brief's "chain the
  next round immediately" instruction. The parent must chain
  round 15 with this same brief (updated to v2.14.0 / round-14
  results), as after round 3.
