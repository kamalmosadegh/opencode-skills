# Round 6 scores — 2026-12-05

Rubric: `gates/RUBRIC.md` v2 (extended). Scale: each gate 0/10/20,
each category 0–100, total 0–1100 over 55 gates (A–K). No `?`
remains on any competitor. Anthropics uses the CORRECTED total
110 (extended 130) from CHANGELOG 2.5.2 — re-verified from the
files this round (see below); rounds 2–5 printed 120 in their
category tables, which was the error.

Evidence: our skill re-read from its own files and re-run (all 10
seeded evals, all 5 mutation scripts, the plugin test, the
false-green probe, the clean-install test). Competitors re-read
LIVE this round: every clone was fetched (`git fetch --depth 1`)
and is at exactly the same HEAD round 2 verified — mattpocock
72188b2, superpowers 22f0b46, anthropics c82f95b, addyosmani
57d90c8, janestreet 45a7e47 — so no rival file changed since round
2 and every rival gate score below is the round-2 verified score,
re-confirmed against unchanged files. Open-issue counts were
re-checked live from the GitHub API this round (unchanged; see
`reverse-engineering/open-issues-2026-12-05.md`, re-check section).

## Anthropics correction (re-verified this round)

The 2.5.2 correction was checked again from the actual files,
not taken on trust: `template/SKILL.md` frontmatter says
`name: template-skill` in directory `template/` (name/directory
mismatch, I1 = 10), and the claude-api description is 1,068 chars
with no "use when" language (measured by joining the YAML block
scalar, I2 = 10); I3/I4/I5 = 0. So I = 20, total 110, extended
total 130. The other five totals were re-checked from the per-gate
detail and all match their tables.

## Scores by category (original 50 gates)

| Category | Us v2.6 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (eval 010, two new mutation scripts):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.6 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 17,765 bytes,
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

## Round-6 fixes (applied in this round, v2.6.0)

- Eval 010 (interface-break pressure scenario, new bug class):
  the baseline fix gets every number right (3/3 numeric tests)
  and still breaks the product — it "improves" the discount in
  the public return dict into a breakdown object, so every caller
  that formats the discount as a number crashes (4/6, with a
  `TypeError: unsupported format string passed to
  dict.__format__` on the checkout caller). Buggy code 3/6, skill
  run 6/6 with the public interface unchanged. Three mutation
  checks: tax base back fails exactly the 3 number-dependent
  tests; discount-as-dict fails exactly the 2 interface tests;
  an extra `"currency"` key fails exactly the 2 interface tests.
  File restored, suite green again; `verify.sh` RESULT: PASS.
- Mutation check for `check-size.sh`
  (`scripts/check-size-mutations.sh`): a 20,001-byte SKILL.md
  FAILs the gate, a 20,000-byte one PASSes (the limit is strictly
  greater-than), a 19,999-byte one PASSes. Mutation A (LIMIT
  raised to 999999) lets the over-limit fixture PASS; mutation B
  (the FAIL=1 assignment neutralized) prints the FAIL line but
  exits 0 with RESULT: PASS — the false-green shape. Restored
  file byte-identical, fixtures behave again, real files PASS.
  RESULT: PASS.
- Mutation check for `check-verify-fails.sh` itself
  (`scripts/check-verify-fails-mutations.sh`): the probe PASSes
  on the honest verify.sh; mutation A (verify.sh blind to
  failures) makes the probe FAIL — it caught the gate reporting
  PASS on a failing suite and on a crashing test file; mutation B
  (verify.sh fails a passing suite) makes the probe FAIL. Restored
  verify.sh byte-identical, probe PASSes again. RESULT: PASS.
- Real-world eval 011 (`evals/011-real-world/`): the skill through
  a real OpenCode agent on real open issues — BLOCKED, recorded
  honestly, not faked. OpenCode CLI 1.19.6 was installed from npm
  into the durable tools dir (`~/workspace/tools/opencode/`,
  `--version` → `1.19.6`, install noted in
  `~/workspace/tools/README.md`); but `opencode auth list` shows
  0 credentials, no provider key exists in this VM, and
  `opencode run` hangs waiting for interactive auth (killed by a
  25s timeout, exit 124, empty output). No credential was
  requested, borrowed, or invented; the `codex` CLI present in
  this VM was NOT substituted — the brief requires an OpenCode
  agent. The three issue inputs are frozen on file as
  `issue-2339.json`, `issue-2763.json`, `issue-1512.json`
  (fetched live from the GitHub API this day) and the runbook is
  written for the round that has a credential. What unblocks it:
  a provider credential configured for OpenCode in the VM where
  the loop runs.
