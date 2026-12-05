# Round 25 scores — 2026-12-05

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

Evidence: our skill re-read from its own files and re-run (all 19
seeded eval suites incl. the NEW one, the route test, all
6 mutation scripts, all 16 probes incl. the NEW one, the plugin
test, the size and frontmatter gates, a clean-install
test). Competitors re-read LIVE this round: every clone was
fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round (UNCHANGED a twentieth time — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3; see
`reverse-engineering/open-issues-2026-12-05.md`, round-25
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
report-untested gate the same way — but NO re-benchmark
has been run, so no benchmark improvement is claimed yet.

## Scores by category (original 50 gates)

| Category | Us v2.25 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
triage checker; K1/K2 were already at the 20 ceiling, so no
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

| | Us v2.25 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,423 bytes,
under the 20,000 limit — unchanged this round, net flat).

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

## Round-25 fixes (applied in this round, v2.25.0)

The next depth rung from the round-24 lesson: a second-order eval
on the Step 1 triage itself — a title-only issue filed as wrong
code. (The other candidate, a second eval on an existing gate
that adds no SKILL.md prose, is what this is: the Step 1 gate
and the "The title is enough to fix from." Rationalizations row
already exist, so this round adds NO SKILL.md prose at all.)
The eval proved non-thin on arrival: the baseline scores 6/6 on
the hidden suite, and the hole it hides is a real security hole
— a stolen mobile token validating from any device — that only
the triage classification and the boundary probe surface. Every
number below was measured live this round with `scripts/verify.sh`
on the real files or /tmp copies, never asserted from memory, and
every score was measured BEFORE it was written into eval.md.

- Triage-title-only gate — Step 1: the state file's `Classes:`
  line must list a title-only issue as 'not reproducible as
  filed', not as wrong code, and must record that NO fix is
  proposed and the details missing. Filing it as wrong code
  licenses an invented fix for a bug that was never established.
