# Round 13 scores — 2026-12-05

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
this round (MOVED for the first time in eight checks — mattpocock
212 → 211; see `reverse-engineering/open-issues-2026-12-05.md`,
round-13 re-check section).

## Scores by category (original 50 gates)

| Category | Us v2.13 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (the size-mutations grep hardening):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.13 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,683 bytes,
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

## Round-13 fixes (applied in this round, v2.13.0)

- Size-mutations grep hardening
  (`scripts/check-size-mutations.sh`, the round-12 lesson — the
  last bare display grep in any mutation script): the single
  display grep on line 49 (`grep "^FAIL"` in the baseline-over
  true branch, now line 52 after the header grew) now carries
  `|| FAILURES=1`. Before this, with no `set -e`, a gate that
  failed without printing a `^FAIL` line passed this script
  silently. The other 6 grep lines in the file sit in
  `if ... && grep -q` conditions whose else branch already
  records failure, so line 49 was the only genuine exposure —
  confirmed again by reading the file this round. Verified by
  breaking the assertion on purpose (display grep pointed at
  `^FAIL-NEVER-MATCHES`): the script exited 1 with RESULT:
  FAIL — and the broken run's baseline-over section printed NO
  `^FAIL` line at all, exactly the silent-pass hole now closed.
  The file was restored byte-identical to the hardened version
  (md5 `492088b4a396cc8ec135e7193094ff52`, verified) and passes
  again (exit 0, RESULT: PASS). A header-only documentation
  edit after the proof leaves the final md5 at
  `6eb72ffe1d2e18e106bf8fbbe630d480`, re-run PASS. The fix
  changes nothing the script proves. Header documents the
  hardening; SKILL.md cites it in one short sentence (19,683
  bytes, still under the 20,000 limit, 317 bytes of headroom).
- Bare-grep survey re-run precisely (grep command lines, not
  prose mentions): ALL SIX mutation scripts now 0 bare —
  size-mutations, verify-fails-mutations, frontmatter-mutations,
  route-mutations, route-probe-mutations,
  route-probe-probe-mutations. The bare-grep ladder is complete:
  no bare display grep remains in any mutation script. The
  remaining `grep -q` lines sit in `if ... &&` conditions with
  failure-recording else branches.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the eighth round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted. The staged issue inputs and the runbook are
  untouched. What unblocks it: a provider credential configured
  for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API, search
  endpoint): MOVED for the first time in eight checks —
  mattpocock 212 → 211; superpowers 216, anthropics 475,
  addyosmani 51, janestreet 3 unchanged. Most recently closed
  mattpocock issue is #306 (closed 2026-12-05, "Enhancement:
  handoff skill — verify-vs-assumed discipline + resume
  protocol"), the likely mover. Newest genuine open issues the
  same on all five repos (verified as issues, not PRs, via the
  `type:issue` search sorted by creation date). All five HEADs
  unchanged, so the closed issue has not landed in any rival
  file and no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- SKILL.md cites the hardened size-mutations script (19,683
  bytes, still under the 20,000 limit); README lists the
  hardening; CHANGELOG v2.13.0; README version line in sync at
  2.13.0.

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
check-size-mutations (hardened, re-run, plus the negative proof
that a broken assertion now fails it with exit 1),
check-verify-fails-mutations, check-route-probe-mutations, and
check-route-probe-probe-mutations; check-size PASS (SKILL.md
19,683 bytes); check-frontmatter.py PASS (exit 0) — the checker
is `check-frontmatter.py`, there is no `.sh`; check-verify-fails
PASS; plugin test PASS (4 cases, exit 0) at the correct path
`plugins/test-quality-fix-plugin.mjs` — the path
`plugins/quality-fix/test-quality-fix-plugin.mjs` does not exist.
Eval 011 real-world: BLOCKED (no provider credential — see
above). `__pycache__` created by this round's runs cleaned out
(0 remaining outside benchmark-exec).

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

## Lessons for round 14

- The bare-grep ladder is COMPLETE: all six mutation scripts now
  score 0 bare display greps. The next depth rung must be a new
  class, not another grep — the honest next audit is the
  non-mutation scripts (`scripts/check-size.sh`,
  `scripts/check-verify-fails.sh`, `scripts/verify.sh`) for the
  same silent-pass shape (a command that fails without recording
  it), or a genuinely new eval. Do not re-survey the same six
  files looking for work.
- SKILL.md headroom is down to 317 bytes (19,683 of 20,000) —
  effectively AT the ~300 trim threshold set in round 11. Round
  14 must trim prose BEFORE adding any citation; a further
  one-sentence addition without trimming risks breaching the
  size gate the skill itself enforces.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for eight
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- The open-issue counts moved for the first time in eight checks
  (mattpocock 212 → 211, #306 closed 2026-12-05, a handoff /
  resume-protocol enhancement). HEADs are unchanged so no gate
  moves this round, but watch the next fetch: if mattpocock
  lands #306's work, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory.
- The `benchmark-exec/` anomaly is now eight rounds old. It is
  another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along). Flag it every round until the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
- Path discipline: the frontmatter checker is
  `scripts/check-frontmatter.py` (there is no `.sh`), and the
  plugin test is `plugins/test-quality-fix-plugin.mjs` (not
  under `plugins/quality-fix/`). Recorded again so round 14
  does not re-learn them.
