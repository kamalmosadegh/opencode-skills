# Round 2 scores — 2026-12-05

Rubric: `gates/RUBRIC.md`. Scale: each gate 0/10/20, each category
0–100, total 0–1000. No `?` remains: every gate was scored from an
actual file read live this round, or from a script run live this
round. Where a rival's script could not be run here, the gate is 10
and the reason is stated.

Evidence: our skill re-read from its own files and re-run (all 5
evals, all scripts). Competitors re-read from their actual SKILL.md
files fetched live (not READMEs), plus the five reverse-engineering
reports in `reverse-engineering/` (read as text; no competitor code
was executed from those clones). addyosmani's `validate-skills.js`
and `run-evals.js` were run live from a shallow clone during this
round and both passed (see E5/H5).

## Scores by category

| Category | Us v2.2 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

## Resolved `?` gates (round 1 left these unverified)

- addyosmani C5 = 20: `interview-me.md:140` — "if you've gone
  several rounds and still can't predict... Stop and tell the user."
  Plus spec-driven-development:82, "Don't silently fill in ambiguous
  requirements."
- addyosmani E5 = 20: `node scripts/validate-skills.js` ran live —
  "26 skills and 5 personas checked — 0 error(s), 0 warning(s) —
  PASSED", exit 0.
- addyosmani F5 = 10: repro fallback exists (non-reproducible decision
  tree) and requirement fallback exists (interview-me stop rule), but
  no stated fallback for "tests cannot run" was found in any skill.
- addyosmani H3 = 20: `scripts/` holds runnable scripts; the
  validate-skills.js run above proves it. `run-evals.js` also ran
  live — "170 checks passed — 0 error(s), 0 warning(s). trigger
  rank-1 rate: 100% (112/112 positive prompts rank their skill
  first). PASSED", exit 0. That run also settles H5 = 20.

## Superpowers corrections (from reverse-engineering/superpowers.md)

Adopted as instructed: F1 0→20 (Rationalizations tables in 5 skills,
TDD has 11 rows), F4 0→20 ("Red Flags - STOP" sections), B3 0→20
(simplest possible reproduction required before fixing), I1 10→20
(all 15 frontmatter valid), I2 10→20 (all carry Use-when triggers),
G2 10→0 (no "## Examples" in any SKILL.md), C4 10→0 (zero "ADR"
matches anywhere). Corrected total 610, not 530. Categories now:
A 50, B 80, C 40, D 30, E 60, F 100, G 50, H 30, I 100, J 70.
F and I are ceiling ties against us. Real bugs found there and kept
on file: `npm test` is broken (no `"scripts"` field in package.json);
README points at a missing `evals/README.md`; no CI.

## Round-1 totals corrected

Round 1 scored from READMEs only and was generous to the rivals:
mattpocock 600→460 (no evals, no verification gate, no
anti-rationalization, no confidence target — verified by grep),
anthropics 150→120 (template violates its own spec; zero coverage
of our three disciplines; zero shipped eval records),
addyosmani 870→790 (no unified triage, no measurable architecture
criteria, behavioral evals never run in CI and no results checked
in), janestreet 140→120 (one 102-line skill, zero proof of any
kind), superpowers 530→610 (corrected upward, see above).

## Stop-condition verdict: NOT met

- Met: A (+40), B (+20), D (+50), G (+30); E and J by the ceiling
  clause (we are at 100, best rival below 100: E 90, J 70).
- NOT met: C, F, H, I are ceiling TIES — the best rival is also at
  100 (C: addyosmani; F: superpowers; H: addyosmani; I: addyosmani,
  superpowers, mattpocock). On this 50-gate rubric a +20 lead there
  is mathematically impossible, and the ceiling clause as written
  covers only rivals below 100. Recorded honestly, not faked. The
  loop continues.

## Round-2 fixes (applied in this round, v2.2.0)

