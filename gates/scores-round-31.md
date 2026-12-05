# Round 31 scores — 2026-12-05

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
seeded eval suites, the route test, all 6 mutation scripts, all 19
probes incl. the EXTENDED one, the NEW companion checker, the
plugin test, the size and frontmatter gates, a clean-install
test). Competitors re-read LIVE this round: every clone was
fetched (`git fetch --depth 1` in
`reverse-engineering/<name>/repo`) and is at exactly the same
HEAD round 2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no
rival file changed since round 2 and every rival gate score below
is the round-2 verified score, re-confirmed against unchanged
files. Open-issue counts were re-checked live from the GitHub API
this round: UNCHANGED — mattpocock 210, superpowers 216,
anthropics 475, addyosmani 51, janestreet 3 (see
`reverse-engineering/open-issues-2026-12-05.md`, round-31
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
snapshot-never-re-checked gate the same way, round 28 closed the
suppressed-proving-command gate the same way, round 29 closed
the hidden-suppression hardening the same way, round 30 closed
the outside-directory suppression hardening the same way — but NO
re-benchmark has been run, so no benchmark improvement is
claimed yet.

## Scores by category (original 50 gates)

| Category | Us v2.31 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
our depth work only deepens (one deepened companion checker, one
extended probe; K1/K2 were already at the 20 ceiling, so no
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

| | Us v2.31 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 19,982 bytes,
unchanged this round, under the 20,000 limit — headroom still 18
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

## Round-31 fixes (applied in this round, v2.31.0)

The next depth rung, as a hardening pass — not a fresh eval.
SKILL.md is at 19,982 bytes with 18 bytes headroom, and a gate +
row + citation (~725 bytes) does not fit without ~700 bytes of
real trims. No fresh trim hunt was run this round: the hardening
adds no SKILL.md prose, so no trims are needed to pay for it,
and round 30's fresh trim hunt already checked the three
shortest sections (Overview 130, Out of Scope 122, Step 4 215 —
467 bytes together, all load-bearing) and failed. So this round
hardens the round-30 checker instead of adding prose: the
round-30 env checker follows the command's references ONE level
only, so suppression one step further out passes all three older
checkers. Every number below was measured live this round with
direct runs on the real files or /tmp rigs, never asserted from
memory, and every score was measured BEFORE it was written down.

- Recursive-reference suppression hardening — three rigs, each
  verified live to pass all three older checkers (exit 0 on
  every rig state file: the round-28 checker, the round-29
  checker, and the round-30 one-level env checker). For the
  one-level env checker the proof is a reconstruction: the file
  has since been rewritten, so its exact round-30 code was
  copied verbatim into `/tmp/old-env-checker-r30.py` from the
  file as read at the start of this round, and run on all three
  rig state files — exit 0 on each. The rigs:
  - CHAINED wrapper: the command names an outer script (`sh
    /tmp/outer/run-tests.sh`) whose body only calls a further
    script (`sh /tmp/inner/inner.sh`), which runs `python3 -W
    ignore test_order.py`. The one-level checker scans the
    outer script, finds no suppression pattern in it, and
    stops. Rig runs 6/6 clean, warning invisible.
  - QUOTED command: `sh -c 'PYTHONPATH=/tmp/sitelib python3
    test_order.py'` — the PYTHONPATH assignment sits inside
    the `-c` string, after the command word, so the
    one-level checker's leading-assignment parse never sees
    it, and the sitecustomize it points at is never scanned.
    Rig runs 6/6 clean, warning invisible, and defeats even
    `-W error` (exit 0, 6/6 under `-W error::UserWarning`).
  - Wrapper SETS the environment: the named script's body
    runs `PYTHONPATH=/tmp/sitelib python3 test_order.py` —
    the assignment is inside the script, not on the command
    line at all, so no command-line parse can see it. Rig
    runs 6/6 clean, warning invisible.
- Deepened companion checker
  `scripts/check-verify-command-env.py`: it now follows
  references RECURSIVELY — every script a named script calls,
  every `-c` string a script runs (parsed as a command of its
  own, so env assignments inside it are followed), and every
  PYTHONPATH directory a script sets itself — up to 5 levels
  deep, with a visited set so a self-referential script
  terminates instead of looping. It also flags a
  `PYTHONWARNINGS=ignore` assignment and a suppression pattern
  inside a `-c` string itself. It passes the real eval 026
  state file — a real scan of the eval's suite, not a trivial
  pass, since it follows `python3 test_order.py` and reads the
  suite — and fails all three rigs, naming `inner.sh` and
  `sitecustomize.py` respectively. It still catches both
  round-30 rigs (outside wrapper, sitecustomize), and fails
  closed on a missing or empty file and on a state file with
  no proving-command line. One real bug found while building
  it: the first recursive version's launcher regex matched the
  `sh` in a `#!/bin/sh` shebang and consumed the real `sh` on
  the next line, so a chained wrapper was never followed —
  fixed by anchoring the pattern to line starts, and the fix
  was verified by the chained-wrapper rig going from PASS to
  FAIL (naming `inner.sh`). The round-28 checker and the
  round-29 checker and probe cases A–Z are untouched, not
  re-audited; the env checker is deepened in place, so the
  round-30 artifacts stay exactly as verified.
- Extended probe `scripts/check-verify-command-eval.sh` (26 →
  30 lettered cases, 54 assertion lines, RESULT: PASS on the
  first run): the four new cases AA–AD prove, per hiding
  place, that the suppression works (6/6 clean, warning
  invisible), that the quoted-command hiding place defeats
  `-W error`, that the round-28 and round-29 checkers are
  blind to each rig (exit 0), and that the recursive env
  checker catches it (exit 1, naming the file) — plus the
  self-referential-wrapper case, which proves the recursive
  follower terminates (exit 0, promptly) instead of looping.
  Negative-proved: a rigged probe substituting the skill fix
  for the baseline fails (RESULT: FAIL, exit 1) — and the
  rigged copy is verified to actually carry the substitution
  (a grep for the substituted `cp` line), the round-21
  doubled-backslash lesson applied as a guard instead of a
  post-mortem. The rigged run was also checked directly this
  round, from `scripts/` (the round-29 lesson — a rigged copy
  run manually from /tmp fails spuriously on paths): it fails
  exactly on the warning cases B and C (baseline fix shows no
  warning; baseline does not fail under `-W error`), while the
  new cases AA–AD pass in the rigged run as designed — they
  test the hiding places, which survive the substitution.
- SKILL.md UNCHANGED — net 0, 19,982 bytes, headroom still 18
  bytes. No gate sentence, row, or citation was added, because
  none was needed: the existing Step 7 sentence — a proving
  command that suppresses warnings proves nothing about
  warnings, run it unsuppressed — already states the rule, and
  the hiding place does not change it. No load-bearing prose was
  cut to chase a net-down. The Step 4 smallest-change fresh
  eval stays the next prose-adding candidate for round 32,
  still blocked on finding ~700 bytes of real trims first.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the twenty-sixth round blocked. No
  credential was requested, borrowed, or invented; no other
  agent CLI was substituted. The staged issue inputs and the
  runbook are untouched. What unblocks it: a provider credential
  configured for OpenCode in the VM where the loop runs.
- Rival movement — NONE this round. All five clones fetched live
  and at exactly the same HEADs as round 2 (mattpocock 72188b2,
  superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
  janestreet 45a7e47), so no rival file changed and no gate
  moves. Open-issue counts UNCHANGED (mattpocock 210,
  superpowers 216, anthropics 475, addyosmani 51, janestreet 3).
  A first pass this round read the repo `open_issues_count`
  field instead (246/389/1603/102/5) — that field counts pull
  requests as well as issues, so it is the wrong number for this
  check; the `type:issue` search is the comparable one and it is
  unchanged. Newest open issues UNCHANGED too (mattpocock #1512,
  superpowers #2771, anthropics #2339, addyosmani #837,
  janestreet #28) — the newest-open query was run PR-filtered
  from the start (`type:issue` in the search query), per the
  round-22 lesson. Most recently closed by closed date is still
  #1475 (2026-12-05T09:45:41Z, verified by direct fetch this
  round), not #306 (closed 2026-12-05T07:40:39Z, verified by
  direct fetch this round) — and a search for issues closed
  after #306 (`closed:>2026-12-05T07:40:39Z`) still returns 1,
  #1475 itself. The search endpoint's `sort=closed` order is
  still not trusted for "most recently closed" (round-23 lesson).
  No #306 work has landed (all five HEADs unchanged), so no gate
  moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-31 re-check section.
- README lists the deepened checker and the extended probe (tree
  and Proof section, incl. the hardened 30-case probe); version
  line in sync at 2.31.0; CHANGELOG v2.31.0; the eval 011 block
  is now "twenty-sixth round".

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

One sequential script (`/tmp/sweep31.sh`, log `/tmp/sweep31.log`,
SWEEP RESULT: PASS, no transient FAILs; the sweep was run twice
this round, both runs SWEEP RESULT: PASS with 60 PASS steps and
no FAIL lines). The sweep script was written BY HAND this round
(round-28 lesson — a sed-generated sweep silently kept the old
eval in its clean-install block while its PASS message claimed
the new one); its clean-install commands were read against its
message before running, and they match: frontmatter + size +
route-test + eval 026 6/6 + the extended verify-command probe
(30 cases) + the files checker + the env checker, all on the
installed copy. Evals via verify.sh: 001 (5/5), 002 (3/3), 003
(4/4), 005 (6/6), 006 (6/6), 007 (6/6), 009 (6/6), 010 (6/6),
012 (6/6), 013 (6/6), 015 (6/6), 016 (6/6), 017 (6/6), 018 (6/6),
019 (6/6), 020 (6/6), 021 (6/6), 022 (6/6), 023 (6/6), 024 (6/6
+ repro 1/1), 025 (6/6), 026 (6/6) — all RESULT: PASS (exit 0);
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
check-verify-command-eval (30 cases, 54 assertion lines, plus
the negative proof that a rigged probe fails it — with the
rigged substitution verified to have landed — plus all three
checkers' missing-file and empty-file fails-closed cases, and
the env checker's no-proving-command fail-closed case);
the NEW env checker standalone on the real state file RESULT:
PASS; the files checker standalone on the real state file
RESULT: PASS; check-size PASS (SKILL.md 19,982 bytes);
check-frontmatter.py PASS (exit 0); plugin test PASS (4 cases,
exit 0) at `plugins/test-quality-fix-plugin.mjs`; clean-install
test re-run: fresh directory, README steps verbatim, frontmatter +
size + route-test 21/21 pass on the installed copy, eval 026
6/6, the extended probe 30 cases, the files checker and the env
checker PASS on the installed copy (benchmark-exec copied along,
as noted in round 6). Eval 011 real-world: BLOCKED (no provider
credential — see above). `__pycache__` created by this round's runs cleaned
out (0 remaining outside benchmark-exec).

SEQUENTIAL-SWEEP NOTE: the whole sweep ran as one sequential
script this round (round-25 lesson — no parallel exec calls),
and every probe passed on the first run. No transient FAILs.
The probe case counts in the sweep log include the rigged-proof
PASS lines (e.g. the extended probe logs 56 PASS lines = 54 case
assertions + the rigged-substitution and rigged-probe lines), so
the counts above are the case counts, not the grep counts. The
`FAIL` lines visible in the sweep log are the mutation scripts'
own deliberate fixture failures (a fixture that must fail is
reported FAIL inside a passing script) — the scripts themselves
all report PASS.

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
  closed the same way (round 27), the skill's own Step 7 proving
  command is closed the same way (round 28), the proving-command
  gate's own hiding places are closed the same way (round 29),
  the proving-command gate's outside-directory hiding places
  are closed the same way (round 30), and now the proving-command
  gate's one-step-further-out hiding places are closed the same
  way (this round) — but NO re-benchmark was run this round (per
  the brief, the re-benchmark is a separate blind run the parent
  orders). So no benchmark score is claimed here: the skill is
  measurably better on the recursive-reference suppression
  failure mode, and the next benchmark is the measurement. What
  remains toward first place: (1) the re-benchmark itself; (2)
  SKILL.md is still 19,982 bytes (net 0 this round, 18 bytes
  headroom) — the trim margin is effectively exhausted, so the
  next prose-adding round (the Step 4 smallest-change fresh eval)
  must find ~700 bytes of real trims first, and a gate + row +
  citation (~725 bytes) is further out of reach than ever; (3)
  eval 011 still needs an OpenCode provider credential in the VM.

## Lessons for round 32

- The proving-command gate is now four layers deep (command line,
  then the files the command runs, then what the command points
  at outside the state file's directory, then what THOSE point at)
  — but the recursive checker follows at most 5 levels, and it
  follows only references it can parse: a launcher word, a `-c`
  string, a PYTHONPATH assignment. A suppression hidden behind a
  reference shape it cannot parse (a `Makefile` target the
  command runs, a `pytest.ini` `addopts` line, an environment
  file the shell sources) still passes it — that is the next
  hardening candidate if the Step 4 eval stays blocked on
  headroom — but it needs a real rig first, not a hypothetical:
  show a suppression the current triple passes, live, before
  hardening against it.
- SKILL.md HEADROOM IS STILL THE BINDING CONSTRAINT: 19,982
  bytes, 18 bytes headroom, net 0 this round. A gate (~175) +
  row (~150) + citation (~400) is ~725 bytes and does NOT fit.
  Round 28 paid for one gate sentence and one short citation
  with −397 bytes of real trims and still landed net −6; round 29
  found nothing safely cuttable, and round 30's fresh trim hunt
  checked the three shortest sections (Overview 130, Out of
  Scope 122, Step 4 215 — 467 bytes together, all load-bearing),
  so the hardening rounds correctly add no prose. Round 32's
  strongest remaining candidate is still the fresh second-order
  shape on Step 4's smallest-change rule (a fix that bundles a
  restructure and still passes 6/6) or Step 7's remaining items
  (full-suite-no-skips, interface-justified, small-diff) — but it
  must be paid for with real trims first, found before any prose
  is added, and if the trim hunt fails, fall back to another
  hardening pass. Do NOT breach the 20,000 limit, and do NOT cut
  load-bearing prose to chase a net-down. The worked-example
  section is cited through eval 026 — no eval is un-cited.
- MUTATION-COUNT LESSON, learned in round 27 and applied in
  rounds 28–31: the same two mutations score differently on
  different suites — discount-twice is 2/6 on eval 016/024's
  suite (4 discounted tests) but 1/6 on eval 020/025's suite (5
  discounted tests), and tax-removed is 1/6 there (empty-cart
  test) but 0/6 here (no empty-cart test) — and on eval 018/026's
  suite discount-twice is 2/6 (4 discounted tests) while
  tax-removed is 1/6 (only the empty-cart test passes). Never
  copy a mutation count from another eval's suite; always
  re-measure live against the suite in front of you.
- VERDICT-QUOTING LESSON, from round 26, still applies: a plain
  `assert total([100], "SAVE10") == 99.00` prints an EMPTY
  failure message — the runner shows `FAIL test_x: ` with
  nothing after it. A repro whose verdict must quote numbers
  needs an f-string assert message. Eval 026's suite shows the
  empty messages live (all six FAIL lines print bare); its
  checkers read state-file lines, not quoted numbers, so they
  are unaffected — but any future eval whose checker reads quoted
  numbers must do the same.
- Do NOT re-audit check-size.sh, check-verify-fails.sh, verify.sh,
  check-frontmatter.py, route-test.py, the plugin test, the
  router commands, or the round-17/18/19/20/21/22/23/24/25/26/27/28/29/30
  checker/probe pairs — all audited/clean/fixed. Do NOT re-audit
  the round-31 deepened env checker / extended probe either —
  check-verify-command-env.py (recursive) and the extended
  check-verify-command-eval.sh (30 cases) are negative-proved
  this round. The next depth rung after the recursive-reference
  hardening: a fresh second-order shape on Step 4 or Step 7's
  remaining items (see above), or a further hardening pass on an
  existing checker/probe pair — but only against a rig that is
  shown to pass the current pair live first. If a candidate
  proves thin on arrival, fall back to another.
- Measurement discipline that saved this round again: the probe's
  negative proof now verifies the rigged copy actually carries
  the substitution (a grep for the substituted `cp` line) — the
  round-21 doubled-backslash lesson applied as a guard instead
  of a post-mortem. Keep that guard in every future probe: a
  rigged probe that substitutes nothing proves nothing. And the
  rigged run was checked directly this round (it fails exactly
  on the warning cases B and C) — a rigged probe that fails for
  the wrong reason proves nothing either.
- Edit discipline, learned in round 24: a failed edit inside a
  batch is easy to misattribute — read the result list
  positionally, and re-read the file after the batch. After any
  citation insert, grep-count the eval path. After any edit
  whose old text wraps across lines, match the wrap exactly —
  the Step 7 gate edit first failed on that mismatch. (This
  round a probe-header edit first failed on a line-wrap
  mismatch — the line wrapped as "# `scripts/check-verify-command-env.py` follows the command's own" — and was fixed by
  grepping the exact wrap from the file.)
- GENERATED-SCRIPT LESSON, learned in round 28 and applied this
  round: the sweep script was written BY HAND, not generated by
  `sed` from round 30's, and its clean-install block's commands
  were read against its PASS message before running — they
  matched (frontmatter + size + route-test + eval 026 6/6 +
  extended probe 30 cases + files checker + env checker), and no
  correction was needed. Keep writing the sweep by hand: a PASS
  label is not evidence for a step the script did not run. (A side
  lesson from round 29: a rigged probe copy run manually from /tmp
  fails spuriously on paths — `HERE=$(dirname "$0")` resolves
  to /tmp — so the probe's own internal rigged run is the
  authority, and any manual re-run must sit in `scripts/`.)
- REGEX LESSON, learned this round: a launcher regex without a
  line anchor matches the `sh` in a `#!/bin/sh` shebang and
  consumes the real `sh` on the next line, so a chained wrapper
  is never followed — the rig went from checker-PASS to
  checker-FAIL (naming `inner.sh`) the moment the pattern was
  anchored to line starts. When a regex scans script bodies,
  anchor it, and verify the fix by watching the rig flip.
- OPEN-ISSUE-COUNT LESSON, learned this round: the repo
  `open_issues_count` field counts pull requests as well as
  issues (this round it read 246/389/1603/102/5 against the
  true 210/216/475/51/3) — the comparable count is the
  `type:issue` search total. Never quote the repo field as the
  open-issue count.
- Sweep discipline, confirmed this round: run the verification
  sweep loops SEQUENTIALLY, not as parallel exec calls — the
  round-25 transient FAILs came from a parallel mutation loop,
  and this round's single sequential sweep passed everything
  first time, twice. A transient FAIL in a parallel sweep wastes a
  round's debugging time and risks being recorded as a real
  finding.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for
  twenty-six rounds. Do not re-stage it; do not substitute
  another agent CLI; run it the moment a credential exists, and
  record a failure as a finding if the agent fails.
- Mattpocock #1475 is still the most recently closed by closed
  date (2026-12-05T09:45:41Z) and #306 is still closed
  (2026-12-05T07:40:39Z); a search for issues closed after #306
  (`closed:>2026-12-05T07:40:39Z`) still returns 1 (#1475
  itself). The search endpoint's `sort=closed` order is still
  not trustworthy for "most recently closed" — judge by closed
  date on the directly fetched issue, not by search order. The
  PR-filter lesson from round 22 still stands: filter PRs out of
  the newest-open query (this round it was done from the start
  and the values came back right first time). No #306 work has
  landed (HEAD 72188b2 unchanged) — keep watching the next
  fetch: if it lands, re-read the changed files and re-score
  honestly.
- The `benchmark-exec/` anomaly is now twenty-six rounds old. It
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
  under `plugins/quality-fix/`). Recorded again so round 32
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-32 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.31.0 / round-31 results), as rounds 17–31 did — do not wait
  for the parent to chain it.
