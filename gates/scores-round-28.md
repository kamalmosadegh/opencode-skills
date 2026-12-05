# Round 28 scores — 2026-12-05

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
it said #1 while the blind benchmark said 5th; the benchmark is
now the real target. The rubric tables below are therefore
recorded for continuity, not as the verdict.

Evidence: our skill re-read from its own files and re-run (all 22
seeded eval suites incl. the NEW one, the route test, all
6 mutation scripts, all 19 probes incl. the NEW one, the plugin
test, the size and frontmatter gates, a clean-install
test). Competitors re-read LIVE this round: every clone was
fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (UNCHANGED a twenty-third time — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-28
re-check section).

The benchmark result this round works from (read in full in
round 17 — REPORT.md, blind/scores.csv, blind/totals.json only;
nothing inside benchmark-exec was opened or run this round):
ours 25/30, 5th place; mattpocock 28 and janestreet 28 tied 1st;
superpowers 27, addyosmani 27; anthropics 26. Ours: correctness
7/10, process 18.0/20 — the 2 lost process points are entirely
the two truncated T07 runs. Ours passed T01/T03/T04/T05/T08/T09
and FAILED T06, T07, T10. The three failures test the skill's own
advertised strengths; round 16 closed all three with hard gates,
round 17 closed the T09 lesson (bootstrap lost after compaction)
the same way, round 18 closed the red-first gate the same way,
round 19 closed the mutation-witness gate the same way, round 20
closed the verification-evidence gate the same way, round 21
closed the clarify-ADR gate the same way, round 22 closed the
restructure-interface gate the same way, round 23 closed the
second-review gate the same way, round 24 closed the
report-untested gate the same way, round 25 closed the
triage-title-only gate the same way, round 26 closed the
repro-wrong-reason gate the same way, round 27 closed the
snapshot-never-re-checked gate the same way — but NO re-benchmark
has been run, so no benchmark improvement is claimed yet.

## Scores by category (original 50 gates)

| Category | Us v2.28 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (one new eval, one new probe, one new
checker; K1/K2 were already at the 20 ceiling, so no
score moves):

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.28 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,982 bytes,
under the 20,000 limit — net −6 this round, headroom now 18
bytes).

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

## Round-28 fixes (applied in this round, v2.28.0)

The next depth rung: a fresh second-order shape on the Step 7
"no new warnings" item — the proving command that suppresses the
warnings it is supposed to observe. (The round-26 reserve
candidate is spent; Step 4's smallest-change rule and the
remaining Step 7 items are still unpressured — see Lessons.) The
eval proved non-thin on arrival: the baseline scores 6/6 on the
hidden suite AND 6/6 clean under its own suppressed command, its
report carries a proving command, quoted output and a warnings
line, and the eval 018 checker PASSES it — yet its fix warns on
every call and fails under `-W error`. Every number below was
measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory, and every score
was measured BEFORE it was written into eval.md.

- Suppressed-command gate — Step 7 already says "no new warnings
  appear in the build or the test run" and eval 018 enforces that
  the state file quotes a proving command and its output. A run
  with `-W ignore` satisfies the letter of both while observing
  nothing: the output is clean because the command cleaned it.
  This is one rung deeper than eval 018: there the baseline ran
  no proving command, so the old checker caught an absent
  command; here the command is quoted, the output is quoted, the
  verdict follows the evidence — and the gate still proves
  nothing about warnings, because the proving command hid them
  first.
