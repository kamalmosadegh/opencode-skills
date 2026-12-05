# Round 5 scores — 2026-12-05

Rubric: `gates/RUBRIC.md`. Scale: each gate 0/10/20, each category
0–100, total 0–1000. No `?` remains on any competitor.

Evidence: our skill re-read from its own files and re-run (all 9
evals, all scripts, the plugin test, the false-green probe).
Competitors re-read LIVE this round: every clone was fetched
(`git fetch --depth 1`) and is at exactly the same HEAD round 2
verified — mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so no rival file
changed since round 2 and every rival gate score below is the
round-2 verified score, re-confirmed against unchanged files. No
new open-issues check was run this round; the 2026-12-05 file
stands.

## Scores by category

| Category | Us v2.5 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 3 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 16,460 bytes,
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

## Round-5 fixes (applied in this round, v2.5.0)

- OpenCode compacting hook VERIFIED and ADDED (round-4 lesson
  closed): `experimental.session.compacting` is now documented in
  the OFFICIAL OpenCode plugin docs
  (https://opencode.ai/v1/docs/plugins/, page crawled 2026-12-05
  07:06 UTC): it fires before the LLM generates a continuation
  summary, with signature `(input, output)`; `output.context.push(...)`
  injects context into the compaction prompt, and setting
  `output.prompt` replaces the whole prompt. The plugin now pushes
  the resume line into `output.context` while the state file
  exists — so the compacted summary itself carries "read
  quality-fix-state.md first" — and never sets `output.prompt`.
  The plugin test is extended to 4 cases (system transform and
  compacting hook, each with and without the state file):
  RESULT: PASS. Both hook names still start with
  `experimental.`, and that rename risk is still documented in
  the plugin header.
- Eval 009 (requirements pressure scenario, unclear boundary):
  the same bug fixed twice and scored on a hidden 6-test suite.
  Buggy code 3/6. Baseline (no skill) switches the threshold to
  the discounted subtotal but guesses the boundary (>=) instead
  of asking — 5/6, and the one failure is systematic: EVERY
  exactly-$100 order gets free returns it should not. Skill run
  asks both hidden questions (which amount, is exactly $100
  free?), records the ADR, and passes 6/6; `verify.sh` RESULT:
  PASS. Two mutation checks: `>` → `>=` fails exactly the
  exactly-$100 test; threshold base back to pre-discount fails
  exactly the 2 tests guarding that answer. File restored,
  suite green again.
- Frontmatter validator mutation check:
  `scripts/check-frontmatter-mutations.sh` proves the validator
  is sensitive to its own rules. Baseline: a fixture with no
  when-to-use language FAILs, and a fixture with a 1,098-char
  description FAILs. Mutation A (disable the "use when" check)
  lets the first fixture PASS; mutation B (disable the 1,024-char
  limit) lets the second PASS. Restored file is byte-identical,
  fixtures FAIL again, real SKILL.md PASSes. RESULT: PASS.
- SKILL.md cites eval 009 and the validator mutation check
  (16,460 bytes, still under the 20,000 limit); README lists the
  new eval and the new script; CHANGELOG v2.5.0.

Verification sweep this round (all run, all recorded): evals 001
5/5, 002 3/3, 003 4/4, 005 6/6, 006 6/6, 007 6/6, 009 6/6 all PASS
via verify.sh; eval 004 route-test 21/21 PASS; eval 008 mutation
script RESULT: PASS; frontmatter mutation script RESULT: PASS;
check-size PASS; check-frontmatter PASS (SKILL.md, router SKILL.md,
both command files); plugin test PASS (4 cases); false-green
probe PASS. `__pycache__` cleaned out.

## Stop-condition verdict: NOT met

- Met: A (+40), B (+20), D (+50), G (+30); E and J by the ceiling
  clause (we are at 100, best rival below 100: E 90, J 70).
- NOT met: C, F, H, I are ceiling TIES — the best rival is also at
  100 (C: addyosmani; F: superpowers; H: addyosmani; I: addyosmani,
  superpowers, mattpocock). On this 50-gate rubric a +20 lead there
  is mathematically impossible, and the ceiling clause as written
  covers only rivals below 100. Recorded honestly, not faked. The
  loop continues.

## The rubric question (for the main agent)

Round 5 ends in the same ties as rounds 2, 3 and 4, exactly as
predicted: the rubric cannot distinguish two skills both at 100.
The honest options are: (a) keep deepening effectiveness and
record ties (this round did that — eval 009, the verified
compacting hook, the validator mutation check — and the ties did
not move, because they cannot move on this rubric); or (b) extend
the rubric with tie-breaker gates that measure depth (pressure
scenarios, mutation checks, routing self-tests, skill-size
enforcement, session-start equivalents). Option (b) needs the main
agent's decision — it changes the measuring instrument, so a
coordinator must not do it alone. No rival was re-scored down
without file evidence, and no gate was weakened.

## Lessons for round 6

- All three round-4 lessons are now closed: the compacting hook
  is verified from the official docs and added; the third pressure
  eval (unclear requirement, not wrong code) exists as eval 009;
  the frontmatter validator has its own mutation check. Round 6
  needs fresh depth candidates, not repeats of these three — see
  below.
- The verification sweep earns its keep again: it caught nothing
  this round, which is itself the signal — the sweep is now a
  regression net over 9 evals, 3 mutation scripts, the plugin
  test and the false-green probe, and it ran fully green. Keep
  running it with the exact commands every round.
- Eval 009's lesson worth keeping, alongside eval 007's: a
  near-passing baseline score (5/6) can hide systematic damage —
  one boundary failure means EVERY exactly-$100 order is wrong.
  Scoreboards should name the blast radius, not just the count.
- Depth candidates for round 6 (all honest depth, none moves a
  rubric gate): a fourth pressure eval on a new bug class (e.g.
  a concurrency/ordering bug, or a wrong-code bug where the
  baseline fix passes the suite but changes a public interface);
  a mutation check for `check-size.sh` (does the size gate
  actually fail a file over 20,000 bytes?); a mutation check for
  `check-verify-fails.sh` itself; a live re-check of the five
  competitors' open-issue counts (last checked 2026-12-05) to
  keep the reverse-engineering file current.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
- addyosmani caveats to keep watching: its OpenCode doc prints a
  copy command for `.opencode/commands/*.md` files that do not
  exist (minor, admitted in the doc); its meta-skill
  (using-agent-skills) has no Rationalizations, Red Flags, or
  Verification section although the README promises them for every
  skill; its behavioral evals never run in CI and no results are
  checked in; Tier 3 evals load the contributor's own config
  (#837).

## Correction (2026-12-05) — anthropics total 120 → 110

The category table above said anthropics I = 30, total 120, but the
per-gate detail in this same file adds to I = 20 (10,10,0,0,0),
total 110. Re-verified from the files: the detail is right, the
table was wrong (`template/SKILL.md` frontmatter says
`name: template-skill` in directory `template/`; the claude-api
description is 1,068 chars with no "use when" language). Corrected
in this file and in rounds 2–4 and the extended re-score:
anthropics A–J total 110, extended total 130. Best rival
unaffected (addyosmani 790/840).
