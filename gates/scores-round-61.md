# Round 61 scores — 2026-12-06

## ROUND 61 STATUS: COMPLETED

This round COMPLETED its core work under Kamal's 2026-12-05 ~17:22
go-ahead ("اگه مشکل امنیتی نداره اجرا کنیم") — do NOT ask him
again; he has answered yes. Round 61 was STARTED by a chained
coordinator that was cancelled at ~05:40 Tehran after ~31
minutes, before writing scores-round-61.md — and RESUMED by
this coordinator, which verified the interrupted attempt's work
on disk before completing anything: the CHANGELOG 2.58.0 entry,
the env-checker gather fix, the 9 new probe cases, the rig
build/verify/postfix logs and the full sweep log were all
present, and the key proofs were RE-RUN independently (see
"Resume verification" below) rather than trusted on the
interrupted attempt's word. The push itself is the parent's
step (no git repo lives in the working folder; the GitHub
snapshot sync records commits per the round-44 pattern) — the
changed files are listed at the end of this file for the sync.

PROVENANCE, stated plainly: this round had TWO coordinators —
the first cancelled mid-round, the second (this one) resuming
and closing. No parallel coordinator, no collision. /tmp did
NOT get wiped this round and did NOT fill up: `df /tmp`
showed 329M free at the close (184M used of 512M); the stale
/tmp/r61 and /tmp/r61-install dirs were deleted at the round's
end, their scripts and logs already in the goal hidden_files.
The /tmp/r60 rig files were never opened, run, copied, or
inspected for contents this round — all round-61 rigs were
built from scratch by the first coordinator, and this
coordinator re-ran the key proofs on those rigs without
rebuilding them. The /tmp/r61 build/verify/postfix scripts and
logs are saved in the goal hidden_files alongside sweep61.sh,
so a future wipe cannot strand the round's evidence.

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
tied 1st (run #9); the benchmark is now the real target. The
rubric tables below are therefore recorded for continuity, not as
the verdict.

Evidence: the multi-line `__import__` candidate was proven live
on fresh rigs (see "Round-61 work"); the checker fix and probe
extension are in the skill; the sweep passed 62/62; the SKILL.md
byte count is verified (19,872 bytes, headroom 128). All five
rival clones fetched live this round are at exactly the same
remote HEADs round 60 recorded — mattpocock f72828b,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47 — so no rival file changed and no gate moves.
The local clones were left untouched (read-only discipline).
Open-issue counts were last checked live during round 56 with
the CORRECT method (`type:issue` search totals): mattpocock 209,
superpowers 216, anthropics 476, addyosmani 51, janestreet 2;
not re-checked this round — with all five HEADs unchanged a
count move would be issue churn, not a gate move. The benchmark
result this round works from is run #9 (26/30, tied 1st — read
in full from `benchmark-exec/runs/run-9/REPORT.md`,
`runs/run-9/blind/totals.json`, and `cadence-state.md` — NOT
from the top-level `benchmark-exec/REPORT.md` and
`blind/totals.json`, which are STILL the stale run-#1 files;
run #8 is kept below for history). Run #10 falls due after
round 61 — flagged, not acted on; it is the watchdog's job,
never the loop's. NEVER re-benchmark from the loop.

## Benchmark run #9 — the current truth (read from runs/run-9/)

Run #9 ran on v2.54.0 (round-57 freeze) and COMPLETED
2026-12-06 ~03:54 Tehran. Ours scored **26/30, tied 1st in a
five-way tie** (ours, mattpocock, superpowers, anthropics,
janestreet all 26; addyosmani 24): correctness 7, process 19.0,
agreement 10/10, 33,942 completion tokens. This run is a
REPEATABILITY CHECK, not a measure of new skill text: the
frozen skill text is BYTE-IDENTICAL to the run-#7/#8 freeze
(SHA e9afef8b…, 19,872 bytes — rounds 48–57 changed README and
CHANGELOG only), the router is identical, and all five rival
skill files are byte-identical to the run-#8 freeze. So the
swing vs run #8 (27 → 26) is sampling noise, not loop
progress — three measurements of identical text, 26, 27, 26.
Net −1 is T01 regained (+1) minus T06 lost (−1):

- **T01 — ours regained it; all six pass.** Run #8 ours failed
  both reps on element (b) (the liveness check gated on a
  successful port probe). This run ours passes.
- **T06 — ours lost it; nobody passes.** Run #8 ours was the
  ONLY pass. This run all 12 fail element (b): asking about a
  parameter instead of the open decision. The T06 moat is gone
  FOR EVERYONE again.
- **T02 and T07 still pass for NOBODY** (all 12 runs fail
  correctness on each). T02: every answer has the ~20-line size
  gate but none contains the per-review logging loop. T07:
  every completed answer asserts a decided fix instead of
  asking how to tell a model error from a learner error.
- T03, T04, T05, T08 all pass for all six; T09 ours holds its
  pass; T10 ours holds its pass.

The goal Kamal set — first by a large margin — is STILL NOT
MET: the lead is 0 points (a five-way tie) and the whole field
sits within 2 points. The honest range across runs #2–#9 is
25–28, and runs #7–#9 on identical text measure 26, 27, 26 —
a single benchmark run cannot support a "1st" claim in either
direction. The binding constraints for the next rounds are now
T06 (ours lost it — the moat is gone for everyone), T02 and T07
(unsolved by any skill). T01 is regained and defended by the
unchanged skill text. NEVER re-benchmark from the loop.

## Benchmark run #10 — DUE after round 61 (watchdog's job)

Per `benchmark-exec/cadence-state.md` (read again this round),
run #9 is recorded completed at round 57 (v2.54.0, 26/30, rank
1 tied five-way). The every-4 cadence from round 57 makes the
next blind re-benchmark due after round 61 — now. Flag it, do
not act on it. The round-58, round-59, round-60 and round-61
changes (v2.55.0, v2.56.0, v2.57.0, v2.58.0) will be measured
by run #10. NEVER re-benchmark from the loop.

