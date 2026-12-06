# Round 50 scores — 2026-12-05

## ROUND 50 STATUS: COMPLETED

This round COMPLETED its core work under Kamal's 2026-12-05 ~17:22
go-ahead ("اگه مشکل امنیتی نداره اجرا کنیم") — do NOT ask him
again; he has answered yes. The round-50 candidate was re-rigged
FROM SCRATCH in /tmp/r50b-nested/, /tmp/r50b-cmdline/,
/tmp/r50b-trans/ and /tmp/r50b-sourced/ (plus a fresh throwaway
venv /tmp/r50b-venv with pytest 9.2.0), shown live to pass the
current triple (checker + probe + sweep) before any claim, closed
with a hard gate + a permanent eval (cases CA/CB/CC/CD,
negative-proved), and the full verification sweep ran: SWEEP
RESULT: PASS (62 PASS steps, 0 FAIL — on the isolated re-run;
see "Sweep collision" below for why the first run read 59/62).
SKILL.md is UNCHANGED at 19,872 bytes (the trim hunt found no
clean redundancy this round, so the Step 4 smallest-change fresh
eval stays blocked). README/CHANGELOG → v2.47.0. The push itself
is the parent's step (no git repo lives in the working folder;
the GitHub snapshot sync records commits per the round-44
pattern) — the changed files are listed at the end of this file
for the sync.

PROVENANCE, stated plainly: a first round-50 coordinator ran
22:35–22:52 Tehran today and was interrupted by a cron execution
timeout. It wrote NO scores file and NO changelog entry, but it
HAD already written the checker fix (the "Round 50" docstring and
the expand_pythonpath logic in
scripts/check-verify-command-env.py), the probe cases CA/CB/CC/CD
and the round-50 header in scripts/check-verify-command-eval.sh.
This round did NOT trust any of that on faith: it rebuilt all
four rigs from scratch in new directories, reconstructed the
pre-fix (round-49 behaviour) env checker by reverting ONLY the
round-50 expansion code (diff verified to touch nothing else),
re-ran every live check against the fresh rigs, and re-ran the
full probe (359 PASS lines) and the full sweep (62/62). The
previous attempt's /tmp rig files were never opened, run, copied
or moved — only their names were listed to confirm what survived
on disk. The checker fix and probe cases as they stand are
therefore verified live by THIS round, whatever their author.
PARALLEL CLOSURE COORDINATOR: a second round-50 coordinator
("round 50 (closure)", spawned by the main agent 37 seconds
after this one) worked the same round in parallel — it wrote
the 2.47.0 CHANGELOG entry and the README bump while this round
was still running, and ran the parallel sweep that collided
with this round's first sweep run (see "Sweep collision").
This round removed the duplicate CHANGELOG entry its own edit
created and updated the benchmark sections below to run #7,
which completed during the round. The sibling coordinator was
still running when this round finished; the parent should treat
the two round-50 closures as one round and reconcile the
scores file if the sibling writes its own.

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

