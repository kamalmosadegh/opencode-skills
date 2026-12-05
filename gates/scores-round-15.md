# Round 15 scores — 2026-12-05

Rubric: `gates/RUBRIC.md` v2 (extended). Scale: each gate 0/10/20,
each category 0–100, total 0–1100 over 55 gates (A–K). No `?`
remains on any competitor. Anthropics uses the CORRECTED total
110 (extended 130) from CHANGELOG 2.5.2 — the per-gate detail
I = 20 (10,10,0,0,0) is right, the old tables were wrong.

Evidence: our skill re-read from its own files and re-run (all 8
seeded eval suites, the route test, all 6 mutation scripts, the
fallback probe, the two NEW empty-run probes, the plugin test,
the size and frontmatter gates, a clean-install test).
Competitors re-read LIVE this round: every clone was fetched
(`git fetch --depth 1` in `reverse-engineering/<name>/repo`) and
is at exactly the same HEAD round 2 verified — mattpocock
72188b2, superpowers 22f0b46, anthropics c82f95b, addyosmani
57d90c8, janestreet 45a7e47 — so no rival file changed since
round 2 and every rival gate score below is the round-2
verified score, re-confirmed against unchanged files.
Open-issue counts were re-checked live from the GitHub API this
round (UNCHANGED a tenth time — mattpocock 211, superpowers
216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-15
re-check section).

## Scores by category (original 50 gates)

| Category | Us v2.15 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (the two new empty-run guards and
their probes):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.15 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,685 bytes,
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

## Round-15 fixes (applied in this round, v2.15.0)

- Two more silent-pass holes, same class as round 14's verify.sh
  fix — the round-14 lesson's audit of `check-frontmatter.py`
  and `route-test.py`, proved live BEFORE the fix on copies in
  /tmp (same code, empty inputs):
  - `check-frontmatter.py --command`: the default file list is a
    glob over the router's command files, and a glob matching
    nothing left the list empty — the loop ran zero times and
    printed RESULT: PASS exit 0, having checked nothing. Fix:
    an empty file list now fails with "FAIL no files to check
    (empty file list)", RESULT: FAIL exit 1. After the fix the
    same empty-tree copy fails exit 1, while the real runs are
    unchanged (2 command files PASS, SKILL.md PASS).
  - `route-test.py`: with an empty positive or negative list in
    `evals/004-routing/prompts.json`, the loop ran zero prompts
    and printed "0/0 prompts classified correctly / RESULT:
    PASS" exit 0; an empty-positive-only fixture (1 negative)
    also passed 1/1. Fix: either list empty now fails with
    "FAIL prompts.json has an empty positive or negative list",
    RESULT: FAIL exit 1. After the fix: empty-both, empty-positive
    and empty-negative fixtures all fail exit 1; the real run
    still passes 21/21 exit 0. A missing key still fails closed
    via KeyError, as before; a missing prompts file still fails
    closed via open(), as before.
- Two new permanent probes, in the round-14 house style:
  `scripts/check-frontmatter-glob.sh` (3 cases: real --command
  run passes AND checks >= 1 file, empty-tree copy fails, real
  default run passes — RESULT: PASS) and
  `scripts/check-route-test-empty.sh` (5 cases: real run 21/21,
  empty-both / empty-positive / empty-negative copies fail, copy
  with the real prompts still passes 21/21 — RESULT: PASS).
  Negative proof for each: neutralizing the guard in a /tmp copy
  of the script (copy FIRST, edit the copy — the round-14
  discipline) and running the probe against the rigged copy makes
  the probe exit 1. For the route-test probe the rigged run fails
  on all three empty cases ("0/0 ... RESULT: PASS"). For the
  frontmatter probe the rigged run fails on the empty-tree case
  ("FAIL empty-tree copy: exit 0 (want 1), output: RESULT:
  PASS") and on the real --command case (0 PASS lines, RESULT:
  PASS with zero files). The first negative-proof attempt for
  the frontmatter probe was INVALID and was discarded, not
  recorded as a pass: the python guard-removal asserted on an
  exact-match miss (the guard was still in the copy) and the
  sandbox lacked the real layout, so the probe failed for
  sandbox reasons. Redone correctly — guard removed by line
  range, sandbox mirroring the real layout (SKILL.md +
  using-quality-fix/commands/ alongside scripts/) — the probe
  then failed for the right reason. Real files verified
  untouched after both proofs (guard strings present, counts 1
  and 1). The remaining artifact in the redone proof is honest:
  the sandbox's default case fails on name != directory
  'r15-neg1', a sandbox-layout effect, not a guard effect.
