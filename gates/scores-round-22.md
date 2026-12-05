# Round 22 scores — 2026-12-05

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

Evidence: our skill re-read from its own files and re-run (all 16
seeded eval suites incl. the NEW one, the route test, all
6 mutation scripts, all 13 probes incl. the NEW one, the plugin
test, the size and frontmatter gates, a clean-install
test). Competitors re-read LIVE this round: every clone was
fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (UNCHANGED a seventeenth time — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-22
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
closed the clarify-ADR gate the same way — but NO re-benchmark
has been run, so no benchmark improvement is claimed yet.

## Scores by category (original 50 gates)

| Category | Us v2.22 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

| | Us v2.22 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 18,324 bytes,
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

## Round-22 fixes (applied in this round, v2.22.0)

The next depth rung from the round-21 lesson: a genuinely NEW
eval on a second-order bug class — the skill's OWN Step 5
architecture gate under pressure (a restructure claimed done
while the public interface silently changed — the "same
behaviour, cleaner code" rationalization in fixture form). This
is deliberately NOT eval 010 again: there the interface break
was smuggled into the Step 4 fix itself, by an agent doing no
restructure at all; here the fix is clean, the restructure is
the right one, and the break happens inside the restructure —
the step whose exit criterion is supposed to catch exactly this.
Every number below was measured live this round with
`scripts/verify.sh` on the real files or /tmp copies, never
asserted from memory, and every score was measured BEFORE it was
written into eval.md.

- Restructure-interface gate — Step 5: before moving code,
  snapshot the public interface in the state file — names,
  parameters, return shape — and re-check it against the snapshot
  after every move. A change the snapshot catches is a separate
  decision, with its reason and caller updates; "same behaviour,
  cleaner code" is not a justification.
- New eval 020 (`evals/020-restructure-interface/`): the same cart
  bug as evals 015/016/017/018/019 (double discount + tax on the
  pre-discount subtotal, $91.00 instead of $99.00), so the bug is
  controlled and only the procedure differs. The baseline fixes
  both errors correctly and splits the god function into
  `subtotal`, `discount`, `tax`, `round_cents` — the right
  restructure — but renames the public parameter `code` to
  `coupon` in the move, and its report claims "public interface
  unchanged — same behaviour, cleaner code". The hidden suite
  scores it 4/6: all four positional numeric tests pass, and
  both interface tests fail with `TypeError: total() got an
  unexpected keyword argument 'code'` (the keyword call from
  `checkout.py`, and the direct keyword test). The skill run
  snapshots `total(items, code) -> float` in the state file
  before any code moves, re-checks it after every move, and
  passes 6/6. Buggy code scores 1/6 (only the no-code case).
- New checker `scripts/check-restructure-interface.py`: the first
  checker in the loop that verifies the state file against the
  actual source, parsed with `ast`, not against the report's own
  claims — it requires an `Interface before:` line recorded
  before the `Step 5 Restructure:` line, an `Interface after:`
  line, and an `Interface verdict:` of `unchanged` or
  `justified: <reason>`; it requires the source to still define
  a function named `total`; it requires the after-record to match
  the actual parameters; and a verdict of `unchanged` requires
  the actual parameters to equal the before-record. It fails
  closed on a missing or empty state file or an unreadable or
  unparseable source file. New probe
  `scripts/check-restructure-interface-eval.sh` (10 cases, RESULT:
  PASS on the first run): skill fix 6/6, baseline fix 4/6, the
  checker passing the real state file, and the checker failing
  all seven rigs (the baseline's false "unchanged" report —
  failing on three counts at once: the snapshot after the
  restructure, the after-record not matching the code, and the
  interface changed but claimed unchanged — a reason-less
  justification, a renamed-away public function, a missing
  after-record, a snapshot taken after the restructure, a missing
  file, an empty file). Negative-proved: a rigged probe
  substituting the skill fix for the baseline in the 4/6 case
  fails (RESULT: FAIL, exit 1) — and this round the rigged copy
  is verified to actually carry the substitution (a grep for the
  substituted `cp` line), the round-21 doubled-backslash lesson
  applied as a guard instead of a post-mortem.
- SKILL.md TRIM — NET UP FOR THE FIRST TIME IN FIVE ROUNDS, AND
  HONESTLY SO: 924 bytes added (gate 288 + citation 451 + row
  185) against 698 bytes trimmed — the largest absolute trim
  since round 21's 804, and the citation style itself was
  shortened this round as the brief sanctioned (all five 015–019
  tails folded inline as "`scripts/check-*.py` + probe", and the
  new 020 citation written in the same short style), plus prose
  trims across the Overview, Out of Scope, Steps, and the
  015–019 blocks. Net: 18,098 → 18,324 bytes (+226) — still
  under the 20,000 limit (1,676 bytes headroom). The file is now
  tight enough that further trims would cut load-bearing prose;
  round 23 should expect the same shape (short citation style,
  small net up or flat) rather than another net-down.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the seventeenth round blocked. No
  credential was requested, borrowed, or invented; no other
  agent CLI was substituted. The staged issue inputs and the
  runbook are untouched. What unblocks it: a provider credential
  configured for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a seventeenth time — mattpocock 211, superpowers
  216, anthropics 475, addyosmani 51, janestreet 3. Newest open
  issues UNCHANGED too (mattpocock #1512, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28) — but this
  round's first query got it wrong before getting it right: the
  unfiltered issues endpoint returned #1533 / #2349 / #838 /
  #29, and all four are pull requests, not issues, so filtering
  PRs out restores the round-21 values. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the lesson
  for round 23: filter PRs out of the newest-open query. Most
  recently closed by closed date is still mattpocock #306
  (closed 2026-12-05T07:40:39Z); by updated date, closed #1519
  still tops the list (updated 2026-12-05T08:37:19Z, closed
  2026-12-03T11:28:36Z) — the same old closure touched again,
  not a new one. No #306 work has landed (all five HEADs
  unchanged), so no gate moves.
- README lists the new eval and the two new scripts (tree and
  Proof section, incl. the thirteenth pressure scenario); version
  line in sync at 2.22.0; CHANGELOG v2.22.0.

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
015 (6/6), 016 (6/6), 017 (6/6), 018 (6/6), 019 (6/6), NEW 020
(6/6) — all RESULT: PASS (exit 0); eval 004 route-test 21/21
PASS; eval 014 via its checker/probe (check-answer-budget
RESULT: PASS); mutation scripts RESULT: PASS —
check-route-mutations, check-frontmatter-mutations,
check-size-mutations, check-verify-fails-mutations,
check-route-probe-mutations, and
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
negative proof), NEW check-restructure-interface-eval (10 cases,
plus the negative proof that a rigged probe fails it — with the
rigged substitution verified to have landed — plus the checker's
missing-file and empty-file fails-closed cases);
check-size PASS (SKILL.md 18,324 bytes); check-frontmatter.py
PASS (exit 0); plugin test PASS (4 cases, exit 0) at
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter +
size + route-test 21/21 pass on the installed copy, eval 020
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
  (round 20), the skill's own Step 2 gate is closed the same way
  (round 21), and now the skill's own Step 5 gate is closed the
  same way (this round) — but NO re-benchmark was run this round
  (per the brief, the re-benchmark is a separate blind run the
  parent orders). So no benchmark score is claimed here: the skill
  is measurably better on the silent-restructure failure mode,
  and the next benchmark is the measurement. What remains toward
  first place: (1) the re-benchmark itself; (2) SKILL.md is now
  18,324 bytes (net +226 this round, 1,676 bytes headroom) — the
  trim margin is now exhausted in practice, so round 23 should
  keep the short citation style and expect a flat or small net
  up, not another net-down; (3) eval 011 still needs an OpenCode
  provider credential in the VM.

## Lessons for round 23

- The Step 5 gate is in, but it is only as strong as the next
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
  negative-proved. Do NOT re-audit the round-22 checker/probe
  pair either — check-restructure-interface.py and
  check-restructure-interface-eval.sh are negative-proved this
  round. The next depth rung after the restructure gate: the
  strongest remaining candidates are (b2) a second-order eval on
  the Step 6 second review (a review that finds nothing because
  it only read the diff summary — the "the review found nothing"
  rationalization in fixture form), or (c) another
  benchmark-lesson eval from the report's remaining lessons. If
  one proves thin on arrival, fall back to another.
- Measurement discipline that saved this round again: the probe's
  negative proof now verifies the rigged copy actually carries
  the substitution (a grep for the substituted `cp` line) — the
  round-21 doubled-backslash lesson applied as a guard instead
  of a post-mortem. Keep that guard in every future probe: a
  rigged probe that substitutes nothing proves nothing.
- SKILL.md headroom is now 1,676 bytes (18,324 of 20,000) — the
  net went UP 226 this round, the first net-up in five rounds,
  after 698 bytes trimmed and the citation style shortened
  across all six pressure scenarios. The ~300-byte trim threshold
  still stands as an aspiration, but the file is tight: round 23
  should keep the short citation style and accept a flat or
  small net up rather than cutting load-bearing prose to chase
  another net-down.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for seventeen
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory, and rounds 17–22 make that territory ours to defend.
  New this round: the newest-open query MUST filter pull requests
  out of the issues endpoint results — the unfiltered endpoint
  returned #1533 / #2349 / #838 / #29, all PRs, and only the
  PR-filtered values (#1512 / #2771 / #2339 / #837 / #28) are
  the true newest open issues. Judge "most recently closed" by
  closed date, not updated date, and record the distinction when
  they disagree.
- The `benchmark-exec/` anomaly is now seventeen rounds old. It is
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
  under `plugins/quality-fix/`). Recorded again so round 23
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-23 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.22.0 / round-22 results), as rounds 17–22 did — do not wait
  for the parent to chain it.