Evidence: the nested-PYTHONPATH candidate was proven live on
fresh rigs (see "Round-50 work"); the checker fix and probe
extension are in the skill; the sweep passed 62/62; the SKILL.md
byte count is verified (19,872 bytes, headroom 128). All five
rival clones fetched live this round are at exactly the same
remote HEADs round 49 recorded — mattpocock f72828b,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47 — so no rival file changed and no gate moves.
The local mattpocock clone was left untouched (read-only
discipline). Open-issue counts were re-checked live from the
GitHub API this round with the CORRECT method (`type:issue`
search totals — see the lesson below): all five UNCHANGED
(mattpocock 209, superpowers 216, anthropics 475, addyosmani
51, janestreet 2); the newest open issue is unchanged on all
five (mattpocock #1557, superpowers #2771, anthropics #2339,
addyosmani #837, janestreet #28) — see "Round-50 work". The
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

RE-BENCHMARK COMPLETED DURING THIS ROUND: run #7 finished
while this round was running (live run 21:57–22:30 Tehran,
scored the same day; resumed after a cron timeout at the
scoring stage — T10 scored by the resume coordinator, all else
as run). Cadence-state.md now records: "completed: version
2.44.0, round 47, score 26/30, rank 2 (tied with addyosmani
26/30), 2026-12-05 (run #7)". The next blind re-benchmark
falls due at round 51 (last benchmarked round 47). NEVER
re-benchmark from the loop itself — run #7 was a separate blind
run the parent ordered. Do not touch benchmark-exec/.

## Benchmark run #7 — the NEW current truth (read from runs/run-7/)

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
round-51 candidate below (a `-p` plugin name in a variable)
is a checker-depth rung, not a benchmark-text change; whether
any of it moves run #8 is for the next blind run to measure —
NEVER re-benchmark from the loop.

PUBLIC-CLAIMS NOTE (for Kamal, not this round to decide): the
skill was published 2026-12-05 and the launch posts (Dev.to,
LinkedIn) cite run #5's 28/30 tied-1st result. Run #6, on the
identical skill text, measures 25/30, 6th. The published numbers
are a real past measurement, not invented — but they are no
longer the latest measurement. Kamal DECIDED 2026-12-05 20:40
(widget tap) to leave the run-#5 claim as-is until the next
benchmark — do not re-ask. The 2.47.0 push in this round does NOT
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

Unchanged from round 49 — no gate moves. The checker hardening
targets benchmark behavior; every rubric gate is already at the
ceiling 100 and no rival file changed:

| Category | Us v2.47 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

Unchanged from round 49 — no skill file changed in a way that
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

| | Us v2.47 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 49 — no gate moves (SKILL.md is 19,872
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
- J: 20,20,20,20,20 / 20,20,0,0,0 / 20,20,10,0,20 / 10,20,0,0,0 /
  20,20,0,20,10 / 20,20,0,0,0
- K: 20,20,20,20,20 / 0,10,0,0,0 / 10,10,10,20,10 / 0,0,10,10,0 /
  10,0,20,10,10 / 0,0,0,0,0

## Round-50 work (what was done)

- GO-AHEAD STANDS: Kamal answered yes on 2026-12-05 ~17:22 —
  do NOT ask him again. Rigs, probe, and sweep ran.
- CANDIDATE PROVEN LIVE BEFORE CLAIMING (re-rigged FROM SCRATCH
  in /tmp/r50b-nested/, /tmp/r50b-cmdline/, /tmp/r50b-trans/ and
  /tmp/r50b-sourced/ via a fresh build script /tmp/r50b-build.sh
  written this round; the interrupted attempt's /tmp rig files
  were never opened, run, copied, or moved — only listed by name
  — and no file contents of theirs were read): a `PYTHONPATH`
  value that itself contains a `$VAR` (`export
  PYTHONPATH="$base/pluglib"`) is collected by the
  NESTED_PYTHONPATH capture literally and never expanded, so the
  directory never resolves and a `-p` plugin inside it is never
  scanned. The rigs: a throwaway venv (pytest 9.2.0),
  tests/test_order.py + tests/order.py (from eval 026, with the
  UserWarning in total() via _legacy_round), env.sh exporting
  PYTHONPATH to a pluglib, hidewarn.py with a
  `pytest_configure` hook calling
  `addinivalue_line("filterwarnings", "ignore::UserWarning")`,
  state.md whose proving command is the command line itself,
  run VERBATIM from the state file. Pre-fix, ALL FOUR checkers
  pass live (exit 0 on the round-28 checker, the round-29 files
  checker, and the reconstructed pre-fix env checker — a copy of
  the current checker with ONLY the round-50 expansion reverted,
  diff-verified to touch nothing else) on ALL FOUR rigs; live
  runs 6/6 clean, warning invisible; the plugin defeats `-W
  error` via the interpreter spelling (`python -W
  error::UserWarning -m pytest`, exit 0, 6 passed); no-export
  control exit 4 "No module named 'hidewarn'" (the plugin
  resolves ONLY through the sourced-file PYTHONPATH); no-plugin
  control (CA only) 6 passed, 6 warnings. The `-W error` nuance
  is unchanged from round 45: pytest's OWN `-W` option takes
  precedence over the plugin's ini value, so that spelling fails
  instead — this is pytest precedence, not a checker gap, and
  the probe's defeats-`-W error` assertion uses the interpreter
  spelling, as in rounds 33–49. Post-fix the env checker FAILs
  exit 1 naming hidewarn.py on all four rigs, while the
  round-28 and round-29 checkers still PASS and the real state
  file still PASSes.
- CHECKER FIX (written by the interrupted attempt, re-verified
  live by this round — see Provenance above): the env checker
  now expands `$VAR` in a PYTHONPATH value against the
  environment in force at that assignment — in
  `follow_script`'s `expand_pythonpath` (each value expands
  against `env_at(pos)`: the caller's variables, the script's
  own earlier assignments), plus a second pass that re-expands
  each own value once the sourced files' assignments are known
  (a value built from a variable a file sourced earlier sets),
  dropping literal first-pass entries that still carry an
  unexpanded `$VAR`. The leading-assignment PYTHONPATH values
  on a proving command line were already expanded by round 49.
  The fix covers all four shapes: nested (script's own earlier
  assignment), command-line (sourced file sets both), transitive
  (command line sets base, sourced file sets PYTHONPATH from
  it), and sourced-then-used (script sources base, then sets
  PYTHONPATH from it).
- PROBE EXTENDED (cases CA/CB/CC/CD, 6 assertions each —
  suppression works, defeats -W error, no-export control, old
  checker blind, files checker blind, env checker catches):
  CA the nested-value pair in a launcher script, CB the same
  pair on the proving command line, CC the transitive spelling
  (command-line `base` into a sourced file's PYTHONPATH), CD the
  sourced-then-used spelling (launcher sources `base`, then sets
  PYTHONPATH itself). Inserted before the "# Negative proof"
  block; header paragraph added ("Deepened in round 50 (82
  cases)"). 78 → 82 cases, 335 → 359 PASS lines (357 case
  assertions + the 2 rigged-proof lines). Full probe: RESULT:
  PASS, exit 0 (on the second run — the first run failed only
  because the probe's own throwaway venv build hit a transient
  ensurepip failure; see "Venv flakiness" below).
- SWEEP COLLISION (harness, not a skill failure — read before
  trusting the first run's 59/62): the first sweep run read 59
  PASS / 3 FAIL — clean-install extended probe (exit 1),
  clean-install files checker (exit 2), clean-install env
  checker (exit 2) — all three failing with "can't open file
  'scripts/...': No such file or directory" mid-run, and the
  sweep log carries a SECOND clean-install block after the
  SWEEP RESULT line. That fingerprint is a second sweep process
  sharing /tmp/r50-install and /tmp/sweep50.log and running
  `rm -rf /tmp/r50-install` while the first sweep was still
  inside it. The re-run used isolated paths (/tmp/sweep50b.sh,
  /tmp/sweep50b.log, /tmp/r50b-install2) and passed clean:
  62/62, SWEEP RESULT: PASS. A manual clean-install probe from
  a fresh installed copy also passed (359 PASS lines), and both
  checkers pass on the installed copy. LESSON for round 51:
  never share the sweep's /tmp paths between runs — give every
  sweep run its own log and install directory (the isolated
  re-run is the proof this works). The sweep script itself is
  otherwise unchanged from round 49 (adapted by sed:
  sweep49→sweep50, r49-install→r50-install, probe 78→82 cases).
- TRIM HUNT FAILED AGAIN (19th round without a funded trim):
  a 5/6-gram repeat scan of SKILL.md found the same result as
  round 49 — the only phrase repeated more than twice is "the
  same cart bug" setup (5–6 occurrences in Worked example 2)
  — but it is load-bearing context (the controlled-bug design
  is the point of those eval entries; each entry must stand
  alone), so compressing it would trade readability for ~100
  bytes, far short of the ~700 the Step 4 smallest-change
  fresh eval needs. The only other repeats occur twice and are
  short functional phrases, not compressible redundancy.
  SKILL.md UNCHANGED at 19,872 bytes (headroom 128). The Step 4
  eval stays blocked; no load-bearing prose was cut to chase it.
- EVAL 011 STILL BLOCKED, 45th round: `opencode auth list`
  (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) shows
  0 credentials. No credential was requested, borrowed, or
  invented; no other agent CLI substituted.
- RIVAL MOVEMENT — NONE in the files. All five clones fetched
  live (`git ls-remote`); remote HEADs are exactly round 49's
  recorded values: mattpocock f72828b, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47.
  The local mattpocock clone was left untouched
  (read-only discipline). OPEN-ISSUE COUNTS, checked live with
  the CORRECT method (`type:issue` search totals — never the
  repo `open_issues_count` field, which counts pull requests
  too): mattpocock 209, superpowers 216, anthropics 475,
  addyosmani 51, janestreet 2 — all UNCHANGED. The NEWEST OPEN
  ISSUE is unchanged on all five (mattpocock #1557, superpowers
  #2771, anthropics #2339, addyosmani #837, janestreet #28).
  No diff to read, no gate moves. Rate limit at the check:
  core 53/60, search 10/10 (unauthenticated API — the `gh`
  CLI is not logged in, and no login was attempted; no
  connector fallback needed). Note: the newest-issue check
  needs per_page=10 on the issues list — per_page=1 can return
  a PR, which the non-PR filter then drops to an empty list.
- VENV FLAKINESS (environment, not the skill): `python3 -m
  venv` failed once this round at the ensurepip step and
  succeeded on retry; `pip install pytest` showed proxy
  retries but installed 9.2.0; the probe's first full run
  failed ONLY on its own venv build ("FAIL pytest venv could
  not be built (venv 1, pip 1)") and passed clean on retry.
  A live `exec` call was also killed once mid-run with no
  output (the r50b-live.sh first run died after CD's -W error
  line; the identical re-run completed 25/25 + 4/4). If a rig
  or probe fails at the venv-build step, retry once before
  treating it as a real failure.
- VERSION BUMP: README `## Version` 2.46.0 → 2.47.0;
  CHANGELOG gains `## 2.47.0 — 2026-12-05` above 2.46.0.
  NOTE ON WHO WROTE IT: a parallel round-50 closure coordinator
  (spawned by the main agent 37 seconds after this coordinator,
  agent a66d4e95…) was working the same round at the same time
  — it bumped the README and wrote the 2.47.0 CHANGELOG entry
  (which cites run #7's result) while this round was still
  running. This round's own CHANGELOG edit then landed a
  SECOND 2.47.0 entry below it; the duplicate was removed this
  round, leaving exactly one 2.47.0 entry (the parallel
  coordinator's, citing run #7). The same parallel coordinator
  also ran a sweep sharing /tmp/r50-install and /tmp/sweep50.log
  — that is the "parallel sweep" behind the first run's 59/62
  (see "Sweep collision"). The README Benchmark table is NOT
  changed by either entry — see the public-claims note.
  Files changed this round, for the parent's GitHub snapshot
  sync: scripts/check-verify-command-env.py,
  scripts/check-verify-command-eval.sh, README.md, CHANGELOG.md,
  gates/scores-round-50.md (new). SKILL.md unchanged.

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is still in the skill root. It is the loop's
working benchmark directory (DESIGN + runs + blind + cadence
state); the published repo carries a `benchmark/` folder
instead. It stays where it is — flag it every round, never
move/delete it. (Related staleness: the TOP-LEVEL
`benchmark-exec/REPORT.md` and `benchmark-exec/blind/totals.json`
are run-#1 files. Any round that reads them as current will
repeat run #1's story. Read `runs/run-N/` for the latest run.)

## Verification sweep this round (RAN — isolated re-run /tmp/sweep50b.sh, log /tmp/sweep50b.log + /tmp/sweep50b.out)

SWEEP RESULT: PASS, 62 PASS steps, 0 FAIL — on the isolated
re-run (see "Sweep collision" above; the first run's 59/62 was
a shared-/tmp harness collision, not a skill failure). Evals
via verify.sh: 001 (5/5), 002 (3/3), 003 (4/4), 005 (6/6), 006
(6/6), 007 (6/6), 009 (6/6), 010 (6/6), 012 (6/6), 013 (6/6),
015 (6/6), 016 (6/6), 017 (6/6), 018 (6/6), 019 (6/6), 020
(6/6), 021 (6/6), 022 (6/6), 023 (6/6), 024 (6/6 + repro 1/1),
025 (6/6), 026 (6/6) — all RESULT: PASS (exit 0); eval 004
route-test 21/21 PASS; eval 014 via its checker/probe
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
check-verify-command-eval (82 cases, 359 PASS lines = 357 case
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
copy, eval 026 6/6, the extended probe 82 cases, the files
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
PASS lines (e.g. the extended probe logs 359 PASS lines = 357
case assertions + the rigged-substitution and rigged-probe
lines). The `FAIL` lines visible in the sweep log are the
mutation scripts' own deliberate fixture failures (a fixture
that must fail proves the checker catches it — e.g.
check-size-mutations' deliberate 20,001-byte SKILL.md) and the
probes' deliberate negative cases — not sweep failures. STEP-COUNT
NOTE: this round's sweep counts 62 steps, the same as round
49's — the coverage is identical (same evals, probes,
mutations, checkers, plugin test, eval-011 block, and 7
clean-install sub-steps); the extended probe inside it grew
from 78 to 82 cases.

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
The loop continues. Round-51 candidate for round 51
(UNVERIFIED — needs a live rig first, do not claim): a `-p`
plugin NAME carried in a variable (`plugin=hidewarn;
pytest -p $plugin ...` — `plugin_module_names` takes the token
literally, so it looks for a module named `$plugin` and never
scans hidewarn). Record as candidate only.

## Lessons for round 51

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
- SWEEP COLLISION (round 50, harness): two sweep processes
  sharing /tmp/r50-install and /tmp/sweep50.log corrupt each
  other — the second run's `rm -rf` deletes the install dir
  while the first is still inside it, and the log carries a
  second clean-install block after the SWEEP RESULT line. Give
  every sweep run its own log and install directory (the
  isolated re-run /tmp/sweep50b.sh + /tmp/r50b-install2 passed
  62/62). If a clean-install step fails with "can't open file
  'scripts/...'", check for a parallel sweep before blaming
  the skill.
- VENV FLAKINESS (round 50, environment): `python3 -m venv`
  can fail once at ensurepip and succeed on retry; `pip
  install pytest` shows proxy retries; a live exec call can
  be killed mid-run with no output. Retry once before treating
  a venv-build or exec failure as real.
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
- TRIM HUNT, 19TH FAILURE: the only phrase repeated more than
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
  round. (This round listed /tmp/r50-* names only; the fix and
  probe cases the interrupted attempt left behind were
  re-verified live from scratch — fresh rigs, a reconstructed
  pre-fix checker, a full probe run and a full sweep — before
  any claim was recorded.)
- SWEEP HARNESS LESSONS, all applied this round with a clean
  re-run: check-size.sh reads SKILL.md relative to the
  working directory (run it from the skill root); clean-install
  uses the RENAMED commands (`cp -r opencode-skills
  .opencode/skills/opencode-skills`); eval 011 uses the full
  opencode binary path + grep "0 credentials". The plugin test
  prints `RESULT: PASS` but never prints `4 passed` — grep
  `RESULT: PASS` for it. And /tmp does not survive a service
  restart: round 46's sweep script was gone in round 47, so
  the sweep script is re-derived from the previous round's by
  sed (sweep49→sweep50, install dir, probe case count) — keep
  sweep scripts in the skill folder's own history or re-derive
  them; do not assume /tmp persists. NEW HARNESS LESSON: the
  round-47 sweep script DID survive in /tmp this round, so the
  sed adaptation worked — but survival is luck, not a promise.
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
  was at 53/60 this round, search 10/10, so no connector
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
  discipline). This round nothing moved, so the round-49 scores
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
- NEVER re-stage Eval 011 (blocked 45 rounds on an OpenCode
  provider credential in the VM). Do not request, borrow, or
  invent a credential; do not substitute another agent CLI.
- NEVER re-audit check-size.sh, check-verify-fails.sh, verify.sh,
  check-frontmatter.py, route-test.py, the plugin test, the
  router commands, or the round-17–50 checker/probe pairs — all
  audited/clean/fixed. The round-40 deepened env checker,
  round-44 deglue hardening, round-45 quoted-source hardening,
  round-46 command-line hardening, round-47 inherited-variable
  hardening, round-48 sourced-file-variable hardening, round-49
  nested-value hardening, and round-50 nested-PYTHONPATH
  hardening are negative-proved.