- README correction found while listing the new probes: the
  scripts table said route-test.py has "8 positive + 8 negative"
  prompts — it has 11 positive + 10 negative (21 total,
  verified from `evals/004-routing/prompts.json`). Fixed to
  11 + 10. README now lists both new probes; version line in
  sync at 2.15.0.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the tenth round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted. The staged issue inputs and the runbook are
  untouched. What unblocks it: a provider credential configured
  for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  `type:issue` in the query): UNCHANGED a tenth time —
  mattpocock 211, superpowers 216, anthropics 475, addyosmani
  51, janestreet 3. Newest genuine open issues the same on all
  five repos (mattpocock #1512, superpowers #2771, anthropics
  #2339, addyosmani #837, janestreet #28). Most recently closed
  mattpocock issue is still #306 (closed 2026-12-05T07:40:39Z)
  — no new closure since round 13, and no #306 work has landed
  (all five HEADs unchanged), so no gate moves. Method note:
  `gh` is NOT logged into any GitHub host in this VM (`gh api`
  refuses with "run: gh auth login"), so the counts were read
  with unauthenticated curl against the public search API
  instead — same endpoint, same `type:issue` query. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- SKILL.md trimmed BEFORE adding the citation (nine trims, ~165
  bytes freed — overview nouns tightened, two Step 1/2/5
  sentences shortened, gate-function and session-state lines
  tightened; no meaning changed): 19,685 bytes, still under
  the 20,000 limit, 315 bytes of headroom (was 352 — the file
  grew 37 bytes net: citation ~202 bytes against ~165 trimmed).
  README lists the new probes and CHANGELOG v2.15.0; README
  version line in sync at 2.15.0.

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
cases); check-verify-fallback PASS (4 cases); NEW
check-frontmatter-glob PASS (3 cases, plus the negative proof
that a neutralized guard fails it) and check-route-test-empty
PASS (5 cases, plus the negative proof that a neutralized guard
fails it); check-size PASS (SKILL.md 19,685 bytes);
check-frontmatter.py PASS (exit 0) — the checker is
`check-frontmatter.py`, there is no `.sh`; plugin test PASS (4
cases, exit 0) at the correct path
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter and
size checks pass on the installed copy (benchmark-exec copied
along, as noted in round 6). Eval 011 real-world: BLOCKED (no
provider credential — see above). `__pycache__` created by this
round's runs cleaned out (0 remaining outside benchmark-exec).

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

## Lessons for round 16

- The non-mutation audit is now three scripts deep and has found
  a REAL hole every time it ran on a new file (verify.sh in
  round 14, check-frontmatter.py and route-test.py in round 15 —
  all the same shape: a check that reports PASS without having
  checked anything). The remaining unaudited surfaces are the
  plugin test harness (`plugins/test-quality-fix-plugin.mjs`:
  does it fail when the plugin injects nothing, or when the
  state file is absent?) and the router skill itself
  (`using-quality-fix/`, including its two command files — do
  they degrade silently when the state file is missing?). Do NOT
  re-audit check-size.sh, check-verify-fails.sh, verify.sh,
  check-frontmatter.py, or route-test.py — all five are now
  audited and clean/fixed. If the audit runs dry, the next depth
  rung is a genuinely new eval on a new bug class.
- Negative-proof discipline, refined: a rigged-probe run is only
  valid evidence when the sandbox mirrors the real layout. The
  round-15 frontmatter negative proof first failed for sandbox
  reasons (missing SKILL.md/commands dir, guard still present
  after an exact-match miss) and had to be redone with the guard
  removed by line range and the full layout copied. When a
  negative proof fails, check FIRST whether the rig itself is
  broken before concluding anything about the probe.
- SKILL.md headroom is 315 bytes (19,685 of 20,000) — the trim
  discipline still works (net +37 bytes for a two-guard citation),
  but every future citation still needs its trim first. The
  ~300-byte trim threshold still stands.
- `gh` is not logged into any GitHub host in this VM: `gh api`
  refuses outright. The open-issue re-check works with
  unauthenticated curl against the public search API (same
  endpoint, same `type:issue` query) — use that next round, do
  not re-try `gh api` expecting it to work.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for ten
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory.
- The `benchmark-exec/` anomaly is now ten rounds old. It is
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
  under `plugins/quality-fix/`). Recorded again so round 16
  does not re-learn them.
- CHAINING BLOCKER (for the parent agent): this coordinator runs
  at depth 2 with `can_spawn=no`, so it CANNOT spawn the
  round-16 coordinator itself, despite the brief's "chain the
  next round immediately" instruction. The parent must chain
  round 16 with this same brief (updated to v2.15.0 / round-15
  results), as after round 3.
