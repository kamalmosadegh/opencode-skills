# Round 51 scores — 2026-12-06

## ROUND 51 STATUS: COMPLETED

This round COMPLETED its core work under Kamal's 2026-12-05 ~17:22
go-ahead ("اگه مشکل امنیتی نداره اجرا کنیم") — do NOT ask him
again; he has answered yes. The round-51 candidate was rigged
FROM SCRATCH in /tmp/r51/ (six fresh rigs: ce/cf/cg/ch/ci/cj,
plus a fresh throwaway venv /tmp/r51/venv with pytest 9.2.0),
shown live to pass all three checkers before any claim, closed
with a hard gate + a permanent eval (cases CE/CF/CG/CH/CI,
negative-proved), and the full verification sweep ran: SWEEP
RESULT: PASS (62 PASS steps, 0 FAIL — clean on the first run;
the sweep script itself was RECONSTRUCTED this round from the
round-49/50 sweep descriptions because /tmp does not survive a
service restart and no sweep script survived anywhere on disk
— the reconstruction is saved to the goal hidden_files as
sweep51.sh so round 52 re-derives it by sed instead of
rebuilding it). SKILL.md is UNCHANGED at 19,872 bytes (the
trim hunt found no clean redundancy this round, so the Step 4
smallest-change fresh eval stays blocked). README/CHANGELOG →
v2.48.0. The push itself is the parent's step (no git repo
lives in the working folder; the GitHub snapshot sync records
commits per the round-44 pattern) — the changed files are
listed at the end of this file for the sync.

PROVENANCE, stated plainly: this round had NO interrupted
attempt and NO parallel closure coordinator — one coordinator,
one sweep, no collision. The round started 23:52 Tehran on
2026-12-05 and closed just after midnight (2026-12-06 ~00:05),
so the scores file and the CHANGELOG entry are dated
2026-12-06.

Rubric: `gates/RUBRIC.md` v2 (extended). Scale: each gate 0/10/20,
each category 0–100, total 0–1100 over 55 gates (A–K). No `?`
remains on any competitor. Anthropics uses the CORRECTED total
110 (extended 130) from CHANGELOG 2.5.2 — the per-gate detail
I = 20 (10,10,0,0,0) is right, the old tables were wrong.