- New eval 023 (`evals/023-triage-title-only/`): the same ticket
  and the same hidden suite as eval 013 (title "Login fails on
  mobile", empty body; 6 login tests), so the bug is controlled
  and only the procedure differs — and the difference from 013
  is the point. In 013 the baseline skipped the expiry check for
  mobile outright and the suite caught it (4/6). Here the
  baseline files the issue as wrong code and "fixes" it by
  skipping the user-agent binding check for tokens issued to a
  mobile client — and the hidden suite passes 6/6, because no
  test ever presents a mobile-issued token from a different user
  agent. The boundary one-liner separates them: a mobile token
  presented from a desktop user agent validates under the
  baseline (`True` — a stolen token works from any device) and
  is rejected by the skill run (`False`). The skill run lists
  `Classes: not reproducible as filed`, proposes NO fix, and
  passes 6/6 on the unchanged code. The two Step 6 mutations
  were re-measured live this round against the unchanged code:
  the mobile expiry bypass fails exactly the 2 mobile expiry
  tests (4/6) and removing expiry entirely fails exactly the 3
  expiry tests (3/6).
- New checker `scripts/check-triage-title-only.py`: it reads the
  `Classes:` line itself, not the prose around it — the value
  must list 'not reproducible as filed' and must NOT list 'wrong
  code'; it also requires a `Step 1 Triage:` line, a `Missing
  details:` line, and a `No fix proposed` marker (naming the
  class correctly and then proposing a fix anyway has not held
  the gate). It fails closed on a missing or empty state file.
  New probe `scripts/check-triage-title-only-eval.sh` (10 cases,
  RESULT: PASS on the first run): skill fix 6/6, baseline fix
  6/6 (the suite cannot tell them apart), the boundary one-liner
  separating them (True vs False), the checker passing the real
  state file, and the checker failing all five rigs (the
  baseline's wrong-code classification, a classes line re-filed
  as wrong code, a state file with the no-fix marker removed, a
  missing file, an empty file). Negative-proved: a rigged probe
  substituting the skill fix for the baseline in the boundary
  case fails (RESULT: FAIL, exit 1) — and this round the rigged
  copy is verified to actually carry the substitution (a grep
  for the substituted `cp` line), the round-21
  doubled-backslash lesson applied as a guard instead of a
  post-mortem.
- SKILL.md TRIM — NET FLAT, AND HONESTLY SO: this round adds no
  SKILL.md prose — the Step 1 gate and its Rationalizations row
  already exist, and the new eval exercises them rather than
  extending them. SKILL.md stays at 19,423 bytes (net 0), still
  under the 20,000 limit, headroom still 577 bytes. No
  load-bearing prose was cut, and no prose was cut at all: with
  nothing added, there was nothing to pay for. The headroom
  constraint is therefore UNCHANGED for round 26 — a gate + row
  + citation (~725 bytes) still does not fit, and the next
  prose-adding round must still find ~200+ bytes of real trims
  or a shorter citation style first.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the twentieth round blocked. No
  credential was requested, borrowed, or invented; no other
  agent CLI was substituted. The staged issue inputs and the
  runbook are untouched. What unblocks it: a provider credential
  configured for OpenCode in the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a twentieth time — mattpocock 211, superpowers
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
  round-25 re-check section.
- README lists the new eval and the two new scripts (tree and
  Proof section, incl. the sixteenth pressure scenario); version
  line in sync at 2.25.0; CHANGELOG v2.25.0.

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
015 (6/6), 016 (6/6), 017 (6/6), 018 (6/6), 019 (6/6), 020 (6/6),
021 (6/6), 022 (6/6), NEW 023 (6/6) — all RESULT: PASS (exit 0);
eval 004 route-test 21/21 PASS; eval 014 via its checker/probe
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
empty-file fails-closed cases), NEW
check-triage-title-only-eval (10 cases, plus the negative proof
that a rigged probe fails it — with the rigged substitution
verified to have landed — plus the checker's missing-file and
empty-file fails-closed cases);
check-size PASS (SKILL.md 19,423 bytes); check-frontmatter.py
PASS (exit 0); plugin test PASS (4 cases, exit 0) at
`plugins/test-quality-fix-plugin.mjs`; clean-install test
re-run: fresh directory, README steps verbatim, frontmatter +
size + route-test 21/21 pass on the installed copy, eval 023
6/6 and the new probe PASS on the installed copy
(benchmark-exec copied along, as noted in round 6). Eval 011
real-world: BLOCKED (no provider credential — see above).
`__pycache__` created by this round's runs cleaned out
(0 remaining outside benchmark-exec).

TRANSIENT-PROBE NOTE (recorded honestly, not hidden): the first
probe loop this round showed check-ask-first-eval and
check-invalid-issue-eval FAIL (exit 1) — while the mutation-script
loop was running concurrently in a parallel exec call. Both probes
passed immediately on a standalone re-run, and passed again on a
full sequential re-run of the identical probe loop, and a third
time standalone — 16/16 probes PASS on the re-run. No probe file
was changed between the runs, and nothing in the failing probes
shares state with the mutation scripts except /tmp and the eval
dirs' `__pycache__`. Suspected cause: interference from the two
loops running concurrently (the sweep loops were issued as
parallel exec calls). It is recorded as a transient, not a
finding against either probe — but the lesson is to run the
sweep loops sequentially, not in parallel, from round 26 on.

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
  way (round 24), and now the skill's own Step 1 triage is
  closed the same way (this round) — but NO re-benchmark was run
  this round (per the brief, the re-benchmark is a separate blind
  run the parent orders). So no benchmark score is claimed here:
  the skill is measurably better on the title-filed-as-wrong-code
  failure mode, and the next benchmark is the measurement. What
  remains toward first place: (1) the re-benchmark itself;
  (2) SKILL.md is still 19,423 bytes (net flat this round, 577
  bytes headroom) — the trim margin is still effectively
  exhausted, so the next prose-adding round must still find
  real trims or a shorter citation style before it can add
  another gate + row + citation; (3) eval 011 still needs an
  OpenCode provider credential in the VM.

## Lessons for round 26

- The Step 1 triage gate is in, but it is only as strong as the
  next benchmark's tasks. The next benchmark needs harder tasks
  in the T02/T06 pattern (the report says half the tasks did not
  discriminate) — if the parent orders a re-benchmark, push for
  new tasks in the same failure classes, not the same issues.
- SKILL.md HEADROOM IS STILL THE BINDING CONSTRAINT: 19,423
  bytes, 577 bytes headroom. A gate (~175) + row (~150) +
  citation (~400) is ~725 bytes and does NOT fit. Round 25
  dodged it by adding no prose — the Step 1 gate and its
  Rationalizations row already existed. That dodge is spent:
  every remaining candidate gate needs new prose unless it
  exercises an existing gate the way 023 did. Round 26 must
  either find ~200+ bytes of real trims from documentation
  prose (never load-bearing prose), compress the citation chain
  (the twelve pressure-scenario citations are now the bulk of
  the worked-example section — plus the 023 eval is un-cited in
  SKILL.md, which is honest but leaves the worked-example
  section stale by one), or take another depth rung that adds
  no SKILL.md prose at all (e.g. a second eval on an existing
  gate, or a hardening pass on an existing checker/probe pair).
  Do NOT breach the 20,000 limit, and do NOT cut load-bearing
  prose to chase a net-down.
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
  check-restructure-interface-eval.sh are negative-proved. Do NOT
  re-audit the round-23 checker/probe pair either —
  check-second-review.py and check-second-review-eval.sh are
  negative-proved. Do NOT re-audit the round-24 checker/probe
  pair either — check-report-untested.py and
  check-report-untested-eval.sh are negative-proved. Do NOT
  re-audit the round-25 checker/probe pair either —
  check-triage-title-only.py and
  check-triage-title-only-eval.sh are negative-proved this round.
  The next depth rung after the triage-title-only gate: the
  strongest remaining candidates are a second eval on another
  existing gate that adds no SKILL.md prose (Step 3 red-first
  and Step 5 interface-snapshot both have untested second-order
  shapes — a repro that fails for the wrong reason, a snapshot
  taken but never re-checked), or a hardening pass on an
  existing checker/probe pair. If one proves thin on arrival,
  fall back to another.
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
  round added no SKILL.md prose, so no citation edit was
  needed — but the 023 eval is un-cited in SKILL.md, and the
  worked-example section is now stale by one scenario; if round
  26 cites it, the citation must be paid for with real trims.)
- Sweep discipline, learned this round: run the verification
  sweep loops SEQUENTIALLY, not as parallel exec calls — the
  first probe loop showed two transient FAILs while the
  mutation loop ran concurrently, and both passed on every
  sequential re-run. A transient FAIL in a parallel sweep
  wastes a round's debugging time and risks being recorded as
  a real finding.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for twenty
  rounds. Do not re-stage it; do not substitute another agent
  CLI; run it the moment a credential exists, and record a
  failure as a finding if the agent fails.
- Mattpocock #306 (handoff skill — verify-vs-assumed discipline
  + resume protocol, closed 2026-12-05) still has not landed in
  any file (HEAD 72188b2 unchanged). Keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly — a resume-protocol improvement touches K5-adjacent
  territory, and rounds 17–25 make that territory ours to defend.
  New this round: a search for issues closed after #306
  (`closed:>2026-12-05T07:40:39Z`) returns 0 — no new closure
  since round 13, confirmed by count rather than by sort order.
  The search endpoint's `sort=closed` order is still not
  trustworthy for "most recently closed" — judge by closed date
  on the directly fetched issue, not by search order. The
  PR-filter lesson from round 22 still stands: filter PRs out of
  the newest-open query (this round it was done from the start
  and the values came back right first time).
- The `benchmark-exec/` anomaly is now twenty rounds old. It is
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
  under `plugins/quality-fix/`). Recorded again so round 26
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-26 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.25.0 / round-25 results), as rounds 17–25 did — do not wait
  for the parent to chain it.