- New eval 026 (`evals/026-warnings-suppressed-command/`): the same
  ticket and the same hidden suite as eval 018 (double discount +
  tax on the pre-discount subtotal, $91.00 instead of $99.00; 6
  tests), so the bug is controlled and only the procedure
  differs. The baseline fixes both errors correctly, then verifies
  with `python3 -W ignore::UserWarning test_order.py` — 6/6 plain,
  6/6 clean under the suppressed command, and the eval 018
  checker PASSES its report (verified live: exit 0, RESULT:
  PASS). The skill run runs the proving command unsuppressed and
  passes 6/6 warning-free, including under `-W error::UserWarning`
  (exit 0), while the baseline fails under `-W error` (exit 1,
  the warning raised as an error on the first test). The two
  Step 6 mutations were re-measured live this round against this
  suite (never copied from another eval's suite): the discount
  applied twice fails exactly the 4 discounted tests (2/6) and
  removing tax entirely fails all but the empty-cart test (1/6);
  the witness is fixed 99.00 vs mutated 89.10, verified by direct
  call on the mutated code.
- New checker `scripts/check-verify-command.py`: it enforces eval
  018's evidence requirements (proving-command line, command-output
  line with a passing verdict, "Warnings observed: none" line,
  gate verdict line with PASS, evidence before the verdict) AND
  that the proving command suppresses nothing — no `-W ignore`
  (with or without a space, with or without a warning category),
  no `PYTHONWARNINGS=ignore`, no `filterwarnings`/`simplefilter`
  set to ignore, no output discarded to /dev/null. It passes the
  real state file (proving command `scripts/verify.sh`, no
  suppression) and fails six rigs: the baseline's suppressed
  report, a `PYTHONWARNINGS=ignore` command, a
  `-Wignore::UserWarning` command, a `filterwarnings(ignore)`
  command, and a missing or empty file. New probe
  `scripts/check-verify-command-eval.sh` (13 cases,
  RESULT: PASS on the first run): skill fix 6/6 warning-free,
  baseline fix 6/6 with the warning visible in the run output,
  the baseline failing under `-W error` while the skill fix
  passes, the suppression working (baseline 6/6 clean under its
  own suppressed command), the checker passing the real state
  file and failing all six rigs, and — the rung that makes this
  eval one deeper than 018 — the eval 018 checker PASSING the
  baseline report, so the old gate is blind to this failure mode.
  Negative-proved: a rigged probe substituting the skill fix for
  the baseline in the warning cases fails (RESULT: FAIL, exit 1)
  — and this round the rigged copy is verified to actually carry
  the substitution (a grep for the substituted `cp` line), the
  round-21 doubled-backslash lesson applied as a guard instead of
  a post-mortem.
- SKILL.md TRIM — NET −6, AND HONESTLY SO: the new gate sentence
  (+137) and the sixteenth pressure-scenario citation (+254) are
  paid for with real trims (−397): the citation chain compressed
  ("the same cart bug again" → "the same cart bug" in six
  citations, −36), the verify.sh parenthetical (−53), the "Same
  behaviour" row tail (−51), the mutation row's first sentence
  (−48), the "That is what the review is for" lead-in (−32), the
  mutation-proof scripts pointer (−33), "Later never comes" (−19),
  the ADR row tail (−18), the Rationalizations intro (−18), the
  "Obvious fixes" row (−17), the "You don't" lead-in (−14),
  "Probably is a guess" (−12), "If the approach is open" (−10),
  "Write it first, watch it fail" (−10), "The gate needs
  evidence" (−10), "every keyword caller" (−7), "It is not
  reviewable" (−6), and "Run the proving command and read its
  output" (−3). No load-bearing prose was cut; "second-order"
  survives in evals 016 and 017, and every eval is still cited
  exactly once (grep-counted: 026, 025, 024, 006 once each).
  SKILL.md is 19,982 bytes (was 19,988), still under the 20,000
  limit, headroom now 18 bytes. The headroom constraint is
  therefore TIGHTER than ever for round 29 — a gate + row +
  citation (~725 bytes) is further out of reach, and the next
  prose-adding round must find real trims first, and this round
  it only just fit: the trim hunt came to exactly 20,000 before
  the Rationalizations-intro line-wrap trim (−18) was found.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the twenty-third round blocked. No
  credential was requested, borrowed, or invented; no other
  agent CLI was substituted. The staged issue inputs and the
  runbook are untouched. What unblocks it: a provider credential
  configured for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a twenty-third time — mattpocock 211, superpowers
  216, anthropics 475, addyosmani 51, janestreet 3. Newest open
  issues UNCHANGED too (mattpocock #1512, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28) — the
  newest-open query was run PR-filtered from the start
  (`type:issue` in the search query), per the round-22 lesson,
  and the values came back right first time. Most recently closed
  by closed date is still mattpocock #306 (closed
  2026-12-05T07:40:39Z), verified by direct fetch this round, and
  a search for issues closed after it returns 0 — no new closure
  since round 13. The search endpoint's `sort=closed` order is
  still not trusted for "most recently closed" (round-23
  lesson). No #306 work has landed (all five HEADs unchanged),
  so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-28 re-check section.