- Clean-install test — PASSED. Fresh directory
  `/tmp/clean-install`, skill folder copied to
  `.opencode/skills/opencode-quality-fix` following the README
  install steps verbatim (no shortcuts, no pre-existing config):
  `check-frontmatter.py` PASS exit 0, `check-size.sh` PASS exit
  0 (SKILL.md 16,460 bytes at install time), `diff -r` installed
  copy vs source IDENTICAL (excluding `__pycache__`, cleaned
  afterwards). The install path had never been tested from
  scratch before; now it has.
- Open-issue counts re-checked live (GitHub API, search endpoint):
  UNCHANGED — 212 / 216 / 475 / 51 / 3. Newest issues recorded in
  `reverse-engineering/open-issues-2026-12-05.md` (re-check
  section). Notable: addyosmani #838 (Dec 3) fixes #837, the Tier
  3 config-loading issue recorded in round 5 — the rival fixed a
  real gap within a day of it being filed. Anthropics #2344 (Dec
  4) fixes #2339's with_server.py bug by checking server liveness;
  #2339 itself is still open.
- SKILL.md cites eval 010, both new mutation scripts, and eval 011
  (17,765 bytes, still under the 20,000 limit); README lists the
  new evals and scripts; CHANGELOG v2.6.0; README version line in
  sync at 2.6.0.

## Anomaly (for the parent agent — not mine, left untouched)

During this round a directory `benchmark-exec/` appeared in the
skill root (`~/workspace/custom-skills/opencode-quality-fix/benchmark-exec/`,
first seen 2026-12-05 07:18 UTC) that was not there at round
start and that I did not create: it holds `clones/`, `blind/`,
`runner/`, `runs/`, `skills/`, `tasks/` and git clones of the
competitor repos (e.g. `clones/janestreet/.git`). I ran nothing
inside it, opened no file in an editor, copied nothing out of it,
and left it exactly as found — it may be another agent's in-flight
benchmark work. It does not affect any gate (check-size only reads
SKILL.md + references/), but it was copied along by the
clean-install test's `cp -r`, and it does not belong in the skill
folder. Please confirm whose it is and whether it should be
moved out before the skill is published.

## Verification sweep this round (all run, all recorded)

Evals via verify.sh: 001 5/5, 002 3/3, 003 4/4, 005 6/6, 006 6/6,
007 6/6, 009 6/6, 010 6/6 all PASS; eval 004 route-test 21/21
PASS; eval 008 router mutation script RESULT: PASS; frontmatter
mutation script RESULT: PASS; size mutation script RESULT: PASS;
verify-fails mutation script RESULT: PASS; check-size PASS;
check-frontmatter PASS (SKILL.md, router SKILL.md, both command
files); check-verify-fails PASS; plugin test PASS (4 cases);
clean-install test PASS. Eval 011 real-world: BLOCKED (no
provider credential — see above). `__pycache__` cleaned out.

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

## Lessons for round 7

- The real-world test is now the top priority and it is fully
  staged: CLI installed, three issue inputs frozen, runbook
  written. The ONLY missing piece is a provider credential for
  OpenCode in the VM. Do not re-stage it; do not substitute
  another agent CLI; run it the moment a credential exists, and
  record a failure as a finding if the agent fails.
- The mutation-check ladder now reaches the third level: evals
  mutate product code, scripts mutate the validators, and the new
  scripts mutate the probe that watches the gate. The next honest
  depth candidate is a mutation check for `check-route-mutations.sh`
  itself (the same ladder, one rung further) — or a second
  real-world issue run if the credential lands.
- Eval 010's lesson, alongside 007's and 009's: a scoreboard must
  name WHICH half of the contract broke, not just the count. The
  baseline's 4/6 with 3/3 numeric tests passing is the most
  dangerous shape yet — a green-looking fix that crashes every
  discounted order's callers. Keep the numbers/interface split in
  every future scoreboard.
- Watch addyosmani: #838 fixed #837 within a day. Rivals do close
  real gaps fast; the loop's edge is depth of proof, not any
  single gap. Re-check the open-issue lists every round — the
  newest issues are where rival movement shows first.
- The `benchmark-exec/` anomaly: check with the parent whether it
  is still there at round-7 start and whether it should be moved
  out of the skill folder. Do not delete another agent's work on
  your own authority; do not let the skill folder accumulate
  foreign directories either — flag it again if it is still there.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files. The anthropics correction
  was re-verified from the files this round (1,068 chars measured,
  not quoted) — keep re-measuring corrections, never quoting them.
