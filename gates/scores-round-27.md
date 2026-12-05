# Round 27 scores — 2026-12-05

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

Evidence: our skill re-read from its own files and re-run (all 21
seeded eval suites incl. the NEW one, the route test, all
6 mutation scripts, all 18 probes incl. the NEW one, the plugin
test, the size and frontmatter gates, a clean-install
test). Competitors re-read LIVE this round: every clone was
fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (UNCHANGED a twenty-second time — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-27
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
repro-wrong-reason gate the same way — but NO re-benchmark
has been run, so no benchmark improvement is claimed yet.

## Scores by category (original 50 gates)

| Category | Us v2.27 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

| | Us v2.27 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,988 bytes,
under the 20,000 limit — net +61 this round, headroom now 12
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

## Round-27 fixes (applied in this round, v2.27.0)

The next depth rung from the round-26 lesson: a second-order eval
on the Step 5 snapshot itself — a snapshot taken but never
re-checked. (The reserve candidate is now spent; the next rung
must be a fresh shape or a hardening pass — see Lessons.) The eval
proved non-thin on arrival: the baseline scores 4/6 on the hidden
suite, its after-record matches the code, and the eval 020 checker
PASSES its report — yet its rename ships with no caller updated,
and only the re-check line separates the two procedures. Every
number below was measured live this round with `scripts/verify.sh`
on the real files or /tmp copies, never asserted from memory, and
every score was measured BEFORE it was written into eval.md.

- Snapshot-never-re-checked gate — Step 5 already says "snapshot
  the public interface … and re-check it after every move". A
  restructure that snapshots before the moves, writes down the
  after-state it intends, and then moves the code twice without
  ever re-checking satisfies the snapshot half while the
  interface it ships is unverified — in the same direction as
  eval 020 (a justification that does not describe reality is a
  break) and eval 024 (a present-but-vacuous verdict is void).
  This is one rung deeper than eval 020: there the baseline
  faked the re-check, so the old checker caught a false record;
  here the record is TRUE (after-record `coupon` matches the
  code, verdict "justified: clearer name") and the old checker
  passes it — what is missing is the re-check itself.
- New eval 025 (`evals/025-snapshot-never-rechecked/`): the same
  ticket and the same hidden suite as eval 020 (double discount +
  tax on the pre-discount subtotal, $91.00 instead of $99.00; 6
  tests), so the bug is controlled and only the procedure
  differs. The baseline fixes both errors correctly, splits the
  god function in two moves, and renames `code` to `coupon` in
  move 2 — 4/6, both keyword-caller tests failing with
  `TypeError`. The skill run snapshots before the moves and
  re-checks after EVERY move, with the keyword caller passing
  each time, and passes 6/6. The two Step 6 mutations were
  re-measured live this round against this suite (five discounted
  tests, no empty-cart test, so the counts differ from eval
  024's): the discount applied twice fails exactly the 5
  discounted tests (1/6) and removing tax entirely fails all 6
  tests (0/6); the witness is fixed 99.00 vs mutated 89.10,
  verified by direct call on the mutated code.
- New checker `scripts/check-snapshot-recheck.py`: it requires
  an `Interface before:` line before the first Step 5 move, at
  least one move line, and an `Interface re-check after move N:`
  line after EVERY move quoting parameters that match the actual
  source (parsed with `ast`), plus an `Interface verdict:` after
  the last re-check. It passes the real state file (which also
  carries an `Interface after:` line, so the eval 020 checker
  passes it too) and fails six rigs: the baseline's
  never-re-checked report, a stale re-check after move 1 only,
  a re-check quoting the wrong parameters, a missing verdict, a
  snapshot taken after the restructure, and a missing or empty
  file. New probe
  `scripts/check-snapshot-never-rechecked-eval.sh` (11 cases,
  RESULT: PASS on the first run): skill fix 6/6, baseline fix
  4/6, the checker passing the real state file and failing all
  six rigs, and — the rung that makes this eval one deeper than
  020 — the eval 020 checker PASSING the baseline report, so the
  old gate is blind to this failure mode. Negative-proved: a
  rigged probe substituting the skill fix for the baseline in the
  4/6 case fails (RESULT: FAIL, exit 1) — and this round the
  rigged copy is verified to actually carry the substitution (a
  grep for the substituted `cp` line), the round-21
  doubled-backslash lesson applied as a guard instead of a
  post-mortem.
- SKILL.md TRIM — NET +61, AND HONESTLY SO: the worked-example
  section now cites eval 025 as the fifteenth pressure scenario,
  paid for with real trims (−214 bytes): the citation chain
  compressed ("the same cart bug, second-order again" → "the
  same cart bug again" in six citations, −84; "second-order"
  itself survives in evals 016 and 017), plus wording trims
  (−130), the largest being the warnings-observation line (−20),
  the "Obvious fixes" rationalization row (−18), "The repro is
  the test, and it stays" (−14), "renames the public parameter"
  (−11), and "fixes both errors correctly" in two citations
  (−20). No load-bearing prose was cut. SKILL.md is 19,988 bytes
  (was 19,927), still under the 20,000 limit, headroom now 12
  bytes. The headroom constraint is therefore TIGHTER than ever
  for round 28 — a gate + row + citation (~725 bytes) is further
  out of reach, and the next prose-adding round must find real
  trims first. The citation itself (+275 bytes) is shorter than
  round 26's two citations (+669) and keeps the short citation
  style: eval path, scores, checker + probe.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the twenty-second round blocked. No
  credential was requested, borrowed, or invented; no other
  agent CLI was substituted. The staged issue inputs and the
  runbook are untouched. What unblocks it: a provider credential
  configured for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a twenty-second time — mattpocock 211, superpowers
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
  round-27 re-check section.
- README lists the new eval and the two new scripts (tree and
  Proof section, incl. the eighteenth pressure scenario); version
  line in sync at 2.27.0; CHANGELOG v2.27.0.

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

One sequential script (`/tmp/sweep27.sh`, log `/tmp/sweep27.log`,
SWEEP RESULT: PASS, no transient FAILs). Evals via verify.sh: 001
(5/5), 002 (3/3), 003 (4/4), 005 (6/6), 006 (6/6), 007 (6/6),
009 (6/6), 010 (6/6), 012 (6/6), 013 (6/6), 015 (6/6), 016 (6/6),
017 (6/6), 018 (6/6), 019 (6/6), 020 (6/6), 021 (6/6), 022 (6/6),
023 (6/6), 024 (6/6 + repro 1/1), NEW 025 (6/6) — all RESULT:
PASS (exit 0); eval 004 route-test 21/21 PASS; eval 014 via its
checker/probe (check-answer-budget RESULT: PASS); mutation scripts
RESULT: PASS — check-route-mutations,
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
empty-file fails-closed cases), NEW
check-snapshot-never-rechecked-eval (11 cases, plus the negative
proof that a rigged probe fails it — with the rigged
substitution verified to have landed — plus the checker's
missing-file and empty-file fails-closed cases);
check-size PASS (SKILL.md 19,988 bytes); check-frontmatter.py
PASS (exit 0); plugin test PASS (4 cases, exit 0) at
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter +
size + route-test 21/21 pass on the installed copy, eval 025
6/6 and the new probe PASS on the installed copy
(benchmark-exec copied along, as noted in round 6). Eval 011
real-world: BLOCKED (no provider credential — see above).
`__pycache__` created by this round's runs cleaned out
(0 remaining outside benchmark-exec).

SEQUENTIAL-SWEEP NOTE: the whole sweep ran as one sequential
script this round (round-25 lesson — no parallel exec calls),
and every probe passed on the first run. No transient FAILs.
The probe case counts in the sweep log include the rigged-proof
PASS line (e.g. the new probe logs 12 PASS lines = 11 cases +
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
  the same way (round 26), and now the skill's own Step 5
  snapshot is closed the same way (this round) — but NO
  re-benchmark was run this round (per the brief, the
  re-benchmark is a separate blind run the parent orders). So no
  benchmark score is claimed here: the skill is measurably better
  on the snapshot-never-re-checked failure mode, and the next
  benchmark is the measurement. What remains toward first place:
  (1) the re-benchmark itself; (2) SKILL.md is now 19,988 bytes
  (net +61 this round, 12 bytes headroom) — the trim margin is
  now effectively exhausted, so the next prose-adding round must
  find real trims first, and a gate + row + citation (~725
  bytes) is further out of reach than ever; (3) eval 011 still
  needs an OpenCode provider credential in the VM.

## Lessons for round 28

- The Step 5 snapshot gate is in, but it is only as strong as the
  next benchmark's tasks. The next benchmark needs harder tasks
  in the T02/T06 pattern (the report says half the tasks did not
  discriminate) — if the parent orders a re-benchmark, push for
  new tasks in the same failure classes, not the same issues.
- SKILL.md HEADROOM IS NOW THE BINDING CONSTRAINT, TIGHTER THAN
  EVER: 19,988 bytes, 12 bytes headroom. A gate (~175) + row
  (~150) + citation (~400) is ~725 bytes and does NOT fit.
  Round 27 paid for one short citation (+275) with −214 bytes of
  real trims (the "second-order again" chain compressed in six
  citations, plus wording trims) and still landed net +61. The
  reserve candidate from round 26 is now SPENT — there is no
  held-in-reserve second-order shape left. Round 28's strongest
  remaining candidates are a hardening pass on an existing
  checker/probe pair, or a fresh second-order shape on a step
  not yet pressured this way (Step 4's smallest-change rule and
  Step 7's "no new warnings" item have no dedicated second-order
  eval yet). If a candidate proves thin on arrival, fall back to
  another. Do NOT breach the 20,000 limit, and do NOT cut
  load-bearing prose to chase a net-down. The worked-example
  section is now cited through eval 025 — no eval is un-cited.
- MUTATION-COUNT LESSON, learned this round: the same two
  mutations score differently on different suites — discount-twice
  is 2/6 on eval 016/024's suite (4 discounted tests) but 1/6 on
  eval 020/025's suite (5 discounted tests), and tax-removed is
  1/6 there (empty-cart test) but 0/6 here (no empty-cart test).
  Never copy a mutation count from another eval's suite; always
  re-measure live against the suite in front of you. (This
  round's first draft of the state file carried eval 024's 2/6
  and was corrected before the probe ran.)
- VERDICT-QUOTING LESSON, from round 26, still applies: a plain
  `assert total([100], "SAVE10") == 99.00` prints an EMPTY
  failure message — the runner shows `FAIL test_x: ` with
  nothing after it. A repro whose verdict must quote numbers
  needs an f-string assert message. Eval 025's checker reads
  interface lines, not quoted numbers, so it is unaffected — but
  any future eval whose checker reads quoted numbers must do
  the same.
- Do NOT re-audit check-size.sh, check-verify-fails.sh, verify.sh,
  check-frontmatter.py, route-test.py, the plugin test, the
  router commands, or the round-17/18/19/20/21/22/23/24/25/26
  checker/probe pairs — all audited/clean/fixed. Do NOT re-audit
  the round-27 checker/probe pair either —
  check-snapshot-recheck.py and
  check-snapshot-never-rechecked-eval.sh are negative-proved
  this round. The next depth rung after the snapshot-never-
  re-checked gate: a hardening pass on an existing checker/probe
  pair, or a fresh second-order shape on Step 4 or Step 7 (see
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
  round the citation insert and all twenty trims landed via one
  asserted script — every old text counted before replacing —
  and the grep-counts confirmed eval 025 cited once, 024 and 006
  still cited once each, and "second-order" surviving in evals
  016 and 017.)
- Sweep discipline, confirmed this round: run the verification
  sweep loops SEQUENTIALLY, not as parallel exec calls — the
  round-25 transient FAILs came from a parallel mutation loop,
  and this round's single sequential sweep passed everything
  first time. A transient FAIL in a parallel sweep wastes a
  round's debugging time and risks being recorded as a real
  finding.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for
  twenty-two rounds. Do not re-stage it; do not substitute
  another agent CLI; run it the moment a credential exists, and
  record a failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory, and rounds 17–27 make that territory ours to defend.
  New this round: nothing changed — a search for issues closed
  after #306 (`closed:>2026-12-05T07:40:39Z`) still returns 0.
  The search endpoint's `sort=closed` order is still not
  trustworthy for "most recently closed" — judge by closed date
  on the directly fetched issue, not by search order. The
  PR-filter lesson from round 22 still stands: filter PRs out of
  the newest-open query (this round it was done from the start
  and the values came back right first time).
- The `benchmark-exec/` anomaly is now twenty-two rounds old. It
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
  under `plugins/quality-fix/`). Recorded again so round 28
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-28 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.27.0 / round-27 results), as rounds 17–27 did — do not wait
  for the parent to chain it.