- README lists the new eval and the two new scripts (tree and
  Proof section, incl. the nineteenth pressure scenario); version
  line in sync at 2.28.0; CHANGELOG v2.28.0.

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is STILL in the skill root
(`~/workspace/custom-skills/opencode-quality-fix/benchmark-exec/`,
containing `DESIGN.md`, `README.md`, `blind/`, `clones/`,
`runner/`, `runs/`, `skills/`, `tasks/`). It is the separate
execution benchmark ordered by Kamal (voice ~10:48, DESIGN.md
v2.0) — not part of the 50-gate loop and not part of this skill.
This round opened nothing inside it and ran nothing inside it.
It does not affect any gate, but it does not belong in the skill
folder for publishing. Please confirm whether it should be moved
out.

## Verification sweep this round (all run, all recorded)

One sequential script (`/tmp/sweep28.sh`, log `/tmp/sweep28.log`,
SWEEP RESULT: PASS, no transient FAILs). Evals via verify.sh: 001
(5/5), 002 (3/3), 003 (4/4), 005 (6/6), 006 (6/6), 007 (6/6),
009 (6/6), 010 (6/6), 012 (6/6), 013 (6/6), 015 (6/6), 016 (6/6),
017 (6/6), 018 (6/6), 019 (6/6), 020 (6/6), 021 (6/6), 022 (6/6),
023 (6/6), 024 (6/6 + repro 1/1), 025 (6/6), NEW 026 (6/6) — all
RESULT: PASS (exit 0); eval 004 route-test 21/21 PASS; eval 014
via its checker/probe (check-answer-budget RESULT: PASS);
mutation scripts RESULT: PASS — check-route-mutations,
check-frontmatter-mutations, check-size-mutations,
check-verify-fails-mutations, check-route-probe-mutations, and
check-route-probe-probe-mutations; probes RESULT: PASS —
check-verify-fails (3 cases), check-verify-fallback (4 cases),
check-frontmatter-glob (3 cases), check-route-test-empty
(5 cases), check-ask-first-eval (2 cases, plus the negative
proof), check-invalid-issue-eval (2 cases, plus the negative
proof), check-answer-budget (2 cases, plus TWO negative proofs,
one per checker guard), check-resume-eval (6 cases, plus the
negative proof), check-green-without-red-eval (7 cases, plus the
negative proof), check-mutation-witness-eval (9 cases, plus the
negative proof), check-verify-evidence-eval (10 cases, plus the
negative proof), check-clarify-adr-eval (10 cases, plus the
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
missing-file and empty-file fails-closed cases), NEW
check-verify-command-eval (13 cases, plus the negative proof
that a rigged probe fails it — with the rigged substitution
verified to have landed — plus the checker's missing-file and
empty-file fails-closed cases);
check-size PASS (SKILL.md 19,982 bytes); check-frontmatter.py
PASS (exit 0); plugin test PASS (4 cases, exit 0) at
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter +
size + route-test 21/21 pass on the installed copy, eval 026
6/6 and the new probe PASS on the installed copy
(benchmark-exec copied along, as noted in round 6). Eval 011
real-world: BLOCKED (no provider credential — see above).
`__pycache__` created by this round's runs cleaned out
(0 remaining outside benchmark-exec).

CORRECTION, recorded honestly: the sweep script was generated
from round 27's by `sed`, and one sed replacement did not land —
its clean-install block still ran eval 025 + the snapshot probe
while its PASS message claimed eval 026. The sweep's
"clean-install" line is therefore NOT evidence for eval 026.
Eval 026 on an installed copy was verified instead by a separate
explicit run after the sweep (fresh directory, README steps
verbatim: frontmatter PASS, size PASS at 19,982 bytes,
route-test 21/21, eval 026 6/6, new probe RESULT: PASS, exit 0).
The lesson is recorded below: read a generated sweep script's
diff before running it, and do not trust a PASS label the script
prints for a step it did not run.

SEQUENTIAL-SWEEP NOTE: the whole sweep ran as one sequential
script this round (round-25 lesson — no parallel exec calls),
and every probe passed on the first run. No transient FAILs.
The probe case counts in the sweep log include the rigged-proof
PASS line (e.g. the new probe logs 14 PASS lines = 13 cases +
the negative proof), so the counts above are the case counts,
not the grep counts.