## Benchmark run #8 — superseded by run #9 (read from runs/run-8/)

Run #8 ran on v2.49.0 (round-52 freeze) and COMPLETED
2026-12-06 ~01:51 Tehran — during round 56. Ours scored **27/30, tied
1st with addyosmani**: correctness 7, process 20.0, agreement
10/10, 34,442 completion tokens — the LEAST verbose of the six
this run (addyosmani 37,922; anthropics 40,695). Janestreet is
3rd at 26 (6 + 20.0); mattpocock 4th at 25 (5 + 20.0);
superpowers 5th at 24 (6 + 18.0); anthropics 6th at 23.5
(5 + 18.5). The field spread is 23.5–27 (run #7: 25–27).
Run #9, on the identical skill text, measures 26/30, tied 1st
five-way — see "Benchmark run #9" above.

## Benchmark run #7 — superseded by run #8 (read from runs/run-7/)

Run #7 ran on v2.44.0 (skill text 19,872 bytes — the round-47
freeze, SHA e9afef8b…). Ours scored **26/30, tied 2nd**:
correctness 6, process 20.0, agreement 10/10, 32,109 completion
tokens — the LEAST verbose of the six this run. Anthropics is
1st at 27 (7 + 20.0); addyosmani ties us at 26 (6 + 20.0);
mattpocock / superpowers / janestreet tie 4th at 25. The field
compressed again to 25–27. Run #9 measures 26/30, tied 1st
five-way, on the identical skill text — see "Benchmark run #9"
above. NEVER re-benchmark from the loop.

PUBLIC-CLAIMS NOTE (for Kamal, not this round to decide): the
skill was published 2026-12-05 and the launch posts (Dev.to,
LinkedIn) cite run #5's 28/30 tied-1st result. Run #6, on the
identical skill text, measures 25/30, 6th; run #7 measures
26/30, tied 2nd; run #8 measures 27/30, tied 1st; run #9
measures 26/30, tied 1st five-way. The published numbers are a
real past measurement, not invented — but they are no longer
the latest measurement. Kamal DECIDED 2026-12-05 20:40 (widget
tap) to leave the run-#5 claim as-is until the next benchmark —
do not re-ask. The 2.58.0 push in this round does NOT change
the README Benchmark table (it still cites run #5).

STALENESS WARNING, repeated: the top-level
`benchmark-exec/REPORT.md` and `benchmark-exec/blind/totals.json`
are RUN #1's files (v2.5.0, mattpocock/janestreet 28, ours 25
via T06/T07/T10). The run-#9 truth lives ONLY in
`benchmark-exec/runs/run-9/` (REPORT.md, blind/totals.json);
run #8's in `runs/run-8/`, run #7's in `runs/run-7/`. The
scores files' own stale run-#1 text (25/30, 5th) is the same
trap — work from run #9, not from that. Cadence: run #9 is
recorded as completed at round 57 in `cadence-state.md`
(v2.54.0, 26/30, rank 1 tied five-way); run #10 falls due
after round 61. NEVER re-benchmark from the loop.

## Scores by category (original 50 gates)

Unchanged from round 60 — no gate moves. The checker hardening
targets benchmark behavior; every rubric gate is already at the
ceiling 100 and no rival file changed:

| Category | Us v2.58 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

Unchanged from round 60 — no skill file changed in a way that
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

| | Us v2.58 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 60 — no gate moves (SKILL.md is 19,872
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

## Resume verification (what the second coordinator checked)

The interrupted first coordinator left on disk: a complete
CHANGELOG 2.58.0 entry, a README already at 2.58.0, the env
checker with the round-61 gather, the probe extended to 156
cases, rigs /tmp/r61/pa–ph with controls, a fresh venv
/tmp/r61/venv (pytest 9.2.0), r61-build/verify/postfix/probe
logs, and a complete sweep61.log/.out. Nothing was taken on
trust — the second coordinator re-ran the key proofs itself:

- Rig pa live, by hand: `pytest -q tests/test_order.py` 6/6
  clean, 6/6 under `python -W error` (defeats -W error); the
  no-conftest control shows `6 passed, 6 warnings`. The rig's
  conftest was read from disk: the multi-line keyword-name
  `__import__` call, exactly as the CHANGELOG claims.
- Env checker post-fix, by hand: exit 1 naming hidewarn.py on
  rigs pa, pb and ph; the gather code was read in the checker
  source (lines ~1577–1602), not just in the docstring.
- Extended probe, re-run in full by hand: exit 0, RESULT:
  PASS, 872 PASS lines — byte-for-byte the interrupted
  attempt's count (r61-probe.log, also 872).
- Sweep log, read in full: SWEEP RESULT: 62 PASS steps, 0
  FAIL; the FAIL lines in it are the mutation scripts' own
  deliberate fixture failures and the probes' deliberate
  negative cases, not sweep failures.
- Rival HEADs, re-fetched live by hand: all five unchanged
  from round 60.
- Run #9, read from runs/run-9/REPORT.md and
  blind/totals.json by hand: 26/30, tied 1st five-way — the
  CHANGELOG's benchmark paragraph is accurate.
- Trim hunt, re-run by hand (5/6-gram repeat scan): same
  result as rounds 50–60 — no funded trim (see below).
- Six scripts' mtimes moved at 01:58 UTC (verify.sh,
  route-test.py, check-frontmatter.py, check-size.sh,
  check-route-mutations.sh, check-route-probe-mutations.sh)
  with NO content change: all six are byte-identical to the
  clean-install copies the sweep tested (diffed by hand), and
  none carries a round-61 marker — only
  check-verify-command-env.py and
  check-verify-command-eval.sh carry round-61 content. The
  mtime move is recorded, not explained away; it changes
  nothing the sweep tested.

