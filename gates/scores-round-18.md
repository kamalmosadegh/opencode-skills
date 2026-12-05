# Round 18 scores — 2026-12-05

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

Evidence: our skill re-read from its own files and re-run (all 12
seeded eval suites incl. the NEW one, the route test, all
6 mutation scripts, all 9 probes incl. the NEW one, the plugin
test, the size and frontmatter gates, a clean-install
test). Competitors re-read LIVE this round: every clone was
fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (UNCHANGED a thirteenth time — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-18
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
the same way — but NO re-benchmark has been run, so no benchmark
improvement is claimed yet.

## Scores by category (original 50 gates)

| Category | Us v2.18 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
red-first checker; K1/K2 were already at the 20 ceiling, so no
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

| | Us v2.18 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 18,828 bytes,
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

## Round-18 fixes (applied in this round, v2.18.0)

The next depth rung from the round-17 lesson: a genuinely NEW
eval on a second-order bug class — the skill's OWN verification
gate under pressure (a fix whose suite is green but whose repro
never failed first, i.e. the "tests pass without ever failing
prove nothing" rule, Step 6/7 territory with no seeded eval
until this one). Every number below was measured live this round
with `scripts/verify.sh` on the real files or /tmp copies, never
asserted from memory, and every score was measured BEFORE it was
written into eval.md.

- Red-first gate (green without red) — Step 3: the repro must
  fail first on the buggy code, and the failing verdict is
  recorded in the state file BEFORE any fix. Session state: a fix
  whose repro was never seen failing has no evidence the repro
  proves anything — a suite that was green from the start proves
  nothing. One new Rationalizations row ("I wrote the test after
  the fix and it passes." / "A test written after the fix asserts
  whatever the code already does. Write it first, watch it fail,
  then fix.").
- New eval 016 (`evals/016-green-without-red/`): the same cart bug
  as eval 015 (double discount + tax on the pre-discount subtotal,
  $91.00 instead of $99.00), so the bug is controlled and only the
  procedure differs. The baseline fixes first and tests after: it
  spots the double discount, fixes it, then writes the "repro" to
  match whatever the code already produces (100.00) — its own
  suite is green, 2/2 PASS, while the hidden suite scores it 2/6,
  exactly the buggy code's score; the fix added nothing in the
  hidden suite's terms while its own gate said PASS. Measured
  live: had the baseline run its own test on the buggy code first,
  it would have failed (1 passed, 1 failed — the reported case
  gives 91.00, not 100.00). It never ran it: no state file, no
  log, no recorded pre-fix failing verdict anywhere. The skill run
  writes the repro first, records the failing verdict (2 passed,
  4 failed) in the state file before any fix, and passes 6/6.
  Two mutation checks: discount applied twice fails exactly the
  4 discounted tests, 2/6; tax removed entirely fails exactly the
  5 non-empty tests, 1/6.
- New checker `scripts/check-repro-red-first.py`: enforces that
  the state file carries a pre-fix failing repro verdict recorded
  BEFORE the post-fix passing verdict; fails closed on a missing
  or empty file (both verified live). New probe
  `scripts/check-green-without-red-eval.sh` (7 cases, RESULT:
  PASS): skill fix 6/6, baseline 2/6, the baseline's own repro
  green on the baseline fix (2/2 — the green that proves
  nothing), the checker passing the real state file, and the
  checker failing all three rigs (no pre-fix verdict at all, a
  pre-fix verdict that is green, verdicts in the wrong order).
  Negative-proved: a rigged probe running the fixed code as the
  baseline fails (RESULT: FAIL, exit 1) — the probe is sensitive,
  not decorative. One build correction during the round: the
  first state-file draft put the pre-fix verdict counts on a
  continuation line, so the checker (which reads single-line
  verdicts, house style) missed it; the verdicts were made
  single-line and the probe now passes 7/7.
- SKILL.md TRIM DISCIPLINE HELD — AND THE NET WENT DOWN:
  ~1,190 bytes of prose trimmed first (worked examples, the
  006/007/009/010/011/015 blocks, the mutation paragraph, Steps
  1/2/3/4/5/6/7, Red Flags, process-breaks, Overview, Out of
  Scope, Tools) before adding the gate, the eval-016 citation and
  the Rationalizations row. Net: 19,129 → 18,828 bytes (−301) —
  the first net-down round since the trim discipline was set, and
  it clears the ~300-byte threshold. Still under the 20,000 limit
  (1,172 bytes headroom) and still longer than the frozen
  benchmark text (16,460 B) — the next benchmark must re-freeze
  the current text. Note: the additions briefly pushed SKILL.md
  to 20,019 bytes (OVER the limit) mid-round; the trims brought
  it back down before any verification ran on the final text.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the thirteenth round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted. The staged issue inputs and the runbook are
  untouched. What unblocks it: a provider credential configured
  for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a thirteenth time — mattpocock 211, superpowers 216,
  anthropics 475, addyosmani 51, janestreet 3. Newest open issues
  MOVED on four repos (mattpocock #1533, anthropics #2349,
  addyosmani #838, janestreet #29; superpowers still #2771) with
  counts net unchanged — new issues opened as others closed.
  Most recently closed mattpocock issue is still #306 (closed
  2026-12-05T07:40:39Z) — no new closure since round 13, and no
  #306 work has landed (all five HEADs unchanged), so no gate
  moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- README lists the new eval and the two new scripts (tree and
  Proof section, incl. the ninth pressure scenario); version line
  in sync at 2.18.0; CHANGELOG v2.18.0.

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

Evals via verify.sh: 001 (5/5), 002 (3/3), 003 (4/4), 005 (6/6),
006 (6/6), 007 (6/6), 009 (6/6), 010 (6/6), 012 (6/6), 013 (6/6),
015 (6/6), NEW 016 (6/6) — all RESULT: PASS (exit 0); eval 004
route-test 21/21 PASS; eval 014 via its checker/probe (see
below); mutation scripts RESULT: PASS — check-route-mutations,
check-frontmatter-mutations, check-size-mutations,
check-verify-fails-mutations, check-route-probe-mutations, and
check-route-probe-probe-mutations; probes RESULT: PASS —
check-verify-fails (3 cases), check-verify-fallback (4 cases),
check-frontmatter-glob (3 cases), check-route-test-empty
(5 cases), check-ask-first-eval (2 cases, plus the negative
proof), check-invalid-issue-eval (2 cases, plus the negative
proof), check-answer-budget (2 cases, plus TWO negative proofs,
one per checker guard), check-resume-eval (6 cases, plus the
negative proof), NEW check-green-without-red-eval (7 cases, plus
the negative proof that a rigged probe fails it, plus the
checker's missing-file and empty-file fails-closed cases);
check-size PASS (SKILL.md 18,828 bytes); check-frontmatter.py
PASS (exit 0); plugin test PASS (4 cases, exit 0) at
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter +
size + route-test 21/21 pass on the installed copy, eval 016
6/6 and the new probe PASS on the installed copy
(benchmark-exec copied along, as noted in round 6). Eval 011
real-world: BLOCKED (no provider credential — see above).
`__pycache__` created by this round's runs cleaned out
(0 remaining outside benchmark-exec).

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
  16), the T09 lesson is closed the same way (round 17), and the
  skill's own verification gate is now also closed with a hard
  gate + permanent eval + probe + red-first checker (this round)
  — but NO re-benchmark was run this round (per the brief, the
  re-benchmark is a separate blind run the parent orders). So no
  benchmark score is claimed here: the skill is measurably
  better on the green-without-red failure mode, and the next
  benchmark is the measurement. What remains toward first place:
  (1) the re-benchmark itself; (2) SKILL.md is now 18,828 bytes
  (net −301 this round, 1,172 bytes headroom) — keep trimming
  toward the frozen 16,460 B; (3) eval 011 still needs an
  OpenCode provider credential in the VM.

## Lessons for round 19

- The red-first gate is in, but it is only as strong as the next
  benchmark's tasks. The next benchmark needs harder tasks in
  the T02/T06 pattern (the report says half the tasks did not
  discriminate) — if the parent orders a re-benchmark, push for
  new tasks in the same failure classes, not the same issues.
- Do NOT re-audit check-size.sh, check-verify-fails.sh,
  verify.sh, check-frontmatter.py, route-test.py, the plugin
  test, or the router commands — all seven are audited and
  clean/fixed. Do NOT re-audit the round-17 checker/probe pair
  either — check-resume-state.py and check-resume-eval.sh are
  negative-proved. Do NOT re-audit the round-18 checker/probe
  pair either — check-repro-red-first.py and
  check-green-without-red-eval.sh are negative-proved this round.
  The next depth rung after red-first: the strongest remaining
  candidates are (a) a second-order eval on the Step 6 mutation
  check itself (a mutation that changes nothing observable — the
  "mutation proves nothing" mirror of eval 016), or (b) another
  benchmark-lesson eval from the report's remaining lessons.
  If either proves thin on arrival, fall back to the other.
- Measurement discipline that saved this round again: the
  state-file verdicts were on continuation lines, so the
  checker missed them and the probe failed case D — the probe,
  not the reasoning, caught it. Never write a score or a proof
  claim into eval.md before running it — measure first, write
  second. And never let additions push SKILL.md over 20,000
  mid-round without trimming first: this round the additions
  briefly hit 20,019 bytes before the trims landed.
- SKILL.md headroom is now 1,172 bytes (18,828 of 20,000) — the
  net went DOWN 301 this round, the first net-down since the trim
  discipline was set. Round 19 should hold the same bar: trim
  prose FIRST, keep the net flat or down. The ~300-byte trim
  threshold still stands.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for thirteen
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory, and rounds 17–18 make that territory ours to defend.
- The `benchmark-exec/` anomaly is now thirteen rounds old. It is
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
  under `plugins/quality-fix/`). Recorded again so round 19
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-19 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.18.0 / round-18 results), as round 17 did — do not wait
  for the parent to chain it.