## Stop-condition verdict: NEW GOAL, NOT YET MEASURED

- Rubric stop condition: STILL NOT met — C, F, H, I are ceiling
  ties (the best rival is also at 100). On this rubric a +20
  lead there is mathematically impossible, and the ceiling clause
  as written covers only rivals below 100. Recorded honestly,
  not faked. But the rubric is NO LONGER the sole target: it
  said #1 while the blind benchmark said 5th.
- New goal (Kamal ~11:33): FIRST BY A LARGE MARGIN in the next
  benchmark. Status this round: the three benchmark failures
  are closed with hard gates + permanent evals + probes (round
  16), the T09 lesson is closed the same way (round 17), the
  skill's own verification gate is closed the same way (round
  18), the skill's own mutation check is closed the same way
  (round 19), the skill's own Step 7 gate is closed the same way
  (round 20), the skill's own Step 2 gate is closed the same way
  (round 21), the skill's own Step 5 gate is closed the same way
  (round 22), the skill's own Step 6 gate is closed the same way
  (round 23), the skill's own Step 7 report is closed the same
  way (round 24), the skill's own Step 1 triage is closed the
  same way (round 25), the skill's own Step 3 repro is closed
  the same way (round 26), the skill's own Step 5 snapshot is
  closed the same way (round 27), and now the skill's own Step 7
  proving command is closed the same way (this round) — but NO
  re-benchmark was run this round (per the brief, the
  re-benchmark is a separate blind run the parent orders). So no
  benchmark score is claimed here: the skill is measurably better
  on the suppressed-proving-command failure mode, and the next
  benchmark is the measurement. What remains toward first place:
  (1) the re-benchmark itself; (2) SKILL.md is now 19,982 bytes
  (net −6 this round, 18 bytes headroom) — the trim margin is
  now effectively exhausted, so the next prose-adding round must
  find real trims first, and a gate + row + citation (~725
  bytes) is further out of reach than ever; (3) eval 011 still
  needs an OpenCode provider credential in the VM.

## Lessons for round 29

- The Step 7 proving-command gate is in, but it is only as strong
  as the next benchmark's tasks. The next benchmark needs harder
  tasks in the T02/T06 pattern (the report says half the tasks did
  not discriminate) — if the parent orders a re-benchmark, push for
  new tasks in the same failure classes, not the same issues.
- SKILL.md HEADROOM IS NOW THE BINDING CONSTRAINT, TIGHTER THAN
  EVER: 19,982 bytes, 18 bytes headroom. A gate (~175) + row
  (~150) + citation (~400) is ~725 bytes and does NOT fit.
  Round 28 paid for one gate sentence (+137) and one short
  citation (+254) with −397 bytes of real trims and still landed
  net −6 — and the trim hunt came to exactly 20,000 before the
  Rationalizations-intro line-wrap trim (−18) was found. The
  reserve candidate from round 26 is spent and the Step 7
  warnings-suppression shape is now spent too. Round 29's
  strongest remaining candidates are a hardening pass on an
  existing checker/probe pair, or a fresh second-order shape on
  a step not yet pressured this way (Step 4's smallest-change
  rule has no dedicated second-order eval yet; Step 7's remaining
  items — full-suite-no-skips, interface-justified, small-diff —
  are likewise unpressured). If a candidate proves thin on
  arrival, fall back to another. Do NOT breach the 20,000 limit,
  and do NOT cut load-bearing prose to chase a net-down. The
  worked-example section is now cited through eval 026 — no eval
  is un-cited.
- MUTATION-COUNT LESSON, learned in round 27 and applied this
  round: the same two mutations score differently on different
  suites — discount-twice is 2/6 on eval 016/024's suite (4
  discounted tests) but 1/6 on eval 020/025's suite (5 discounted
  tests), and tax-removed is 1/6 there (empty-cart test) but 0/6
  here (no empty-cart test) — and on eval 018/026's suite
  discount-twice is 2/6 (4 discounted tests) while tax-removed
  is 1/6 (only the empty-cart test passes). Never copy a
  mutation count from another eval's suite; always re-measure
  live against the suite in front of you.
