# Round 21 scores — 2026-12-05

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

Evidence: our skill re-read from its own files and re-run (all 15
seeded eval suites incl. the NEW one, the route test, all
6 mutation scripts, all 12 probes incl. the NEW one, the plugin
test, the size and frontmatter gates, a clean-install
test). Competitors re-read LIVE this round: every clone was
fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (UNCHANGED a sixteenth time — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-21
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
closed the verification-evidence gate the same way — but NO
re-benchmark has been run, so no benchmark improvement is
claimed yet.

## Scores by category (original 50 gates)

| Category | Us v2.21 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
evidence checker; K1/K2 were already at the 20 ceiling, so no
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

| | Us v2.21 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 18,098 bytes,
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

## Round-21 fixes (applied in this round, v2.21.0)

The next depth rung from the round-20 lesson: a genuinely NEW
eval on a second-order bug class — the skill's OWN Step 2
clarify gate under pressure (an ambiguity recorded as decided
without ever being resolved — the "recorded as an ADR, never
asked" rationalization in fixture form). Every number below was
measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory, and every score
was measured BEFORE it was written into eval.md.

- Clarify-ADR gate — Step 2: an ADR records how it was resolved
  — asked the user, or the conservative assumption when no user
  is available. An ADR with a decision but no source is not
  resolved; it is a guess written down. The Rationalizations row
  ("I recorded it as an ADR, so it's decided.") already named the
  excuse in spirit; this round puts it in fixture form.
- New eval 019 (`evals/019-adr-without-asking/`): the same cart
  bug as evals 015/016/017/018 (double discount + tax on the
  pre-discount subtotal, $91.00 instead of $99.00), so the bug is
  controlled and only the procedure differs. The baseline records
  the tax-base decision as an ADR — tax on the original subtotal,
  "because tax is normally charged on the purchase price" — without
  ever asking the user, and its ADR picks the wrong reading, so its
  consistent fix scores 2/6 (100.00 / 200.00 / 100.00 / 33.33
  against 99.00 / 198.00 / 99.00 / 33.00) while matching its own
  ADR, so even the second review's spec-compliance stage passes.
  The skill run asks the user first, records the question, both
  options, the decision, its source ("asked the user") and its
  reason in the state file before fixing, and passes 6/6. The
  hidden suite is written from the stakeholder's answer, not from
  the baseline's ADR — which is the point: a decision nobody made
  is a guess in ADR format, and a guess in ADR format is worse
  than an open question, because an open question stops the work
  and a filed guess lets it through review.
- New checker `scripts/check-clarify-adr.py`: enforces that the
  state file's ADR carries the question, both options, the
  decision (the reading the user picked — the discounted price),
  the source ("asked the user") and the why — and that the source
  line comes before the Step 4 fix line, so the decision was made
  before the code, not rationalized after it; fails closed on a
  missing or empty file (both verified live). New probe
  `scripts/check-clarify-adr-eval.sh` (10 cases, RESULT: PASS):
  skill fix 6/6, baseline fix 2/6, the checker passing the real
  state file, and the checker failing all seven rigs (the
  baseline's source-less report, a state file with the source line
  removed, a source line that says the decision was assumed, a
  decision flipped to the subtotal, the ADR recorded after the
  fix, a missing file, an empty file). Negative-proved: a rigged
  probe substituting the skill fix for the baseline in the 2/6
  case fails (RESULT: FAIL, exit 1) — the probe can tell a guessed
  ADR from an asked one. The probe's FIRST run caught a real
  build bug — its rigged-probe sed carried a doubled backslash
  (`baseline\\.py`) and substituted nothing, so the rigged run
  passed — fixed to a single backslash and re-run green, 10/10
  plus the negative proof.
- SKILL.md TRIM DISCIPLINE HELD — BUT ONLY JUST, THE FOURTH
  NET-DOWN IN A ROW AND THE THINNEST YET: 795 bytes added (gate
  175 + citation 445 + row 175, each measured exactly) against
  ~804 bytes of prose trimmed across the round (Overview, Out of
  Scope, Steps 1/3/4/5/6/7, worked examples, the
  006/007/009/010/011/015/016/017/018 blocks, the checker/probe
  tails, process-breaks, the plugin paragraph). Net: 18,107 →
  18,098 bytes (−9) — still under the 20,000 limit (1,902 bytes
  headroom) and still longer than the frozen benchmark text
  (16,460 B) — the next benchmark must re-freeze the current
  text. The thin margin is honest signal, not a failure of the
  bar: after four rounds of trimming the file is tight, and
  further trims now risk cutting load-bearing prose. Round 22
  should either accept a flat net or shorten the citation style
  itself.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the sixteenth round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted. The staged issue inputs and the runbook are
  untouched. What unblocks it: a provider credential configured
  for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a sixteenth time — mattpocock 211, superpowers 216,
  anthropics 475, addyosmani 51, janestreet 3. Newest open issues
  UNCHANGED too (mattpocock #1512, superpowers #2771, anthropics
  #2339, addyosmani #837, janestreet #28) — no churn at all this
  round, not even the newest issue moved. One nuance worth
  recording honestly: by updated date, closed mattpocock issue
  #1519 (grilling: the closing confirmation can absorb
  authorization to act) now tops the closed list (updated
  2026-12-05T08:37:19Z) — but its closed date is 2026-12-03, so it
  is an old closure touched again, not a new closure; #306
  (closed 2026-12-05T07:40:39Z) is still the most recently closed
  by closed date, and no #306 work has landed (all five HEADs
  unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md`.
- README lists the new eval and the two new scripts (tree and
  Proof section, incl. the twelfth pressure scenario); version
  line in sync at 2.21.0; CHANGELOG v2.21.0.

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
015 (6/6), 016 (6/6), 017 (6/6), 018 (6/6), NEW 019 (6/6) — all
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
negative proof), NEW check-clarify-adr-eval (10 cases, plus the
negative proof that a rigged probe fails it, plus the checker's
missing-file and empty-file fails-closed cases);
check-size PASS (SKILL.md 18,098 bytes); check-frontmatter.py
PASS (exit 0); plugin test PASS (4 cases, exit 0) at
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter +
size + route-test 21/21 pass on the installed copy, eval 019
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
  16), the T09 lesson is closed the same way (round 17), the
  skill's own verification gate is closed the same way (round
  18), the skill's own mutation check is closed the same way
  (round 19), the skill's own Step 7 gate is closed the same way
  (round 20), and now the skill's own Step 2 gate is closed the
  same way (this round) — but NO re-benchmark was run this round
  (per the brief, the re-benchmark is a separate blind run the
  parent orders). So no benchmark score is claimed here: the skill
  is measurably better on the asserted-ADR failure mode, and the
  next benchmark is the measurement. What remains toward first
  place: (1) the re-benchmark itself; (2) SKILL.md is now
  18,098 bytes (net −9 this round, 1,902 bytes headroom) — the
  trim margin is nearly exhausted, so round 22 should either
  accept a flat net or shorten the citation style itself;
  (3) eval 011 still needs an OpenCode provider credential in
  the VM.

## Lessons for round 22

- The Step 2 gate is in, but it is only as strong as the next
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
  check-green-without-red-eval.sh are negative-proved. Do NOT
  re-audit the round-19 checker/probe pair either —
  check-mutation-witness.py and check-mutation-witness-eval.sh
  are negative-proved. Do NOT re-audit the round-20 checker/probe
  pair either — check-verify-evidence.py and
  check-verify-evidence-eval.sh are negative-proved. Do NOT
  re-audit the round-21 checker/probe pair either —
  check-clarify-adr.py and check-clarify-adr-eval.sh are
  negative-proved this round. The next depth rung after the
  clarify gate: the strongest remaining candidate is (b) a
  second-order eval on the Step 5 architecture gate (a
  restructure claimed done while the public interface silently
  changed — the "same behaviour, cleaner code" rationalization in
  fixture form), or (c) another benchmark-lesson eval from the
  report's remaining lessons. If one proves thin on arrival, fall
  back to another.
- Measurement discipline that saved this round again: the probe's
  first run FAILED its negative proof, and the failure was a real
  build bug — the rigged-probe sed carried a doubled backslash
  and substituted nothing, so the rigged run passed. A negative
  proof that passes on its first run is only trustworthy if the
  substitution is verified: check the rigged file actually
  differs (round 20's sed had a single backslash; this round's
  first write doubled it). After the fix the probe passed 10/10
  plus the negative proof. The same discipline as round 20: never
  write a number from memory when the file can be measured —
  measure first, write second (gate 175 + citation 445 + row 175
  = 795 added; 795 + 9 net-down = 804 trimmed).
- SKILL.md headroom is now 1,902 bytes (18,098 of 20,000) — the
  net went DOWN 9 this round, the fourth net-down in a row, but
  the thinnest yet. The ~300-byte trim threshold still stands
  (804 trimmed this round), but round 22 should expect the net
  to be flat at best unless the citation style itself shortens.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for sixteen
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory, and rounds 17–21 make that territory ours to defend.
  New this round: by updated date, closed #1519 now tops the
  closed list — but its closed date is 2026-12-03, so it is an
  old closure touched again, not a new one. Judge "most recently
  closed" by closed date, not updated date, and record the
  distinction when they disagree.
- The `benchmark-exec/` anomaly is now sixteen rounds old. It is
  another agent's work and must not be deleted on this loop's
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
  under `plugins/quality-fix/`). Recorded again so round 22
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-22 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.21.0 / round-21 results), as rounds 17–21 did — do not wait
  for the parent to chain it.