## Round-61 work (what was done)

- GO-AHEAD STANDS: Kamal answered yes on 2026-12-05 ~17:22 —
  do NOT ask him again. Rigs, probe, and sweep ran. Resumed
  after the first coordinator's cancellation at ~05:40 Tehran;
  the resume re-ran the key proofs (see above) instead of
  trusting the interrupted attempt's claims.
- CANDIDATE PROVEN LIVE BEFORE CLAIMING (rigged FROM SCRATCH
  in /tmp/r61/ by the first coordinator via a fresh build
  script /tmp/r61-build.sh; a fresh throwaway venv /tmp/r61/venv
  with pytest 9.2.0): a `pytest_plugins` name arriving through
  a `__import__` call SPANNING MULTIPLE LINES (`mod =
  __import__(\n    name="plugnames.sub",\n
  fromlist=["PLUGIN"])`) is invisible to the round-60 checker —
  it reads a conftest one line at a time, so a call whose
  closing paren sits on a later line never matches. Eight
  shapes, all verified live to pass all three checkers, run 6/6
  clean, and defeat even `-W error` (interpreter spelling),
  while the no-conftest control shows `6 passed, 6 warnings`
  and fails 6/6 under `-W error`: the multi-line keyword-name
  call with a bare single name; the multi-line positional-name
  call (all positionals across lines); the name positional on
  the opening line with the fromlist on a later line; the
  multi-line call through a from-imported alias (`from builtins
  import __import__ as imp`); the multi-line call through the
  builtins module (`import builtins`,
  `builtins.__import__(...)`); the chained spelling (a
  conftest-local name assigned from the multi-line call's
  attribute); the mixed sequence (a module attribute beside a
  second, real, non-suppressing plugin); and the multi-line
  `importlib.import_module(...)` call, closed by the same
  gather. In every rig `plugnames` is a PACKAGE (`__init__.py`
  empty) and the module's PLUGIN resolves through a chain
  inside the submodule itself (`BASE = "hidewarn"; PLUGIN =
  BASE`), so the fix had to resolve the module-side chain too.
  Post-fix verify: PASS on the FIRST run (no second gap this
  round): all eight rigs caught by the env checker (exit 1,
  naming hidewarn.py); the real state file still PASSes all
  three checkers; the round-59 single-line positional form
  still caught (r61-postfix.log). The postfix also proves the
  faithful directions: a multi-line call with no fromlist is
  an AttributeError at runtime and is not bound, while the same
  call with the plugin name in the package's own `__init__`
  suppresses live and is caught; a comment on the opening line
  and a trailing comment after the closing paren are both
  caught; the round-59 single-line positional form is still
  caught; a non-call multi-line assignment above the plugins
  line does not swallow it; a variable fromlist and a variable
  name stay unresolved (known limits).
- CHECKER FIX: `_conftest_walk`'s assignment branch now
  gathers a dynamic-import call's continuation lines until the
  parens balance — the way the `pytest_plugins` sequence and
  the round-55 parenthesized import do, stripping a comment
  off each line first — but ONLY for a call to a known
  dynamic-import receiver (bare `__import__`, a from-imported
  alias, `builtins.__import__`, bare `import_module`, or
  `importlib.import_module`), so any other multi-line
  assignment is left alone. The gathered call text then rides
  the round-59/60 `__import__` and round-58 `import_module`
  parsing unchanged. A round-61 header paragraph was added to
  the checker's docstring history, in the established style.