- Eval 005 (cross-module tax): first eval on larger, messier code —
  three modules, tax computed on the wrong base, a duplicated
  discount, an ambiguous requirement. Before: 3 passed, 3 failed.
  After: 6 passed, 0 failed. `scripts/verify.sh` RESULT: PASS.
  Mutation check: inverting the tax base back to pre-discount makes
  exactly the same 3 tests fail, then the file was restored and the
  suite went green again.
- Eval 004 (routing self-test): `scripts/route-test.py` over 8
  positive + 8 negative prompts — 16/16 classified correctly,
  RESULT: PASS, exit 0. Honest label: a lexical approximation, in
  the style of addyosmani Tier 2.
- Two-stage second review (Step 6): Stage 1 spec compliance, then
  Stage 2 five-axis code quality; plus a mutation check in Step 6
  and `references/review-checklist.md`.
- Gate Function phrasing in the verification gate: identify the
  proving command, run it, read the output, verify, only then claim.
- Bounded debugging loop: after 3 failed fix attempts, stop,
  re-triage, escalate (`references/debugging-checklist.md`).
- Skill-size limit (20,000 bytes) enforced by
  `scripts/check-size.sh` — SKILL.md is 13,677 bytes after this
  round's edits, all files PASS.
- Frontmatter validator `scripts/check-frontmatter.py` — PASS on
  this skill and on the router skill.
- Intent-confirmation guard at triage, fixed report format, session
  state file (`quality-fix-state.md`), three new rationalization
  rows, eval 005 cited in the worked example.
- README updated (new evals/scripts, proof section); CHANGELOG
  2.2.0 entry added.

Verification sweep this round (all run, all recorded): evals 001
5/5, 002 3/3, 003 4/4, 005 6/6 all PASS via verify.sh; eval 004 has
no test files so verify.sh correctly reports NO TEST RUNNER FOUND
there — its verdict comes from route-test.py (PASS). check-size and
check-frontmatter both PASS. `__pycache__` cleaned out.

## Lessons for round 3

- The remaining blockers are all ceiling ties on the rubric, not
  skill gaps. Round 3's work is depth, not points: pressure-scenario
  evals (superpowers writing-skills style: baseline without the
  skill vs with it); a SessionStart hook equivalent for OpenCode —
  verify OpenCode hook support first, do not document what you
  cannot verify; session-persistence commands for the router
  (janestreet save/resume); a second worked example in the skill
  body from eval 005.
- The rubric cannot distinguish two skills both at 100. If round 3
  also ends in ties, the honest options are: keep deepening
  effectiveness and record ties, or ask the main agent whether to
  extend the rubric with tie-breaker gates that measure depth
  (pressure scenarios, mutation checks, routing self-tests,
  skill-size enforcement). Do NOT invent a lead by re-scoring a
  rival down without file evidence, and do NOT weaken any gate.
- Scoring discipline that worked: run the rival's scripts live
  where possible (addyosmani's validators both PASSED here); where
  running is blocked, score the gate 10 and say so.
- addyosmani caveats to keep watching: its OpenCode doc prints a
  copy command for `.opencode/commands/*.md` files that do not
  exist (minor, admitted in the doc); its meta-skill
  (using-agent-skills) has no Rationalizations, Red Flags, or
  Verification section although the README promises them for every
  skill; its behavioral evals never run in CI and no results are
  checked in.

## Correction (2026-12-05) — anthropics total 120 → 110

The category table above said anthropics I = 30, total 120, but the
per-gate detail in this same file adds to I = 20 (10,10,0,0,0),
total 110. Re-verified from the files: the detail is right, the
table was wrong (`template/SKILL.md` frontmatter says
`name: template-skill` in directory `template/`; the claude-api
description is 1,068 chars with no "use when" language). The
"150 → 120" correction line above was never re-derived from the
corrected detail. Corrected in this file and in rounds 3–5 and the
extended re-score: anthropics A–J total 110, extended total 130.
Best rival unaffected (addyosmani 790/840).
