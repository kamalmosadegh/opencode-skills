# Round 4 scores — 2026-12-05

Rubric: `gates/RUBRIC.md`. Scale: each gate 0/10/20, each category
0–100, total 0–1000. No `?` remains on any competitor.

Evidence: our skill re-read from its own files and re-run (all 8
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

| Category | Us v2.4 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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
satisfy every gate (re-read this round; SKILL.md is 15,926 bytes,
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

## Round-4 fixes (applied in this round, v2.4.0)

- Eval 007 (architecture pressure scenario, god module): the same
  bug fixed twice and scored on a hidden 6-test suite. Buggy code
  3/6. Baseline (no skill) adds a loyalty flag to `order_total`
  only — 4/6, and the invoice now DISAGREES with the order total
  (71.00 vs 66.00, 104.00 vs 99.00): the flag is a third copy of
  the shipping rule in a module that already had two. Skill run
  splits the god module (`pricing.py`, `tax.py`, `shipping.py`,
  thin `billing.py` orchestrator), gives the shipping rule one
  home, and passes 6/6; `verify.sh` RESULT: PASS. Structural
  before/after, measured: shipping rule sites 2 → 1; `billing.py`
  45 lines → 33 lines plus three small modules. Mutation check:
  inverting the loyalty condition fails exactly the 4 tests that
  guard the shipping rule; file restored, suite green again.
- Eval 008 (mutation check for the router itself):
  `scripts/check-route-mutations.sh` proves the routing self-test
  is sensitive. Baseline 21/21 PASS. Mutation A (remove the
  "wrong" trigger) fails on exactly 1 prompt — the #620-shaped
  cart-code prompt, whose only trigger was "wrong". Mutation B
  (add "code" as a trigger) fails on exactly 1 prompt — the
  explanation-only negative, a false positive. Restored file is
  byte-identical and the suite passes again. RESULT: PASS.
- OpenCode hook re-verified (round-3 lesson): the
  `experimental.chat.system.transform` hook name is still current
  — confirmed 2026-12-05 in four independent current sources
  (PAI-OpenCode plugin docs, Constellation docs, MemoryLayer docs,
  opencode-plugin-maker skill). The `experimental.` rename risk
  is still documented in the plugin header. The
  `experimental.session.compacting` hook was NOT added to the
  plugin: its input/output shape could not be verified from an
  official source — the OpenCode source file path cited by a
  third-party skill 404s twice (both
  `packages/opencode/src/plugin/index.ts` and
  `.../plugin/src/index.ts`) — so it stays a round-5 item rather
  than a guess. No invented endpoint was used.
- Frontmatter validator fix, found by the verification sweep:
  `check-frontmatter.py --command` with no paths defaulted to
  this skill's SKILL.md, which can never pass as a command (stem
  "SKILL" fails the name regex). It now defaults to the router's
  `commands/*.md`. Verified: `--command` with no args now PASSes
  both command files; the default and router SKILL.md checks
  still PASS.
- SKILL.md cites evals 007 and 008 (15,926 bytes, still under the
  20,000 limit); README lists both new evals and the new script;
  CHANGELOG v2.4.0.

Verification sweep this round (all run, all recorded): evals 001
5/5, 002 3/3, 003 4/4, 005 6/6, 006 6/6, 007 6/6 all PASS via
verify.sh; eval 004 route-test 21/21 PASS; eval 008 mutation
script RESULT: PASS; check-size PASS; check-frontmatter PASS
(SKILL.md, router SKILL.md, both command files); plugin test
PASS; false-green probe PASS. `__pycache__` cleaned out.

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

Round 4 ends in the same ties as rounds 2 and 3, exactly as
predicted: the rubric cannot distinguish two skills both at 100.
The honest options are: (a) keep deepening effectiveness and
record ties (this round did that — eval 007, eval 008, the
validator fix — and the ties did not move, because they cannot
move on this rubric); or (b) extend the rubric with tie-breaker
gates that measure depth (pressure scenarios, mutation checks,
routing self-tests, skill-size enforcement, session-start
equivalents). Option (b) needs the main agent's decision — it
changes the measuring instrument, so a coordinator must not do it
alone. No rival was re-scored down without file evidence, and no
gate was weakened.

## Lessons for round 5

- The remaining blockers are all ceiling ties on the rubric, not
  skill gaps. Until the rubric question is decided, round 5's work
  is depth only. Candidates: verify the
  `experimental.session.compacting` hook signature from the
  official OpenCode docs (opencode.ai/docs/plugins) and, only if
  verified, add it to the plugin so the resume line is re-pushed
  into compacted summaries; a third pressure eval on a different
  bug class (unclear requirement, not wrong code — e.g. a boundary
  rule the baseline guesses instead of asking); a mutation check
  for the frontmatter validator itself.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
- The verification sweep earns its keep: this round it caught a
  real (if minor) bug in our own validator's default path. Run
  the sweep with the exact commands, including `--command` with
  no paths, every round — and treat a sweep failure as round work,
  not as an invocation error to explain away (check first which
  it is: this time it was a real bug, and the fix was verified).
- Eval 007's lesson worth keeping: a baseline score can hide the
  real damage — 4/6 looked close to passing while the invoice and
  the order total disagreed. Scoreboards should name the
  divergence, not just the count.
- addyosmani caveats to keep watching: its OpenCode doc prints a
  copy command for `.opencode/commands/*.md` files that do not
  exist (minor, admitted in the doc); its meta-skill
  (using-agent-skills) has no Rationalizations, Red Flags, or
  Verification section although the README promises them for every
  skill; its behavioral evals never run in CI and no results are
  checked in; Tier 3 evals load the contributor's own config
  (#837).