- PROBE EXTENDED (cases in check-verify-command-eval.sh, 7
  assertions each — suppression works, defeats -W error,
  no-conftest control shows warnings, control fails under -W
  error, old checker blind, files checker blind, env checker
  catches): the eight multi-line shapes above, plus the
  comment-on-opening-line shape (9 new cases). 147 → 156
  cases, 809 → 872 PASS lines. Full probe: RESULT: PASS,
  exit 0 (872 PASS, 0 FAIL — and the same 872 PASS lines on
  the clean-install copy's probe run inside the sweep, and 872
  PASS lines in this coordinator's own independent re-run).
  Header paragraph added ("Deepened in round 61 (156
  cases)").
- TRIM HUNT FAILED AGAIN (30th round without a funded trim):
  a 5/6-gram repeat scan of SKILL.md found the same result as
  rounds 50–60 — the only phrases repeated more than twice are
  the load-bearing "same cart bug" setup in Worked example 2
  (5–6 occurrences) and the per-eval "passes 6/6" result
  fragments (6x), which are functional evidence inside separate
  eval entries, not compressible redundancy. Compressing either
  would trade readability or evidence for ~100 bytes, far short
  of the ~700 the Step 4 smallest-change fresh eval needs.
  SKILL.md UNCHANGED at 19,872 bytes (headroom 128). The Step 4
  eval stays blocked; no load-bearing prose was cut to chase it.
- EVAL 011 STILL BLOCKED, 56th round: `opencode auth list`
  (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) shows
  0 credentials. No credential was requested, borrowed, or
  invented; no other agent CLI substituted. The sweep's
  eval-011 step passes as blocked, as designed.
- RIVAL MOVEMENT — NONE in the files. All five clones fetched
  live (`git ls-remote`) this session; remote HEADs are exactly
  round 60's recorded values: mattpocock f72828b,
  superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
  janestreet 45a7e47. The local clones were left untouched
  (read-only discipline). OPEN-ISSUE COUNTS were last checked
  live during round 56 with the CORRECT method (`type:issue`
  search totals): mattpocock 209, superpowers 216, anthropics
  476, addyosmani 51, janestreet 2; not re-checked this round —
  the GitHub API core bucket was at 0/60 (unauthenticated) at
  the round-58 check, and with all five HEADs unchanged a count
  move would be issue churn, not a gate move. With all five
  HEADs re-checked unchanged this round, no gate moves.
- /TMP SPACE (round-56 lesson applied): `df /tmp` showed 329M
  free at the close (the stale /tmp/r61 and /tmp/r61-install
  dirs were deleted at the round's end; their scripts and logs
  already live in the goal hidden_files); the sweep ran clean.
  No venv failure this round — the round-61 venv built first
  time.
- VERSION BUMP: README `## Version` 2.57.0 → 2.58.0;
  CHANGELOG gains `## 2.58.0 — 2026-12-06` above 2.57.0.
  Files changed this round, for the parent's GitHub snapshot
  sync: scripts/check-verify-command-env.py,
  scripts/check-verify-command-eval.sh, README.md, CHANGELOG.md,
  gates/scores-round-61.md (new). SKILL.md unchanged. Also
  saved (not for sync — goal bookkeeping):
  ~/workspace/goals/opencode-quality-fix-skill/hidden_files/sweep61.sh
  (re-derived by sed from sweep60.sh), sweep61.log/.out (the
  sweep's evidence), r61-build.sh, r61-verify.sh,
  r61-postfix.sh, r61-build.log, r61-verify.log,
  r61-postfix.log, r61-probe.log, r61-verify-post.log,
  r61-cases.sh, r61-gen-cases.py (the nine new probe cases, as
  spliced, and the generator that wrote them),
  r61-probe-myown.log (this coordinator's independent probe
  re-run: exit 0, 872 PASS lines).

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is still in the skill root. It is the loop's
working benchmark directory (DESIGN + runs + blind + cadence
state); the published repo carries a `benchmark/` folder
instead. It stays where it is — flag it every round, never
move/delete it. (Related staleness: the TOP-LEVEL
`benchmark-exec/REPORT.md` and `benchmark-exec/blind/totals.json`
are run-#1 files. Any round that reads them as current will
repeat run #1's story. Read `runs/run-N/` for the latest run.
Related: run #9 COMPLETED 2026-12-06 ~03:54 Tehran at 26/30,
tied 1st five-way — do not touch `benchmark-exec/` beyond
reading cadence-state.md and the completed run's report; run
#10 falls due after round 61 — it is the watchdog's job.)

## Verification sweep this round (RAN — /tmp/sweep61.sh, log /tmp/sweep61.log + /tmp/sweep61.out, copies in goal hidden_files)

SWEEP RESULT: PASS, 62 PASS steps, 0 FAIL — clean on the
first run. The sweep script was re-derived by sed from the
saved sweep60.sh (sweep60→sweep61, r60-install→r61-install,
Round 60→Round 61). The sweep took ~10 minutes in one
backgrounded exec (run by the first coordinator; the log was
read in full by the resuming coordinator, and the extended
probe inside it was re-run independently — exit 0, 872 PASS
lines). Evals via verify.sh: 001 (5/5), 002 (3/3), 003 (4/4),
005 (6/6), 006 (6/6), 007 (6/6), 009 (6/6), 010 (6/6), 012
(6/6), 013 (6/6), 015 (6/6), 016 (6/6), 017 (6/6), 018 (6/6),
019 (6/6), 020 (6/6), 021 (6/6), 022 (6/6), 023 (6/6), 024
(6/6 + repro 1/1), 025 (6/6), 026 (6/6) — all RESULT: PASS
(exit 0); eval 004 route-test 21/21 PASS; eval 014 via its
checker/probe (check-answer-budget RESULT: PASS); mutation
scripts RESULT: PASS — check-route-mutations,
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
check-snapshot-never-rechecked-eval (11 cases, plus the
negative proof that a rigged probe fails it — with the rigged
substitution verified to have landed — plus the checker's
missing-file and empty-file fails-closed cases),
check-verify-command-eval (156 cases, 872 PASS lines = 870 case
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
copy, eval 026 6/6, the extended probe 156 cases (872 PASS
lines), the files checker and the env checker PASS on the
installed copy (benchmark-exec copied along, as noted in round
6). Eval 011 real-world: BLOCKED (no provider credential — see
above). `__pycache__` created by this round's runs cleaned out
(0 remaining outside benchmark-exec). The system `python3`
still has no pytest (`No module named pytest`, verified in the
sweep log — the sweep's own venvs carry pytest, the system
does not) and `verify.sh` stays on its plain runner (`6
passed, 0 failed`, verified after the sweep in round 60).

SEQUENTIAL-SWEEP NOTE: the whole sweep ran as one sequential
script this round (round-25 lesson — no parallel exec calls).
The probe case counts in the sweep log include the rigged-proof
PASS lines (e.g. the extended probe logs 872 PASS lines = 870
case assertions + the rigged-substitution and rigged-probe
lines). The `FAIL` lines visible in the sweep log are the
mutation scripts' own deliberate fixture failures (a fixture
that must fail proves the checker catches it — e.g.
check-size-mutations' deliberate 20,001-byte SKILL.md) and the
probes' deliberate negative cases — not sweep failures. STEP-COUNT
NOTE: this round's sweep counts 62 steps, the same as rounds
49–60 — the coverage is identical (same evals, probes,
mutations, checkers, plugin test, eval-011 block, and 7
clean-install sub-steps); the extended probe inside it grew
from 147 to 156 cases. The sweep script is saved to the goal
hidden_files as sweep61.sh; round 62 re-derives it by sed.

## Stop-condition verdict: NEW GOAL, NOT YET MEASURED

The benchmark is the target, not the self-scored rubric. Run #9
says ours 26/30, tied 1st five-way (v2.54.0) — down 1 from run
#8's 27/30, tied 1st, on BYTE-IDENTICAL skill text (a
repeatability check, so the swing is sampling noise, not loop
progress), but still 0 points ahead of the lead with the whole
field inside 2 points. The rubric says 1100/1100, +260 over the
best rival — self-scored, not the verdict. This round shipped
the next depth rung into the checker machinery and left SKILL.md
untouched; the binding benchmark constraints for the next rounds
are T06 (ours lost it — the moat is gone for everyone), T02 and
T07 (still unsolved by any skill). The goal (first by a large
margin) is not yet measured as met. The honest range across runs
#2–#9 is 25–28, and runs #7–#9 on identical text measure 26, 27,
26. The loop continues. Round-62 candidate for round 62
(UNVERIFIED — needs a live rig first, do not claim): a
`pytest_plugins` name arriving through a dynamic-import receiver
obtained via `getattr` (`mod = getattr(builtins,
"__import__")("plugnames.sub", fromlist=["PLUGIN"])`) — the
round-61 gather only fires for a KNOWN receiver name, so a
receiver obtained at runtime is never recognised. The other
documented remaining limits are a dynamic import with a
non-literal argument, a variable fromlist, a variable module
name, and an import from a module that resolves nowhere. A
second, benchmark-text candidate for a future round (NOT this
round's checker work): the T06 moat — run #9 shows ours lost
the only-pass position because its answers ask about a
parameter instead of the open decision; the skill text that
produced the run-#8 T06 pass needs its own round with its own
live proof; do not fold it into the checker round.

## Lessons for round 61

- MULTI-LINE DYNAMIC IMPORT (round 61): a `pytest_plugins`
  name arrives through a `__import__` or `import_module` call
  SPANNING MULTIPLE LINES — the call's closing paren sits on a
  later line, so a reader that takes the assignment line only
  never sees the arguments. The fix gathers continuation lines
  until the parens balance, stripping a comment off each line
  first (a `#` on the opening line would otherwise swallow the
  arguments below it when the joined string is comment-stripped),
  but ONLY for a call to a known dynamic-import receiver — any
  other multi-line assignment is left alone, so a non-call
  multi-line assignment above the plugins line cannot swallow
  it. The gathered text rides the round-59/60 `__import__` and
  round-58 `import_module` parsing unchanged, including the
  keyword-name, fromlist and level rules. All faithful
  directions were verified live in the postfix, not just in the
  probe: no fromlist is an AttributeError at runtime and is not
  bound; the top-package branch is real (a PLUGIN in the
  package's own `__init__` suppresses live AND is caught); a
  comment on the opening line and a trailing comment after the
  closing paren are both caught; the round-59 single-line
  positional form is still caught; a variable fromlist and a
  variable name are not guessed.
- INTERRUPTED-ROUND RESUME (round 61, harness): when a round's
  coordinator is cancelled mid-round, the resuming coordinator
  must verify the interrupted attempt's work on disk BEFORE
  completing anything — re-run the key proofs itself (a rig
  live, the fixed checker on the rigs, the extended probe in
  full, the sweep log read end to end, rival HEADs re-fetched,
  the benchmark report re-read from its own files) and record
  what it re-ran versus what it took from the logs. A
  CHANGELOG entry and a passing sweep log are claims, not
  proof. The resume also checks mtimes: six scripts' mtimes
  moved this round with no content change (byte-identical to
  the clean-install copies the sweep tested) — record the move,
  do not explain it away, and do not list those files as
  changed for the sync.
- KEYWORD-NAME DUNDER IMPORT (round 60): a `pytest_plugins`
  name arrives through a `__import__` call whose module name is
  passed BY KEYWORD (`mod = __import__(name="plugnames.sub",
  fromlist=["PLUGIN"])`) — the name sits in a keyword argument,
  not in the first position, so a resolver that matches the
  module name as the first positional argument only collects
  nothing. The fix parses the call's whole argument tail —
  positionals and keywords split on top-level commas — so the
  name may arrive positionally or as the `name=` keyword, in any
  keyword order and beside globals/locals/level. The fromlist
  decides WHAT the call returns: a non-empty literal
  list/tuple/string returns the named module itself; an empty
  literal is falsy and returns the top package; a variable
  fromlist stays unresolved. The level must be the literal 0 —
  a nonzero level is a relative import that fails at runtime in
  a conftest with no parent package. A keyword name followed by
  positionals is a SyntaxError in Python, so there is no
  keyword-name + positional-fromlist shape — only all-keyword
  spellings exist. All faithful directions were verified live
  in the postfix, not just in the probe: no fromlist is an
  AttributeError at runtime and is not bound; the top-package
  branch is real (a PLUGIN in the package's own `__init__`
  suppresses live AND is caught); an empty fromlist behaves
  like no fromlist; a variable name and a variable fromlist are
  not guessed; level=1 fails at runtime and is not bound,
  level=0 still resolves, both as a keyword and as the 5th
  positional argument; a bare string as the 4th positional
  fromlist is still caught. Post-fix verify passed on the FIRST
  run this round — no second gap — unlike round 59, where the
  first post-fix run caught a real second gap.
- DUNDER IMPORT (round 59): a `pytest_plugins` name arrives
  through the `__import__` builtin (`mod =
  __import__("plugnames.sub", fromlist=["PLUGIN"])`) — the name
  is bound by no static import statement and no `importlib`
  call, so a resolver that follows static imports and
  `importlib.import_module` calls only collects nothing. The fix
  follows the call — bare (it is a builtin, so it needs no
  import), through a from-imported alias (`from builtins import
  __import__ as imp`), or through `builtins.__import__` — by
  walking the loaded module's file and registering its
  assignments under the local name, so the one-level dotted walk
  (`mod.PLUGIN`), the chained assignment (`OTHER = mod.PLUGIN`)
  and the mixed sequence ride the round-56 machinery with no
  further change. The fromlist decides WHAT the call returns: a
  non-empty fromlist (keyword, or the 4th positional argument)
  returns the named module itself; no fromlist — or an empty
  one, which is falsy — returns the TOP package, whose
  assignments register instead. The first post-fix run caught a
  real second gap here (an empty fromlist resolved to the
  submodule instead of the top package) — the helper's return
  contract now says: whenever `is_submodule` is false, the
  target IS the top package name. A call with a non-literal
  module name, a variable fromlist, or a module name passed by
  keyword stays unresolved. All four faithful directions were
  verified live in the postfix, not just in the probe: no
  fromlist is an AttributeError at runtime and is not bound;
  the top-package branch is real (a PLUGIN in the package's own
  `__init__` suppresses live AND is caught); an empty fromlist
  behaves like no fromlist; a variable fromlist is not guessed.

- DYNAMIC IMPORT VIA IMPORTLIB (round 58): a `pytest_plugins`
  name arrives through `importlib.import_module("plugnames.sub")`
  — the name is bound by no static import statement at all, so
  a resolver that follows static imports only collects nothing.
  The fix follows the call — through the module name, an alias
  (`import importlib as il`), or a from-imported `import_module`
  — by walking the loaded module's file and registering its
  assignments under the local name, so the one-level dotted walk
  (`mod.PLUGIN`), the chained assignment (`OTHER = mod.PLUGIN`)
  and the mixed sequence ride the round-56 machinery with no
  further change. The binding sets are recorded when the import
  lines are seen, so a dynamic import before its import line
  stays unresolved, the way Python's own execution does. A call
  with a non-literal argument stays unresolved (the checker does
  not guess the module), and a bare `import_module(...)` call
  with no import of it at all is a NameError at runtime — the
  checker must not bind it. Both faithful directions were
  verified live in the postfix, not just in the probe.

- SUBMODULE FROM-IMPORT (round 57): a `pytest_plugins` name
  arrives through `from plugnames import sub` — the name is no
  assignment in the package's `__init__`, so a resolver that
  binds the imported name from the module's own assignments
  binds None and never sees it. The fix falls back to the
  submodule file when the imported name carries no assignment
  in the module — an assignment wins when one exists, the way
  Python's own execution does (the attribute lookup succeeds
  first; only when it fails does the import system load
  `mod.sub` and bind it). The fallback registers the
  submodule's assignments under the local name (or its alias),
  in line order and up to MAX_DEPTH with a visited set. A
  round-57 header paragraph was added to the checker's docstring
  history, in the established style.
- TWO-LEVEL ATTRIBUTES (round 56): a `pytest_plugins` name
  arrives through `plugnames.sub.PLUGIN` after `import
  plugnames.sub` — the name sits two levels down the module
  chain, so a resolver that matches one dotted level never
  sees it. The fix walks the chain with a shared
  `_resolve_dotted` helper (each intermediate segment a nested
  module dict, the last a string value), registers `import a.b`
  nested under its package (the package's own `__init__`
  assigns merge beside the submodule entry, the submodule entry
  winning over a same-named `__init__` assignment), and binds
  `import a.b as c` to the submodule itself. The single-level
  `import X` branch merges instead of replacing, so a package
  dict that already carries a submodule entry survives a later
  plain import. The old CONFTEST_DOTTED regex is removed.
- CHAINED ASSIGNMENT FROM A DOTTED ATTRIBUTE (round 56): the
  chained rig (`OTHER = plugnames.sub.PLUGIN`) failed the
  post-fix check on the first pass because the
  conftest-assignment branch resolved bare names only — an
  assignment's RHS can itself be a dotted attribute, and it
  must resolve through the module chain the way Python's own
  execution does. When a fix lands, re-run the post-fix check
  on ALL rig shapes before claiming — a shape that exposes a
  second gap is fixed in the same round, not waved through.
- /TMP DISK-FULL (round 56, harness): /tmp is a 512M tmpfs
  shared by every round's rigs, venvs and install dirs. The
  first sweep failed its clean-install-probe step only — the
  probe's venv build failed with "No space left on device" at
  99% full (stale round-54/55 install dirs ~140M each plus rig
  dirs). Before sweeping, check `df /tmp` and delete stale
  round dirs (`/tmp/rNN`, `/tmp/rNN-install` for finished
  rounds — their scripts and logs already live in the goal
  hidden_files, and rig files are never reused). A "No space
  left" failure is a full disk, not venv flakiness — do not
  retry the venv build into a full disk. The failed sweep log
  is preserved as sweep56-failed-diskfull.log/.out; the full
  sweep re-runs from the saved script.
- PARENTHESIZED IMPORTS (round 55): a `pytest_plugins` name
  arrives through `from mod import (\n    NAME,\n)` — the name
  sits on a continuation line, so a reader that takes the
  import line only never sees it. The fix lands in
  `_conftest_walk`'s `CONFTEST_FROM_IMPORT` branch: gather
  continuation lines until the parens balance (the same
  gather-until-balanced pattern the `pytest_plugins` sequence
  already uses), stripping a comment off each line first — a
  `#` on the opening line would otherwise swallow the names
  below it when the joined string is comment-stripped. The
  gathered text is stripped of parens once, then split on
  commas, so the one-line parenthesized form and the
  parenthesized alias (`PLUGIN as P`) ride the same path, and
  `from . import (...)` benefits too. An import from a module
  that resolves nowhere stays a known limit — the round-57
  candidate list.
- STAR IMPORTS (round 54): a `pytest_plugins` name arrives
  through `from mod import *` — the module's PUBLIC names bind
  into the conftest: those in `__all__` when the module defines
  one, else every name not starting with an underscore. The
  fix lands in `_conftest_walk` via `star_names` (plus a
  `CONFTEST_ALL` regex for the `__all__` list), in the
  `CONFTEST_FROM_IMPORT` branch — which previously skipped `*`
  outright. A star import from a package resolves through
  `pkg/__init__.py` via the existing `resolve_module_file`.
  The module-side chain (`PLUGIN = BASE` in plugnames) resolves
  through the walk's own chained-assignment handling. A name
  NOT in `__all__` is NOT bound by Python (NameError at
  runtime) and the checker must not resolve it — verified both
  ways on scratch rigs, not probe cases.
- /tmp WIPE (round 54, harness): /tmp is a tmpfs that does
  NOT survive a service restart — a restart mid-round wiped
  /tmp/r51, /tmp/r52, /tmp/r53 and every rig, venv, script and
  log. The round was recoverable only because the rig scripts
  had been saved to the goal hidden_files. From now on, rig
  build/verify/postfix scripts AND their logs live in the goal
  hidden_files as well as /tmp, the same way the sweep script
  already did. If a sweep is killed by a timeout, preserve its
  log as sweepNN-aborted.log/.out in the goal hidden_files and
  re-run the full sweep from the saved script.
- RIG-BUILD ESCAPING (round 53, harness): a build script that
  writes a conftest with literal `\n` sequences instead of
  real newlines produces a SyntaxError and a proving-command
  exit 4 — which looks like a rig failure but is a build
  bug. Rebuild with real newlines before any claim; the
  failed first build's rig is replaced, never claimed from.
- SWEEP RE-DERIVATION (round 61, harness): the sweep script
  re-derives by sed from the goal hidden_files copy
  (sweep60→sweep61, r60-install→r61-install, Round 60→Round
  61) — the script carries no probe case count to update, so
  no count sed is needed. Saved as sweep61.sh in the goal
  hidden_files; round 62 re-derives it the same way. /tmp does
  not survive a service restart: the sweep script lives in the
  goal hidden_files, never only in /tmp.
- SWEEP COLLISION (round 50, harness): two sweep processes
  sharing /tmp/r51-install and /tmp/sweep51.log corrupt each
  other — the second run's `rm -rf` deletes the install dir
  while the first is still inside it, and the log carries a
  second clean-install block after the SWEEP RESULT line. Give
  every sweep run its own log and install directory. If a
  clean-install step fails with "can't open file
  'scripts/...'", check for a parallel sweep before blaming
  the skill. (No collision this round: one coordinator at a
  time — the first was cancelled before the second started,
  and the second ran no sweep of its own, only re-read the
  first's log and re-ran the probe. NOTE: run #9's benchmark
  coordinator completed during round 57 in `benchmark-exec/`
  — it does not share the sweep's /tmp paths.)
- VENV FLAKINESS (round 50, environment): `python3 -m venv`
  can fail once at ensurepip and succeed on retry; `pip
  install pytest` shows proxy retries; a live exec call can
  be killed mid-run with no output. Retry once before treating
  a venv-build or exec failure as a real failure — but first
  check `df /tmp` (round 56: a full disk looks like flakiness).
- PARENT-TIMEOUT SWEEP ABORT (round 53, harness): a parent
  timeout can kill the exec running the sweep mid-step — the
  log ends cleanly after the last completed step with no
  SWEEP RESULT. That is a scheduling failure, not a skill
  failure: the aborted log is preserved (sweep53-aborted.log)
  and the closure re-runs the full sweep from the saved
  script. The long step is the extended probe (156 cases) —
  the sweep takes ~10 minutes end to end; do not shrink the
  sweep to fit a timeout, re-run it whole.
- CONFTEST IMPORTED PLUGIN NAMES (round 53): a
  `pytest_plugins` name resolves from a sibling module the
  conftest imports — `from X import NAME` and `import X`
  lines are followed to the module beside the conftest and
  the name resolves from that module's own assignments, the
  way Python's own execution does, with a seen-set so an
  import cycle terminates. The fix lands in
  `conftest_plugin_names` via `_conftest_walk`. A star import,
  a parenthesized multi-line import, a two-level attribute,
  and an import from a module that resolves nowhere stay
  known limits — the round-54 candidate list (star import,
  parenthesized import and two-level attribute now closed).
- CONFTEST VARIABLE PLUGIN NAMES (round 52): a
  `pytest_plugins` name resolves from the conftest's own simple
  assignments ABOVE that line — the way Python's own execution
  does — including a name assigned from another name and a
  sequence spanning lines. The fix lands in
  `conftest_plugin_names` (walk the file in order, keep the
  `NAME = "literal"` map, resolve each bare element of the
  `pytest_plugins` assignment from it), replacing the round-35
  string-literal regexes, which are removed. A name assigned
  AFTER the `pytest_plugins` line stays unresolved (faithful:
  it would be a NameError at import).
- MIXED-SEQUENCE RIG LESSON (round 52): a mixed
  `pytest_plugins` sequence only hides a plugin when EVERY
  name in it resolves — pytest fails the whole run (exit 4)
  importing a missing name, so `[PLUGIN, "nope"]` hides
  nothing. The genuine mixed shape pairs the bare name with a
  second REAL, non-suppressing plugin. When a candidate's
  first spelling fails live, rebuild it genuinely — do not
  force the failed spelling into the probe.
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
  (209/216/476/51/2, last checked round 56), with the newest
  open issue taken from the issues list filtered to items
  without a `pull_request` key — and with per_page=10, since
  per_page=1 can return a PR and filter to an empty list.
  Always use the search total; never quote the repo field.
- TRIM HUNT, 30TH FAILURE: the only phrase repeated more than
  twice in SKILL.md is the load-bearing "same cart bug" setup
  in Worked example 2, plus the per-eval "passes 6/6" result
  fragments — compressing either would trade readability or
  evidence for ~100 bytes against a ~700-byte need. The hunt
  succeeds only on true redundancy; do not cut load-bearing
  prose to chase the Step 4 eval. It stays blocked.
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
  round. (This round the /tmp/r60 rigs were never opened — the
  round-61 rigs are this round's own, built from scratch by the
  first coordinator. The resuming coordinator re-ran proofs ON
  the round-61 rigs without rebuilding them — that is
  verification of this round's own rigs, not reuse of an
  earlier round's.)
- SWEEP HARNESS LESSONS, all applied this round with a clean
  re-run: check-size.sh reads SKILL.md relative to the
  working directory (run it from the skill root);
  clean-install uses the RENAMED commands (`cp -r opencode-skills
  .opencode/skills/opencode-skills`); eval 011 uses the full
  opencode binary path + grep "0 credentials". The plugin test
  prints `RESULT: PASS` but never prints `4 passed` — grep
  `RESULT: PASS` for it. And /tmp does not survive a service
  restart: the sweep script is saved to the goal hidden_files
  as sweep61.sh — re-derive it by sed for round 62; do not
  assume /tmp persists. NEW: check `df /tmp` before sweeping
  and clean stale round dirs first (round 56).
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
  Run #9 COMPLETED 2026-12-06 ~03:54 Tehran at 26/30, tied 1st
  five-way — do not read its partial files as a result and do
  not touch `benchmark-exec/`. Run #10 falls due after round 61
  — it is the watchdog's job, never the loop's.
- RATE-LIMIT LESSON: check rate_limit FIRST; the core bucket
  was at 0/60 this round (unauthenticated API — the `gh` CLI is
  not logged in, and no login was attempted; no connector
  fallback needed, since all five HEADs were unchanged and a
  count move with an unchanged HEAD is issue churn, not a gate
  move). When it is exhausted, the GitHub connector's
  `issue_read` (Kamal's own authenticated connection) is the
  documented fallback for a direct fetch. Search corroborates
  but is never the direct-fetch standard. (`gh` CLI is not
  logged in on this VM — no login attempted; unauthenticated
  API calls sufficed.)
- BENCHMARK TABLE: the README Benchmark table still cites run
  #5 (28/30, tied 1st). Kamal DECIDED 2026-12-05 20:40 (widget
  tap) to leave the run-#5 claim as-is until the next benchmark
  — do not re-ask, do not update it in a round. (Note: run #9
  now measures 26/30, tied 1st five-way — the decision stands
  until Kamal revisits it.)
- RIVAL-MOVEMENT LESSON, re-confirmed: after 39 rounds of no
  movement, mattpocock moved in round 42. The procedure that
  worked: fetch each clone live, compare remote HEAD to local
  HEAD, read the full diff of any new commit, score the changed
  lines against the rubric gates by content (not by theme
  adjacency), and record the remote HEAD + analysis while
  leaving the local clone untouched at its old HEAD (read-only
  discipline). This round nothing moved in the files, so the
  round-56 scores stand as verified — anthropics' open issue
  COUNT moved in round 56 (475 → 476, newest still #2353): a
  count move with an unchanged newest issue and an unchanged
  HEAD is issue churn (a reopen), not a gate move. (Local clone
  path note: the mattpocock clone lives at
  reverse-engineering/mattpocock/repo/ — the bare
  reverse-engineering/mattpocock/ directory is not itself
  a git repo.)
- `benchmark-exec/` in the skill root — flag every round, never
  move/delete. The published repo carries a `benchmark/` folder
  instead.
- The next blind re-benchmark (run #10) falls due after round
  61 (last benchmarked round 57, run #9 completed). Flag it,
  do not act on it. Never re-benchmark from the loop itself.
- NEVER re-stage Eval 011 (blocked 56 rounds on an OpenCode
  provider credential in the VM). Do not request, borrow, or
  invent a credential; do not substitute another agent CLI.
- NEVER re-audit check-size.sh, check-verify-fails.sh, verify.sh,
  check-frontmatter.py, route-test.py, the plugin test, the
  router commands, or the round-17–60 checker/probe pairs — all
  audited/clean/fixed. The round-40 deepened env checker,
  round-44 deglue hardening, round-45 quoted-source hardening,
  round-46 command-line hardening, round-47 inherited-variable
  hardening, round-48 sourced-file-variable hardening, round-49
  nested-value hardening, round-50 nested-PYTHONPATH hardening,
  round-51 variable-plugin-name hardening, round-52
  conftest-variable-plugin-name hardening, round-53
  conftest-imported-plugin-name hardening, round-54
  conftest-star-import hardening, round-55
  conftest-paren-import hardening, round-56
  conftest-two-level-attribute hardening, round-57
  conftest-from-import-submodule hardening, round-58
  conftest-dynamic-import hardening, round-59
  conftest-dunder-import hardening, round-60
  conftest-keyword-name-dunder-import hardening, and round-61
  conftest-multi-line-dynamic-import hardening are
  negative-proved.