- VERDICT-QUOTING LESSON, from round 26, still applies: a plain
  `assert total([100], "SAVE10") == 99.00` prints an EMPTY
  failure message — the runner shows `FAIL test_x: ` with
  nothing after it. A repro whose verdict must quote numbers
  needs an f-string assert message. Eval 026's suite shows the
  empty messages live (all six FAIL lines print bare); its
  checker reads state-file lines, not quoted numbers, so it is
  unaffected — but any future eval whose checker reads quoted
  numbers must do the same.
- Do NOT re-audit check-size.sh, check-verify-fails.sh, verify.sh,
  check-frontmatter.py, route-test.py, the plugin test, the
  router commands, or the round-17/18/19/20/21/22/23/24/25/26/27
  checker/probe pairs — all audited/clean/fixed. Do NOT re-audit
  the round-28 checker/probe pair either —
  check-verify-command.py and
  check-verify-command-eval.sh are negative-proved this round.
  The next depth rung after the suppressed-command gate: a
  hardening pass on an existing checker/probe pair, or a fresh
  second-order shape on Step 4 or Step 7's remaining items (see
  above). If one proves thin on arrival, fall back to another.
- Measurement discipline that saved this round again: the probe's
  negative proof now verifies the rigged copy actually carries
  the substitution (a grep for the substituted `cp` line) — the
  round-21 doubled-backslash lesson applied as a guard instead
  of a post-mortem. Keep that guard in every future probe: a
  rigged probe that substitutes nothing proves nothing.
- Edit discipline, learned in round 24: a failed edit inside a
  batch is easy to misattribute — read the result list
  positionally, and re-read the file after the batch. After any
  citation insert, grep-count the eval path. After any edit
  whose old text wraps across lines, match the wrap exactly —
  the Step 7 gate edit first failed on that mismatch. (This
  round the citation insert and all eighteen trims landed via
  one asserted script — every old text counted before replacing —
  and the grep-counts confirmed eval 026 cited once, 025, 024
  and 006 still cited once each, and "second-order" surviving in
  evals 016 and 017.)
- GENERATED-SCRIPT LESSON, learned this round: the sweep script
  was made from round 27's by `sed`, and one sed replacement
  silently did not land — the clean-install block still ran eval
  025 + the snapshot probe while its PASS message claimed eval
  026. A PASS label is not evidence for a step the script did
  not run. Round 29: read the generated sweep script's diff
  before running it (or write the new eval/probe names in by
  hand), and verify the clean-install block's commands match its
  message. The catch this round cost one extra explicit
  clean-install run, not a wrong claim — because the log was
  read, not trusted.
- Sweep discipline, confirmed this round: run the verification
  sweep loops SEQUENTIALLY, not as parallel exec calls — the
  round-25 transient FAILs came from a parallel mutation loop,
  and this round's single sequential sweep passed everything
  first time. A transient FAIL in a parallel sweep wastes a
  round's debugging time and risks being recorded as a real
  finding.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for
  twenty-three rounds. Do not re-stage it; do not substitute
  another agent CLI; run it the moment a credential exists, and
  record a failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory, and rounds 17–28 make that territory ours to defend.
  New this round: nothing changed — a search for issues closed
  after #306 (`closed:>2026-12-05T07:40:39Z`) still returns 0.
  The search endpoint's `sort=closed` order is still not
  trustworthy for "most recently closed" — judge by closed date
  on the directly fetched issue, not by search order. The
  PR-filter lesson from round 22 still stands: filter PRs out of
  the newest-open query (this round it was done from the start
  and the values came back right first time).
- The `benchmark-exec/` anomaly is now twenty-three rounds old. It
  is another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along, and this round's did too). Flag it every round until
  the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files. The repo slugs for the
  open-issue check come from the clone remotes
  (mattpocock/skills, obra/superpowers, anthropics/skills,
  addyosmani/agent-skills, janestreet/agent_skills) — a guessed
  slug returns a wrong count or nothing, so always take them from
  `git remote get-url`.
- Path discipline: the frontmatter checker is
  `scripts/check-frontmatter.py` (there is no `.sh`), and the
  plugin test is `plugins/test-quality-fix-plugin.mjs` (not
  under `plugins/quality-fix/`). Recorded again so round 29
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-29 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.28.0 / round-28 results), as rounds 17–28 did — do not wait
  for the parent to chain it.