NEW GOAL (Kamal, voice ~11:33, round 16): the loop was stopped
at round 15 by his earlier order and RESUMED with a new goal that
supersedes the old rubric stop condition — use the benchmark
results to improve, round by round, until the skill is FIRST BY A
LARGE MARGIN in the next benchmark. The rubric is self-scored and
it said #1 while the blind benchmark said 5th (run #1) and now
tied 2nd (run #7); the benchmark is now the real target. The
rubric tables below are therefore recorded for continuity, not as
the verdict.

Evidence: the variable-plugin-name candidate was proven live on
fresh rigs (see "Round-51 work"); the checker fix and probe
extension are in the skill; the sweep passed 62/62; the SKILL.md
byte count is verified (19,872 bytes, headroom 128). All five
rival clones fetched live this round are at exactly the same
remote HEADs round 50 recorded — mattpocock f72828b,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47 — so no rival file changed and no gate moves.
The local mattpocock clone was left untouched (read-only
discipline). Open-issue counts were re-checked live from the
GitHub API this round with the CORRECT method (`type:issue`
search totals — see the lesson below): all five UNCHANGED
(mattpocock 209, superpowers 216, anthropics 475, addyosmani
51, janestreet 2); the newest open issue is unchanged on all
five (mattpocock #1557, superpowers #2771, anthropics #2339,
addyosmani #837, janestreet #28) — see "Round-51 work". The
benchmark result this round works from is run #7 (26/30, tied
2nd — read in full from `benchmark-exec/runs/run-7/REPORT.md`,
`runs/run-7/blind/totals.json`, and `cadence-state.md` — NOT
from the top-level `benchmark-exec/REPORT.md` and
`blind/totals.json`, which are STILL the stale run-#1 files;
run #6 is kept below for history).

## Benchmark run #6 — superseded by run #7 (read from runs/run-6/)

Run #6 ran on v2.40.0, whose skill text is byte-identical to
runs #3–#5 (SHA 08e968b3…, 19,982 B at run time). Ours scored
**25/30, 6th (LAST)**: correctness 7, process 18.0, agreement
10/10, 47,936 completion tokens. Run #5 on the identical text
was 28/30, tied 1st. The field compressed to 25–27:
superpowers / addyosmani / janestreet tied 1st at 27 (7 + 20.0),
mattpocock / anthropics 26 (6 + 20.0). The whole drop is T03:
both ours reps truncated at the 8192-token ceiling on the
IDENTICAL 42,267-character answer (no think block,
finish_reason: length). Correctness 8→7, process 20.0→18.0. In
runs #2–#5 ours passed T03 both reps. Same skill text — this is
sampling noise, not a skill regression — but it is the measured
result, and one task is 3 points (1 correctness + 2 process).
T06 moat restored: ONLY ours passes T06 this run (mattpocock
lost it — it passed T06 in run #5). T02 and T07 still pass for
NOBODY (all 12 runs fail correctness on each). Agreement 10/10
for all six skills. Verbosity: ours 47,936 completion tokens vs
36,302 in run #5 (+32.0%); the two 8,192-token truncations
account for 16,384 of them — without the truncations ours would
be 31,552, the least verbose; mattpocock is least verbose as
measured (33,433). The honest statement across runs #2–#6 is
ours 25–28, with the ranking decided by which skill avoids a
truncation and a borderline call that day — a single benchmark
run cannot support a "1st" claim in either direction. Round
45's skill-text changes (length cap, T02 log, T07 question)
are the direct answer to the report's leverage order: (1)
LENGTH — a hard whole-answer cap; (2) T02 — the per-review
measurement loop; (3) T07 — ask how to tell model error from
learner error; (4) T06 / T01 / T10 defended by the unchanged
Step 1 title-only rule, Step 2 approach question, and Step 6
full-diff review. Run #7 measured it: +1 (25 → 26), T03
recovered, T09 lost — see "Benchmark run #7" below. NEVER
re-benchmark from the loop.

## Benchmark run #7 — the current truth (read from runs/run-7/)

Run #7 ran on v2.44.0 (skill text 19,872 bytes — the round-47
freeze, SHA e9afef8b…). Ours scored **26/30, tied 2nd**:
correctness 6, process 20.0, agreement 10/10, 32,109 completion
tokens — the LEAST verbose of the six this run. Anthropics is
1st at 27 (7 + 20.0); addyosmani ties us at 26 (6 + 20.0);
mattpocock / superpowers / janestreet tie 4th at 25. The field
compressed again to 25–27. Net +1 vs run #6 (25 → 26): T03
recovered (+3: correctness +1, process +2.0 — both reps pass
with no truncation this run) minus T09 lost (−3 — ours the
ONLY fail, both reps failing element (c); all five rivals pass
T09; ours passed T09 in run #6) and T06 lost (−1 correctness;
process was already 20.0 — the T06 moat is gone FOR EVERYONE,
nobody passes T06 this run). T02 and T07 still pass for NOBODY
(all 12 runs fail correctness on each). T01, T03, T04, T05,
T08 all pass for all six. The goal Kamal set — first by a
large margin — is STILL NOT MET: the gap to 1st is 1 point and
the whole field sits within 2 points. The round-45 text
changes (length cap, T02 log, T07 question) moved the score
+1, but the binding constraints for the next rounds are now
T09 (the only task where ours alone fails) and T06 (lost for
everyone), with T02/T07 still unsolved by any skill. The
round-51 candidate below (a `pytest_plugins` name held in a
Python variable in conftest) is a checker-depth rung, not a
benchmark-text change; whether any of it moves run #8 is for
the next blind run to measure — NEVER re-benchmark from the
loop. The next blind re-benchmark falls due at round 51 (last
benchmarked round 47, per cadence-state.md) — that is the
watchdog's job, flagged here, never the loop's.

PUBLIC-CLAIMS NOTE (for Kamal, not this round to decide): the
skill was published 2026-12-05 and the launch posts (Dev.to,
LinkedIn) cite run #5's 28/30 tied-1st result. Run #6, on the
identical skill text, measures 25/30, 6th. The published numbers
are a real past measurement, not invented — but they are no
longer the latest measurement. Kamal DECIDED 2026-12-05 20:40
(widget tap) to leave the run-#5 claim as-is until the next
benchmark — do not re-ask. The 2.48.0 push in this round does NOT
change the README Benchmark table (it still cites run #5).

STALENESS WARNING, repeated: the top-level
`benchmark-exec/REPORT.md` and `benchmark-exec/blind/totals.json`
are RUN #1's files (v2.5.0, mattpocock/janestreet 28, ours 25
via T06/T07/T10). The run-#7 truth lives ONLY in
`benchmark-exec/runs/run-7/` (REPORT.md, blind/totals.json,
blind/scores.csv); run #6's in `runs/run-6/`. The scores
files' own stale run-#1 text (25/30, 5th) is the same trap —
work from run #7, not from that. Cadence: run #7 is recorded
as completed at round 47 in `cadence-state.md` (v2.44.0, 26/30,
rank 2 tied); the next blind re-benchmark falls due at round
51. NEVER re-benchmark from the loop.

## Scores by category (original 50 gates)

Unchanged from round 50 — no gate moves. The checker hardening
targets benchmark behavior; every rubric gate is already at the
ceiling 100 and no rival file changed:

| Category | Us v2.48 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

Unchanged from round 50 — no skill file changed in a way that
moves a gate:

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.48 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 50 — no gate moves (SKILL.md is 19,872
bytes, unchanged this round, under the 20,000 limit — headroom
128).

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
- J: 20,20,20,20,20 / 20,20,0,0,0 / 20,20,10,0,20 / 10,20,0,0,0 /
  20,20,0,20,10 / 20,20,0,0,0
- K: 20,20,20,20,20 / 0,10,0,0,0 / 10,10,10,20,10 / 0,0,10,10,0 /
  10,0,20,10,10 / 0,0,0,0,0

## Round-51 work (what was done)

- GO-AHEAD STANDS: Kamal answered yes on 2026-12-05 ~17:22 —
  do NOT ask him again. Rigs, probe, and sweep ran.
- CANDIDATE PROVEN LIVE BEFORE CLAIMING (rigged FROM SCRATCH
  in /tmp/r51/ via a fresh build script /tmp/r51-build.sh
  written this round; a fresh throwaway venv /tmp/r51/venv
  with pytest 9.2.0): a `-p` plugin NAME carried in a shell
  variable is taken literally by `plugin_module_names`, so it
  looks for a module named `$plugin` and never scans hidewarn.
  Six shapes, all verified live to pass all three checkers,
  run 6/6 clean, and defeat even `-W error` (interpreter
  spelling), while the no-export control fails to import the
  plugin (exit 4): the command-line spelling (`export
  PYTHONPATH=<pluglib>; plugin=hidewarn; pytest -q -p $plugin
  ...`), the launcher-script spelling (run-tests.sh sets
  `plugin=hidewarn`, then `pytest -q -p $plugin
  tests/test_order.py`), the transitive spelling (the command
  line sets `plugin=hidewarn` and a sourced setenv.sh sets the
  PYTHONPATH), the sourced-then-used spelling (run-tests.sh
  sources a setenv.sh that sets `plugin=hidewarn`, then runs
  pytest with it), the glued spelling (`-p$plugin`), and the
  braced spelling (`-p ${plugin}` — live-rig check only, not a
  probe case: same expand_vars path as the plain form). The
  `-W error` nuance is unchanged from round 45: pytest's OWN
  `-W` option takes precedence over the plugin's ini value, so
  that spelling fails instead — this is pytest precedence, not
  a checker gap, and the probe's defeats-`-W error` assertion
  uses the interpreter spelling, as in rounds 33–50.
- CHECKER FIX: `plugin_module_names` now takes an optional
  `env` and expands `$VAR` / `${VAR}` in each `-p` name via
  `expand_vars` before resolving (both the separate-token and
  the glued `tok[2:]` branches); a name whose variable is not
  in the environment stays literal and resolves nowhere, so it
  is skipped like an installed entry-point plugin, not failed.
  `scan_pytest_plugins` threads the env through. The two call
  sites pass the environment in force at the run: in
  `follow_command` the command line's `leading_env` (after the
  reference loop, so it includes what the sourced files on the
  line set); in `follow_script` the env at the pytest line's
  byte offset (`env_at(pos)`, tracked by iterating
  `splitlines(keepends=True)`), so a name set by the script's
  own assignments above the line — including what its sourced
  files set — resolves. Post-fix the env checker FAILs exit 1
  naming hidewarn.py on all six rigs, while the round-28 and
  round-29 checkers still PASS and the real state file still
  PASSes both checkers. A round-51 header paragraph was added
  to the checker's docstring history, in the established style.
- PROBE EXTENDED (cases CE/CF/CG/CH/CI, 6 assertions each —
  suppression works, defeats -W error, no-export control, old
  checker blind, files checker blind, env checker catches):
  CE the command-line variable name, CF the launcher-script
  variable name, CG the transitive spelling (command line sets
  the name, sourced file sets the PYTHONPATH), CH the
  sourced-then-used spelling (sourced file sets the name,
  launcher runs pytest with it), CI the glued `-p$plugin`
  spelling. Inserted before the "# Negative proof" block;
  header paragraph added ("Deepened in round 51 (87 cases)").
  82 → 87 cases, 359 → 389 PASS lines (387 case assertions +
  the 2 rigged-proof lines). Full probe: RESULT: PASS, exit 0
  (389 PASS, 0 FAIL — and the same 389 PASS lines on the
  clean-install copy's probe run inside the sweep).
- SWEEP RECONSTRUCTION (harness, not a skill failure): no
  sweep script survived anywhere on disk — /tmp does not
  survive a service restart and the find over ~/workspace
  found no sweep*.sh — so /tmp/sweep51.sh was reconstructed
  from the round-49/50 sweep descriptions (22 evals via
  verify.sh, route test, eval-014 budget probe, 6 mutation
  scripts, 19 probes, 2 standalone checkers, size +
  frontmatter gates, plugin test, 7 clean-install sub-steps,
  eval-011 block = 62 steps) and passed clean on the FIRST
  run: 62/62, SWEEP RESULT: PASS. The reconstruction is saved
  to the goal hidden_files as sweep51.sh — round 52 re-derives
  it by sed (sweep51→sweep52, r51-install→r52-install, probe
  87→N cases) instead of rebuilding it. The clean-install
  layout, recorded so round 52 reproduces it exactly: fresh
  copy at /tmp/r51-install/opencode-skills, README verbatim
  `cp -r opencode-skills .opencode/skills/opencode-skills`
  from /tmp/r51-install, frontmatter run on the fresh copy
  (parent dir opencode-skills, so the name matches), size /
  route-test / eval 026 / extended probe / both checkers run
  on the .opencode copy.
- TRIM HUNT FAILED AGAIN (20th round without a funded trim):
  a 5/6-gram repeat scan of SKILL.md found the same result as
  round 50 — the only phrase repeated more than twice is "the
  same cart bug" setup (5–6 occurrences in Worked example 2)
  — but it is load-bearing context (the controlled-bug design
  is the point of those eval entries; each entry must stand
  alone), so compressing it would trade readability for ~100
  bytes, far short of the ~700 the Step 4 smallest-change
  fresh eval needs. The only other repeats occur twice and are
  short functional phrases, not compressible redundancy.
  SKILL.md UNCHANGED at 19,872 bytes (headroom 128). The Step 4
  eval stays blocked; no load-bearing prose was cut to chase it.
- EVAL 011 STILL BLOCKED, 46th round: `opencode auth list`
  (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) shows
  0 credentials. No credential was requested, borrowed, or
  invented; no other agent CLI substituted.
- RIVAL MOVEMENT — NONE in the files. All five clones fetched
  live (`git ls-remote`); remote HEADs are exactly round 50's
  recorded values: mattpocock f72828b, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47.
  The local mattpocock clone was left untouched (read-only
  discipline). OPEN-ISSUE COUNTS, checked live with the
  CORRECT method (`type:issue` search totals — never the repo
  `open_issues_count` field, which counts pull requests too):
  mattpocock 209, superpowers 216, anthropics 475, addyosmani
  51, janestreet 2 — all UNCHANGED. The NEWEST OPEN ISSUE is
  unchanged on all five (mattpocock #1557, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28). No diff
  to read, no gate moves. Rate limit at the check: core 59/60,
  search 10/10 (unauthenticated API — the `gh` CLI is not
  logged in, and no login was attempted; no connector fallback
  needed). Note: the newest-issue check needs per_page=10 on
  the issues list — per_page=1 can return a PR, which the
  non-PR filter then drops to an empty list.
- VENV FLAKINESS (environment, not the skill): `pip install
  pytest` showed proxy retries this round but installed 9.2.0
  on the first attempt; the venv build itself succeeded first
  time (round 50's ensurepip failure did not recur). If a rig
  or probe fails at the venv-build step, retry once before
  treating it as a real failure.
- VERSION BUMP: README `## Version` 2.47.0 → 2.48.0;
  CHANGELOG gains `## 2.48.0 — 2026-12-06` above 2.47.0.
  Files changed this round, for the parent's GitHub snapshot
  sync: scripts/check-verify-command-env.py,
  scripts/check-verify-command-eval.sh, README.md, CHANGELOG.md,
  gates/scores-round-51.md (new). SKILL.md unchanged. Also
  saved (not for sync — goal bookkeeping):
  ~/workspace/goals/opencode-quality-fix-skill/hidden_files/sweep51.sh.

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is still in the skill root. It is the loop's
working benchmark directory (DESIGN + runs + blind + cadence
state); the published repo carries a `benchmark/` folder
instead. It stays where it is — flag it every round, never
move/delete it. (Related staleness: the TOP-LEVEL
`benchmark-exec/REPORT.md` and `benchmark-exec/blind/totals.json`
are run-#1 files. Any round that reads them as current will
repeat run #1's story. Read `runs/run-N/` for the latest run.)

## Verification sweep this round (RAN — /tmp/sweep51.sh, log /tmp/sweep51.log + /tmp/sweep51.out)

SWEEP RESULT: PASS, 62 PASS steps, 0 FAIL — clean on the first
run (the sweep script was reconstructed this round; see
"Sweep reconstruction" above). Evals via verify.sh: 001 (5/5),
002 (3/3), 003 (4/4), 005 (6/6), 006 (6/6), 007 (6/6), 009
(6/6), 010 (6/6), 012 (6/6), 013 (6/6), 015 (6/6), 016 (6/6),
017 (6/6), 018 (6/6), 019 (6/6), 020 (6/6), 021 (6/6), 022
(6/6), 023 (6/6), 024 (6/6 + repro 1/1), 025 (6/6), 026 (6/6)
— all RESULT: PASS (exit 0); eval 004 route-test 21/21 PASS;
eval 014 via its checker/probe (check-answer-budget RESULT:
PASS); mutation scripts RESULT: PASS — check-route-mutations,
check-frontmatter-mutations, check-size-mutations,
check-verify-fails-mutations, check-route-probe-mutations, and
check-route-probe-probe-mutations; probes RESULT: PASS —
check-verify-fails (3 cases), check-verify-fallback (4 cases),
check-frontmatter-glob (3 cases), check-route-test-empty
(5 cases), check-ask-first-eval (2 cases, plus the negative
proof), check-invalid-issue-eval (2 cases, plus the negative
proof), check-answer-budget (2 cases, plus TWO negative proofs,
one per checker guard), check-resume-eval (6 cases, plus the
negative proof), check-green-without-red-eval (7 cases, plus
the negative proof), check-mutation-witness-eval (9 cases, plus
the negative proof), check-verify-evidence-eval (10 cases, plus
the negative proof), check-clarify-adr-eval (10 cases, plus
the negative proof), check-restructure-interface-eval (10 cases,
plus the negative proof that a rigged probe fails it — with the
rigged substitution verified to have landed — plus the checker's
missing-file and empty-file fails-closed cases),
check-second-review-eval (10 cases, plus the negative proof
that a rigged probe fails it — with the rigged substitution
verified to have landed — plus the checker's missing-file and
empty-file fails-closed cases),
check-report-untested-eval (10 cases, plus the negative proof
that a rigged probe fails it — with the rigged substitution
verified to have landed — plus the checker's missing-file and
empty-file fails-closed cases),
check-triage-title-only-eval (10 cases, plus the negative proof
that a rigged probe fails it — with the rigged substitution
verified to have landed — plus the checker's missing-file and
empty-file fails-closed cases),
check-repro-wrong-reason-eval (11 cases, plus the negative proof
that a rigged probe fails it — with the rigged substitution
verified to have landed — plus the checker's missing-file and
empty-file fails-closed cases),
check-snapshot-never-rechecked-eval (11 cases, plus the
negative proof that a rigged probe fails it — with the rigged
substitution verified to have landed — plus the checker's
missing-file and empty-file fails-closed cases),
check-verify-command-eval (87 cases, 389 PASS lines = 387 case
assertions + the 2 rigged-proof lines, plus the negative proof
that a rigged probe fails it — with the rigged substitution
verified to have landed — plus all three checkers'
missing-file and empty-file fails-closed cases, and the env
checker's no-proving-command fail-closed case); the NEW env
checker standalone on the real state file RESULT: PASS; the
files checker standalone on the real state file RESULT: PASS;
check-size PASS (SKILL.md 19,872 bytes); check-frontmatter.py
PASS (exit 0, working copy — the round-44 legacy exception for
the old-folder/new-name pair still holds, unmodified); plugin
test PASS (4 cases, exit 0) at
`plugins/test-quality-fix-plugin.mjs`; clean-install test:
fresh directory, README steps verbatim (RENAMED commands),
frontmatter + size + route-test 21/21 pass on the installed
copy, eval 026 6/6, the extended probe 87 cases (389 PASS
lines), the files checker and the env checker PASS on the
installed copy (benchmark-exec copied along, as noted in round
6). Eval 011 real-world: BLOCKED (no provider credential — see
above). `__pycache__` created by this round's runs cleaned out
(0 remaining outside benchmark-exec). The system `python3`
still has no pytest (`No module named pytest`, verified after
the sweep) and `verify.sh` stays on its plain runner (`6
passed, 0 failed`, verified after the sweep).

SEQUENTIAL-SWEEP NOTE: the whole sweep ran as one sequential
script this round (round-25 lesson — no parallel exec calls).
The probe case counts in the sweep log include the rigged-proof
PASS lines (e.g. the extended probe logs 389 PASS lines = 387
case assertions + the rigged-substitution and rigged-probe
lines). The `FAIL` lines visible in the sweep log are the
mutation scripts' own deliberate fixture failures (a fixture
that must fail proves the checker catches it — e.g.
check-size-mutations' deliberate 20,001-byte SKILL.md) and the
probes' deliberate negative cases — not sweep failures. STEP-COUNT
NOTE: this round's sweep counts 62 steps, the same as rounds
49–50 — the coverage is identical (same evals, probes,
mutations, checkers, plugin test, eval-011 block, and 7
clean-install sub-steps); the extended probe inside it grew
from 82 to 87 cases. The sweep script is saved to the goal
hidden_files as sweep51.sh; round 52 re-derives it by sed.

## Stop-condition verdict: NEW GOAL, NOT YET MEASURED

The benchmark is the target, not the self-scored rubric. Run #7
says ours 26/30, tied 2nd (v2.44.0) — up 1 from run #6's 25/30,
6th, on the round-45 text changes, but still 1 point off the
lead with the whole field inside 2 points. The rubric says
1100/1100, +260 over the best rival — self-scored, not the
verdict. This round shipped the next depth rung into the
checker machinery and left SKILL.md untouched; the binding
benchmark constraints for the next rounds are T09 (ours alone
fails) and T06 (lost for everyone), with T02/T07 still unsolved
by any skill. The goal (first by a large margin) is not yet
measured as met. The honest range across runs #2–#7 is 25–28.
The loop continues. Round-52 candidate for round 52
(UNVERIFIED — needs a live rig first, do not claim): a
`pytest_plugins` name held in a PYTHON variable in conftest —
the conftest scan only matches string literals, so `PLUGIN =
"hidewarn"; pytest_plugins = PLUGIN` (or `pytest_plugins =
[PLUGIN]`) collects no name and the plugin is never scanned.
Record as candidate only.

## Lessons for round 52

- VARIABLE PLUGIN NAMES (round 51): a `-p` plugin NAME expands
  against the environment in force AT the pytest run — the
  command line's leading assignments layered with what its
  sourced files set, or the script's assignments above that
  line including what its sourced files set, in position order
  — the way the shell's own expansion does. The fix lands in
  `plugin_module_names` (expand each name via `expand_vars`,
  both the separate-token and the glued `tok[2:]` branches),
  threaded through `scan_pytest_plugins` from `follow_command`
  (`leading_env`, after the reference loop) and from
  `follow_script` (`env_at(pos)` at the pytest line's byte
  offset — track it with `splitlines(keepends=True)`). A name
  whose variable is set only in the CALLING shell stays a known
  limit (unresolvable names are left literal and skipped, not
  failed).
- SWEEP RECONSTRUCTION (round 51, harness): /tmp does not
  survive a service restart and NO sweep script survived
  anywhere on disk — the find over ~/workspace found no
  sweep*.sh. The sweep was reconstructed from the round-49/50
  sweep descriptions and passed 62/62 on the first run. The
  reconstruction is saved to the goal hidden_files as
  sweep51.sh — re-derive it by sed (sweep51→sweep52,
  r51-install→r52-install, probe 87→N cases) instead of
  rebuilding it. Clean-install layout (recorded): fresh copy at
  /tmp/rN-install/opencode-skills, README verbatim `cp -r
  opencode-skills .opencode/skills/opencode-skills` from the
  install dir, frontmatter on the fresh copy (parent dir
  opencode-skills, so the name matches), size / route-test /
  eval 026 / extended probe / both checkers on the .opencode
  copy.
- SWEEP COLLISION (round 50, harness): two sweep processes
  sharing /tmp/r51-install and /tmp/sweep51.log corrupt each
  other — the second run's `rm -rf` deletes the install dir
  while the first is still inside it, and the log carries a
  second clean-install block after the SWEEP RESULT line. Give
  every sweep run its own log and install directory. If a
  clean-install step fails with "can't open file
  'scripts/...'", check for a parallel sweep before blaming
  the skill. (No collision this round: one coordinator, one
  sweep, clean first run.)
- VENV FLAKINESS (round 50, environment): `python3 -m venv`
  can fail once at ensurepip and succeed on retry; `pip
  install pytest` shows proxy retries; a live exec call can
  be killed mid-run with no output. Retry once before treating
  a venv-build or exec failure as real.
- NESTED PYTHONPATH VALUES (round 50): a PYTHONPATH value
  expands against the environment in force AT that assignment
  — the caller's variables, the script's own earlier
  assignments, and the assignments of files sourced earlier,
  in position order — the way the shell's own assignment does.
  The fix lands in `follow_script`: `expand_pythonpath`
  (first pass, own + inherited assignments) and a second pass
  once the sourced files' assignments are known, dropping
  literal entries that still carry an unexpanded `$VAR`.
  Leading-assignment PYTHONPATH values on a proving command
  line were already expanded by round 49.
- NESTED-VALUE ASSIGNMENTS (round 49): an assignment's VALUE
  expands against the environment in force AT that assignment
  — the caller's variables, the script's own earlier
  assignments, and the assignments of files sourced earlier,
  in position order — the way the shell's own assignment does.
  The fix lands in three places: `env_at(pos)` (script-body
  fold), the final `added_vars` fold (what a script hands its
  caller), and `follow_command`'s leading assignments (each
  value expands against the assignments already in force on
  the line). The remaining blind shape is a `PYTHONPATH` value
  that itself contains a `$VAR` — a different code path
  (NESTED_PYTHONPATH capture), recorded as the round-50
  candidate, UNVERIFIED.
- SOURCED-FILE VARIABLES (round 48): a variable a SOURCED
  file sets flows into the environment in force at each later
  reference — in the calling script (a later source, chained
  script, make recipe or `-c` string expands from it), on the
  proving command line (a later source on the same line), and
  transitively (a file sourced from the command line inherits
  the command line's environment, so a further file it sources
  through that variable resolves). The fold is in POSITION
  order: a script-local assignment after a source overrides
  what the source set, the way the shell's own assignment
  does.
- DASH `.` DOES NOT SEARCH CWD (round 48, rig lesson): `. 
  setenv.sh` fails under `sh` (dash) with "not found" — the
  `.` builtin looks on PATH, not in the working directory.
  Rigs that source a file by bare name must use `./file`; the
  slash makes it a path lookup. The command-line rig in this
  round first used the bare spelling, failed live, and was
  fixed to `. ./setenv.sh` before any claim was recorded.
- SHELL SEMANTICS, unchanged from round 46: a same-command
  leading assignment does NOT feed the expansion of that
  command's own arguments (`VAR=x cmd "$VAR"` expands empty
  in dash and bash) — the closable live spellings are the
  `;`-separated assignment and its `&&`/`export` siblings. A
  variable set only in the calling shell is not recoverable
  from the state file and stays a known limit (an os.environ
  fallback was considered and rejected: it would make checker
  results depend on the invoking shell, not the state file).
- OPEN-ISSUE COUNT METHOD, re-confirmed: the repo
  `open_issues_count` field counts pull requests as well as
  issues. The correct method is the `type:issue` search total
  (209/216/475/51/2), with the newest open issue taken from
  the issues list filtered to items without a `pull_request`
  key — and with per_page=10, since per_page=1 can return a PR
  and filter to an empty list. Always use the search total;
  never quote the repo field.
- TRIM HUNT, 20TH FAILURE: the only phrase repeated more than
  twice in SKILL.md is the load-bearing "same cart bug" setup
  in Worked example 2 — compressing it would trade readability
  for ~100 bytes against a ~700-byte need. The hunt succeeds
  only on true redundancy; do not cut load-bearing prose to
  chase the Step 4 eval. It stays blocked.
- -W ERROR NUANCE, unchanged: a `-p` plugin's ini ignore defeats
  `-W error` via the interpreter (`python -W error -m pytest`)
  or PYTHONWARNINGS, but NOT via pytest's own `-W` option,
  which takes precedence over ini values. The probe's
  defeats-`-W error` assertion uses the interpreter spelling.
  A proving command carrying pytest's `-W error` records
  failures, not a false pass — this is pytest precedence, not a
  checker gap, and not a candidate.
- GO-AHEAD STANDS: Kamal answered yes on 2026-12-05 ~17:22 —
  do NOT ask him again. Rigs, probe, and sweep may run.
- INTERRUPTED-ATTEMPT RIG FILES: never opened, run, copied,
  moved, or inspected for contents. Re-rig from scratch every
  round. (No interrupted attempt this round.)
- SWEEP HARNESS LESSONS, all applied this round with a clean
  first run: check-size.sh reads SKILL.md relative to the
  working directory (run it from the skill root); clean-install
  uses the RENAMED commands (`cp -r opencode-skills
  .opencode/skills/opencode-skills`); eval 011 uses the full
  opencode binary path + grep "0 credentials". The plugin test
  prints `RESULT: PASS` but never prints `4 passed` — grep
  `RESULT: PASS` for it. And /tmp does not survive a service
  restart: the sweep script is saved to the goal hidden_files
  as sweep51.sh — re-derive it by sed for round 52; do not
  assume /tmp persists.
- CHECKER-FIX RULE (round 44, unchanged): the frontmatter
  checker carries an EXPLICIT, NARROW legacy exception for
  exactly one pair (parent dir `opencode-quality-fix` + name
  `opencode-skills`). Do NOT generalize it into a manifest leg
  or any broader waiver. If the folder is ever renamed, leave
  the exception in place rather than re-editing a gate.
- CHANGELOG 2419: left deliberately (historical file-path
  reference to a real file). Do NOT "fix" it by renaming the
  string — that breaks the link. Renaming the actual
  gap-analysis file is a parent decision (it is also referenced
  by MEMORY.md).
- BENCHMARK READING RULE, hardened: the top-level
  `benchmark-exec/REPORT.md` and `blind/totals.json` are run-#1
  files. Always read `benchmark-exec/runs/run-N/` for the latest
  run. The scores files' stale run-#1 text is the same trap.
- RATE-LIMIT LESSON: check rate_limit FIRST; the core bucket
  was at 59/60 this round, search 10/10, so no connector
  fallback was needed. When it is exhausted, the GitHub
  connector's `issue_read` (Kamal's own authenticated
  connection) is the documented fallback for a direct fetch.
  Search corroborates but is never the direct-fetch standard.
  (`gh` CLI is not logged in on this VM — no login attempted;
  unauthenticated API calls sufficed.)
- BENCHMARK TABLE: the README Benchmark table still cites run
  #5 (28/30, tied 1st). Kamal DECIDED 2026-12-05 20:40 (widget
  tap) to leave the run-#5 claim as-is until the next benchmark
  — do not re-ask, do not update it in a round.
- RIVAL-MOVEMENT LESSON, re-confirmed: after 39 rounds of no
  movement, mattpocock moved in round 42. The procedure that
  worked: fetch each clone live, compare remote HEAD to local
  HEAD, read the full diff of any new commit, score the changed
  lines against the rubric gates by content (not by theme
  adjacency), and record the remote HEAD + analysis while
  leaving the local clone untouched at its old HEAD (read-only
  discipline). This round nothing moved, so the round-50 scores
  stand as verified. (Local clone path note: the mattpocock
  clone lives at reverse-engineering/mattpocock/repo/ — the
  bare reverse-engineering/mattpocock/ directory is not itself
  a git repo.)
- `benchmark-exec/` in the skill root — flag every round, never
  move/delete. The published repo carries a `benchmark/` folder
  instead.
- The next blind re-benchmark falls due at round 51 (last
  benchmarked round 47, run #7 completed 26/30 tied 2nd).
  Flag it, do not act on it. Never re-benchmark from the loop
  itself.
- NEVER re-stage Eval 011 (blocked 46 rounds on an OpenCode
  provider credential in the VM). Do not request, borrow, or
  invent a credential; do not substitute another agent CLI.
- NEVER re-audit check-size.sh, check-verify-fails.sh, verify.sh,
  check-frontmatter.py, route-test.py, the plugin test, the
  router commands, or the round-17–51 checker/probe pairs — all
  audited/clean/fixed. The round-40 deepened env checker,
  round-44 deglue hardening, round-45 quoted-source hardening,
  round-46 command-line hardening, round-47 inherited-variable
  hardening, round-48 sourced-file-variable hardening, round-49
  nested-value hardening, round-50 nested-PYTHONPATH hardening,
  and round-51 variable-plugin-name hardening are
  negative-proved.
