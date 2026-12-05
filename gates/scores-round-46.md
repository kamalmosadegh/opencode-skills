# Round 46 scores — 2026-12-05

## ROUND 46 STATUS: COMPLETED

This round COMPLETED its core work under Kamal's 2026-12-05 ~17:22
go-ahead ("اگه مشکل امنیتی نداره اجرا کنیم") — do NOT ask him
again; he has answered yes. The round-41 /tmp rig files were not
opened, run, copied, moved, or inspected in any way, and no
rig-building command or script from round 41 is reproduced in
this file. The round-45 candidate was re-rigged FROM SCRATCH in
/tmp/r46-cmdline/ (plus /tmp/r46-brace/, /tmp/r46-unquoted/,
/tmp/r46-export/, /tmp/r46-glued/ for the sibling spellings),
shown live to pass the current triple (checker + probe + sweep)
before any claim, closed with a hard gate + a permanent eval
(cases BN/BO/BP/BQ/BR, negative-proved), and the full
verification sweep ran: SWEEP RESULT: PASS (62 PASS steps, 0
FAIL — clean on the first run this round, no harness bug).
SKILL.md is UNCHANGED at 19,872 bytes (the trim hunt found no
clean redundancy this round, so the Step 4 smallest-change
fresh eval stays blocked). README/CHANGELOG → v2.43.0. The push
itself is the parent's step (no git repo lives in the working
folder; the GitHub snapshot sync records commits per the
round-44 pattern) — the changed files are listed at the end of
this file for the sync.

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
6th (run #6); the benchmark is now the real target. The rubric
tables below are therefore recorded for continuity, not as the
verdict.

Evidence: the command-line candidate was proven live on fresh
rigs (see "Round-46 work"); the checker fix and probe extension
are in the skill; the sweep passed 62/62; the SKILL.md byte count
is verified (19,872 bytes, headroom 128). All five rival clones
fetched live this round are at exactly the same remote HEADs
round 45 recorded — mattpocock f72828b, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so
no rival file changed and no gate moves. The local mattpocock
clone was left untouched at 72188b2 (read-only discipline).
Open-issue counts were re-checked live from the GitHub API this
round with the CORRECT method (`type:issue` search totals — see
the lesson below): four repos UNCHANGED (mattpocock 209,
superpowers 216, anthropics 475, addyosmani 51) and janestreet
3 → 2 (issue #27 closed; #28 and #26 remain open); the newest
open issue is unchanged on all five (mattpocock #1557,
superpowers #2771, anthropics #2339, addyosmani #837, janestreet
#28) — see "Round-46 work". The benchmark result this round
works from is run #6 (read in full from
`benchmark-exec/runs/run-6/REPORT.md`,
`runs/run-6/blind/totals.json`, and `cadence-state.md` — NOT
from the top-level `benchmark-exec/REPORT.md` and
`blind/totals.json`, which are STILL the stale run-#1 files;
see "Benchmark run #6" below).

## Benchmark run #6 — the current truth (read from runs/run-6/)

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
full-diff review. Whether they move the next blind run is for
round 47's re-benchmark to measure — NEVER re-benchmark from
the loop.

PUBLIC-CLAIMS NOTE (for Kamal, not this round to decide): the
skill was published 2026-12-05 and the launch posts (Dev.to,
LinkedIn) cite run #5's 28/30 tied-1st result. Run #6, on the
identical skill text, measures 25/30, 6th. The published numbers
are a real past measurement, not invented — but they are no
longer the latest measurement. Whether to update them is a
decision for Kamal. The 2.43.0 push in this round does NOT
change the README Benchmark table (it still cites run #5).

STALENESS WARNING, repeated: the top-level
`benchmark-exec/REPORT.md` and `benchmark-exec/blind/totals.json`
are RUN #1's files (v2.5.0, mattpocock/janestreet 28, ours 25
via T06/T07/T10). The run-#6 truth lives ONLY in
`benchmark-exec/runs/run-6/` (REPORT.md, blind/totals.json,
blind/scores.csv). The scores files' own stale run-#1 text
(25/30, 5th) is the same trap — work from run #6, not from
that. Cadence: run #6 is recorded as completed at round 43 in
`cadence-state.md` (v2.40.0, 25/30, rank 6, last of 6); the
next blind re-benchmark is due after every 4 rounds, so next due
at round 47 — flag it, do not act on it. NEVER re-benchmark
from the loop.

## Scores by category (original 50 gates)

Unchanged from round 45 — no gate moves. The checker hardening
targets benchmark behavior; every rubric gate is already at the
ceiling 100 and no rival file changed:

| Category | Us v2.43 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

Unchanged from round 45 — no skill file changed in a way that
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

| | Us v2.43 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 45 — no gate moves (SKILL.md is 19,872
bytes, unchanged this round, under the 20,000 limit — headroom
128 bytes).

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

## Round-46 work (what was done)

- GO-AHEAD STANDS: Kamal answered yes on 2026-12-05 ~17:22 —
  do NOT ask him again. Rigs, probe, and sweep ran.
- CANDIDATE PROVEN LIVE BEFORE CLAIMING (from round 45's brief,
  re-rigged FROM SCRATCH in /tmp/r46-cmdline/ — the round-41 /tmp
  files were never opened, run, copied, moved, or inspected):
  a QUOTED sourced-file path with a variable ON THE PROVING
  COMMAND LINE itself (`envdir=/tmp/...; . "$envdir/env.sh";
  pytest -q -p hidewarn ...`). The rig: a throwaway venv
  (pytest 9.2.0), tests/test_order.py + tests/order.py (from
  eval 026, with the UserWarning in total() via _legacy_round),
  env.sh exporting PYTHONPATH to a pluglib, hidewarn.py with a
  `pytest_configure` hook calling
  `addinivalue_line("filterwarnings", "ignore::UserWarning")`,
  state.md whose proving command is the command line itself,
  run VERBATIM from the state file. Pre-fix, ALL THREE
  checkers pass live (exit 0 on the round-28 checker, the
  round-29 files checker, and the round-45 env checker);
  live run 6/6 clean, warning invisible; no-export control exit
  4 "No module named 'hidewarn'" (the plugin resolves ONLY
  through the sourced-file PYTHONPATH); no-plugin control 6
  passed, 6 warnings, fails 6/6 under -W error (exit 1).
  -W ERROR NUANCE, unchanged from round 45: the plugin defeats
  `-W error` when the flag comes via the interpreter (`python -W
  error::UserWarning -m pytest`, exit 0, 6 passed) — but
  pytest's OWN `-W` option takes precedence over the plugin's
  ini value, so `pytest -W error::UserWarning -p hidewarn`
  fails 6/6. That is pytest filter precedence, not a checker
  gap (a proving command carrying `-W error` would record
  failures, not a false pass), and the probe's defeats-`-W
  error` assertion uses the interpreter spelling, as in rounds
  33–45. The known limit stands unchanged: a plugin name
  resolving to no file (installed entry-point plugin) is
  skipped, not failed.
- SHELL-SEMANTICS CORRECTION, measured live this round in dash
  AND bash: a same-command leading assignment does NOT feed the
  expansion — `envdir=/tmp/x . "$envdir/env.sh"` expands
  `$envdir` empty (`cannot open /env.sh`, exit 2 in dash, exit
  1 in bash) — because the shell expands the command's
  arguments BEFORE applying the leading assignment. So the
  closable live spellings are the `;`-separated assignment on
  the line and its `&&`/`export` siblings. A variable set only
  in the CALLING shell is not on the proving-command line at
  all and is not recoverable from the state file — that
  spelling stays a known limit, like an installed entry-point
  plugin (an os.environ fallback was considered and rejected:
  it would make checker results depend on the invoking shell
  instead of the state file).
- CHECKER FIX APPLIED to `scripts/check-verify-command-env.py`:
  `follow_command` now carries the command line's
  leading-assignment environment into the sourced-file
  resolution — the prefix loop collects every `VAR=value`
  assignment (including after an `export` word, value cut at a
  glued separator) into `leading_env`, and the sourced-file
  branch expands `$VAR` / `${VAR}` in the path from it via a
  shared `expand_vars()` helper (the script-body
  `expand_script_vars()` now delegates to it; an unresolvable
  name is left as-is, so the path still fails to resolve
  instead of guessing) — plus a `deglue_tokens_preserving_c()`
  helper that splits glued tokens at attached shell separators
  before the reference loop (keeping `-c` values whole, so a
  `-c '. env.sh; python3 ...'` string reaches the -c branch
  intact), which closes the `&&`-glued source word
  (`envdir=/tmp/x&&. "$envdir/env.sh"` — the `.` never appears
  as its own token). Post-fix the env checker FAILs exit 1
  naming hidewarn.py on all five rigs, while the round-28 and
  round-29 checkers still PASS and the real state file still
  PASSes.
- PROBE EXTENDED (cases BN/BO/BP/BQ/BR, 6 assertions each —
  suppression works, defeats -W error, no-export control, old
  checker blind, files checker blind, env checker catches):
  BN quoted `$VAR` path on the command line, BO quoted
  `${VAR}` brace form, BP unquoted `$VAR` path (proves the
  expansion alone, without any quote-strip), BQ `export`
  leading assignment, BR `&&`-glued source word. Inserted
  before the "# Negative proof" block; header paragraph added
  ("Deepened in round 46 (70 cases)"). 65 → 70 cases, 257 →
  287 PASS lines (285 case assertions + the 2 rigged-proof
  lines). Full probe: RESULT: PASS, exit 0.
- TRIM HUNT FAILED AGAIN (15th round without a funded trim):
  a 5/6-gram repeat scan of SKILL.md found exactly one repeated
  phrase — "the same cart bug — the baseline fixes both errors"
  (5 occurrences in Worked example 2) — but it is load-bearing
  context (the controlled-bug design is the point of those
  eval entries; each entry must stand alone), so compressing it
  would trade readability for ~100 bytes, far short of the
  ~700 the Step 4 smallest-change fresh eval needs. SKILL.md
  UNCHANGED at 19,872 bytes (headroom 128). The Step 4 eval
  stays blocked; no load-bearing prose was cut to chase it.
- EVAL 011 STILL BLOCKED, 41st round: `opencode auth list`
  (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) shows
  0 credentials. No credential was requested, borrowed, or
  invented; no other agent CLI substituted.
- RIVAL MOVEMENT — NONE in the files. All five clones fetched
  live (`git ls-remote`); remote HEADs are exactly round 45's
  recorded values: mattpocock f72828b, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47.
  The local mattpocock clone was left untouched at 72188b2
  (read-only discipline, working tree clean). OPEN-ISSUE
  COUNTS, checked live with the CORRECT method (`type:issue`
  search totals — a first pass this round read the repo
  `open_issues_count` field and got 245/389/1603/102, which
  counts pull requests as well as issues and is WRONG; the
  search totals are the real numbers): mattpocock 209,
  superpowers 216, anthropics 475, addyosmani 51 — all
  UNCHANGED — and janestreet 3 → 2 (issue #27, "call recording
  missing for cross-platform calls", closed since round 45; #28
  and #26 remain open). The NEWEST OPEN ISSUE is unchanged on
  all five (mattpocock #1557, superpowers #2771, anthropics
  #2339, addyosmani #837, janestreet #28). No diff to read, no
  gate moves. Rate limit was full at the check (58/60 core
  remaining after the calls — no connector fallback needed).
- VERSION BUMP: README `## Version` 2.42.0 → 2.43.0;
  CHANGELOG gains `## 2.43.0 — 2026-12-05` above 2.42.0
  (round-46 hardening + shell-semantics correction + run-#6
  note + round-47 re-benchmark flag; the README Benchmark
  table is NOT changed — see the public-claims note).
  Files changed this round, for the parent's GitHub snapshot
  sync: scripts/check-verify-command-env.py,
  scripts/check-verify-command-eval.sh, README.md, CHANGELOG.md,
  gates/scores-round-46.md (new). SKILL.md unchanged.

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is still in the skill root. It is the loop's
working benchmark directory (DESIGN + runs + blind + cadence
state); the published repo carries a `benchmark/` folder
instead. It stays where it is — flag it every round, never
move/delete it. (Related staleness: the TOP-LEVEL
`benchmark-exec/REPORT.md` and `benchmark-exec/blind/totals.json`
are run-#1 files. Any round that reads them as current will
repeat run #1's story. Read `runs/run-N/` for the latest run.)

## Verification sweep this round (RAN — /tmp/sweep46.sh, log /tmp/sweep46.log)

SWEEP RESULT: PASS, 62 PASS steps, 0 FAIL — clean on the first
run this round (no harness bug; the round-45 lessons were
applied: check-size.sh run from the skill root, RENAMED
clean-install commands, full opencode binary path + grep "0
credentials" for eval 011). The sweep script was adapted by
hand from round 45's (/tmp/sweep46.sh). Evals via verify.sh:
001 (5/5), 002 (3/3), 003 (4/4), 005 (6/6), 006 (6/6), 007
(6/6), 009 (6/6), 010 (6/6), 012 (6/6), 013 (6/6), 015 (6/6),
016 (6/6), 017 (6/6), 018 (6/6), 019 (6/6), 020 (6/6), 021
(6/6), 022 (6/6), 023 (6/6), 024 (6/6 + repro 1/1), 025 (6/6),
026 (6/6) — all RESULT: PASS (exit 0); eval 004 route-test
21/21 PASS; eval 014 via its checker/probe
(check-answer-budget RESULT: PASS); mutation scripts RESULT:
PASS — check-route-mutations, check-frontmatter-mutations,
check-size-mutations, check-verify-fails-mutations,
check-route-probe-mutations, and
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
the negative proof), check-clarify-adr-eval (10 cases, plus the
negative proof), check-restructure-interface-eval (10 cases,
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
check-snapshot-never-rechecked-eval (11 cases, plus the negative
proof that a rigged probe fails it — with the rigged
substitution verified to have landed — plus the checker's
missing-file and empty-file fails-closed cases),
check-verify-command-eval (70 cases, 287 PASS lines = 285 case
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
copy, eval 026 6/6, the extended probe 70 cases, the files
checker and the env checker PASS on the installed copy
(benchmark-exec copied along, as noted in round 6). Eval 011
real-world: BLOCKED (no provider credential — see above).
`__pycache__` created by this round's runs cleaned out (0
remaining outside benchmark-exec). The system `python3` still
has no pytest (`No module named pytest`, verified after the
sweep) and `verify.sh` stays on its plain runner (`6 passed, 0
failed`, verified after the sweep).

SEQUENTIAL-SWEEP NOTE: the whole sweep ran as one sequential
script this round (round-25 lesson — no parallel exec calls).
The probe case counts in the sweep log include the rigged-proof
PASS lines (e.g. the extended probe logs 287 PASS lines = 285
case assertions + the rigged-substitution and rigged-probe
lines). The `FAIL` lines visible in the sweep log are the
mutation scripts' own deliberate fixture failures (a fixture
that must fail proves the checker catches it — e.g.
check-size-mutations' deliberate 20,001-byte SKILL.md) and the
probes' deliberate negative cases — not sweep failures. STEP-COUNT
NOTE: this round's sweep counts 62 steps, the same as round
45's — the coverage is identical (same evals, probes,
mutations, checkers, plugin test, eval-011 block, and 7
clean-install sub-steps); the extended probe inside it grew
from 65 to 70 cases.

## Stop-condition verdict: NEW GOAL, NOT YET MEASURED

The benchmark is the target, not the self-scored rubric. Run #6
says ours 25/30, 6th (LAST) on the identical skill text that
scored 28/30 four times before — sampling noise, not a
regression, but the measured result. The rubric says 1100/1100,
+260 over the best rival — self-scored, not the verdict. This
round shipped the next depth rung into the checker machinery
and left SKILL.md untouched, so whether the round-45 text
changes (length cap, T02 log, T07 question) move the ranking
is unmeasured until the round-47 re-benchmark. The goal (first
by a large margin) is not yet measured as met. The honest range
across runs #2–#6 is 25–28. The loop continues. Round-46
candidate for round 47 (UNVERIFIED — needs a live rig first,
do not claim): a sourced path with `$VAR` set by the CALLER's
leading assignment to a LAUNCHER script (`envdir=/tmp/x sh
run-tests.sh`, where run-tests.sh sources `"$envdir/env.sh"`;
the script runs as a child with envdir in its environment, so
the shell expands it — but the checker's script-body expansion
uses only script-local assignments, so the caller's envdir
never reaches the sourced-file resolution). Sibling spelling:
`envdir=/tmp/x sh -c '. "$envdir/env.sh"; pytest ...'` (the
outer assignment into a `-c` string). Record as candidate only.

## Lessons for round 47

- SHELL SEMANTICS, measured this round: a same-command leading
  assignment does NOT feed the expansion of that command's own
  arguments (`VAR=x cmd "$VAR"` expands empty in dash and bash)
  — the closable live spellings are the `;`-separated
  assignment and its `&&`/`export` siblings. A variable set
  only in the calling shell is not recoverable from the state
  file and stays a known limit (an os.environ fallback was
  considered and rejected: it would make checker results
  depend on the invoking shell, not the state file).
- OPEN-ISSUE COUNT METHOD, re-confirmed the hard way: the repo
  `open_issues_count` field counts pull requests as well as
  issues — this round's first pass read 245/389/1603/102 and
  was wrong. The correct method is the `type:issue` search
  total (209/216/475/51/2), with the newest open issue taken
  from the issues list filtered to items without a
  `pull_request` key. Always use the search total; never quote
  the repo field.
- JANESTREET 3 → 2: issue #27 ("call recording missing for
  cross-platform calls") closed since round 45; #28 and #26
  remain open, newest still #28. No file changed (HEAD
  45a7e47), so no gate moves — issue counts are a watch metric,
  not a gate.
- TRIM HUNT, 15TH FAILURE: the only repeated phrase in SKILL.md
  is the load-bearing "same cart bug" setup in Worked example
  2 — compressing it would trade readability for ~100 bytes
  against a ~700-byte need. The hunt succeeds only on true
  redundancy; do not cut load-bearing prose to chase the Step 4
  eval. It stays blocked.
- -W ERROR NUANCE, unchanged: a `-p` plugin's ini ignore defeats
  `-W error` via the interpreter (`python -W error -m pytest`)
  or PYTHONWARNINGS, but NOT via pytest's own `-W` option,
  which takes precedence over ini values. The probe's
  defeats-`-W error` assertion uses the interpreter spelling.
  A proving command carrying pytest's `-W error` records
  failures, not a false pass — this is pytest precedence, not
  a checker gap, and not a candidate.
- GO-AHEAD STANDS: Kamal answered yes on 2026-12-05 ~17:22 —
  do NOT ask him again. Rigs, probe, and sweep may run.
- ROUND-41 RIG FILES: still forbidden — never opened, run,
  copied, moved, or inspected. Re-rig from scratch every round.
- SWEEP HARNESS LESSONS, all applied this round with a clean
  first run: check-size.sh reads SKILL.md relative to the
  working directory (run it from the skill root); clean-install
  uses the RENAMED commands (`cp -r opencode-skills
  .opencode/skills/opencode-skills`); eval 011 uses the full
  opencode binary path + grep "0 credentials".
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
  was full this round (58/60 remaining after the calls), so no
  connector fallback was needed. When it is exhausted, the
  GitHub connector's `issue_read` (Kamal's own authenticated
  connection) is the documented fallback for a direct fetch.
  Search corroborates but is never the direct-fetch standard.
- BENCHMARK TABLE: the README Benchmark table still cites run
  #5 (28/30, tied 1st). Updating it to run #6 (25/30, 6th) is
  Kamal's decision, not the loop's — do not update it in a
  round without his say-so.
- RIVAL-MOVEMENT LESSON, re-confirmed: after 39 rounds of no
  movement, mattpocock moved in round 42. The procedure that
  worked: fetch each clone live, compare remote HEAD to local
  HEAD, read the full diff of any new commit, score the changed
  lines against the rubric gates by content (not by theme
  adjacency), and record the remote HEAD + analysis while
  leaving the local clone untouched at its old HEAD (read-only
  discipline). This round nothing moved, so the round-45 scores
  stand as verified.
- `benchmark-exec/` in the skill root — flag every round, never
  move/delete. The published repo carries a `benchmark/` folder
  instead.
- The next blind re-benchmark is due at round 47 (last
  benchmarked round 43, run #6) — flag it, do not act on it.
  Never re-benchmark from the loop itself.
- NEVER re-stage Eval 011 (blocked 41 rounds on an OpenCode
  provider credential in the VM). Do not request, borrow, or
  invent a credential; do not substitute another agent CLI.
- NEVER re-audit check-size.sh, check-verify-fails.sh,
  verify.sh, check-frontmatter.py, route-test.py, the plugin
  test, the router commands, or the round-17–46 checker/probe
  pairs — all audited/clean/fixed. The round-40 deepened env
  checker, extended probe, round-44 deglue hardening, round-45
  quoted-source hardening, and round-46 command-line hardening
  are negative-proved.
