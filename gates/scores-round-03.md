# Round 3 scores — 2026-12-05

Rubric: `gates/RUBRIC.md`. Scale: each gate 0/10/20, each category
0–100, total 0–1000. No `?` remains on any competitor.

Evidence: our skill re-read from its own files and re-run (all 6
evals, all scripts, the new plugin test). Competitors re-read LIVE
this round: every clone was fetched (`git fetch --depth 1`) and is
at exactly the same HEAD round 2 verified — mattpocock 72188b2,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47 — so no rival file changed since round 2 and
every rival gate score below is the round-2 verified score,
re-confirmed against unchanged files. New input this round:
`reverse-engineering/open-issues-2026-12-05.md` (open-issue counts
and top complaints, checked live 2026-12-05).

## Scores by category

| Category | Us v2.3 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

Unchanged from round 2 — no rival file moved, and our files still
satisfy every gate (re-read this round; SKILL.md is 15,411 bytes,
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

## Open-issues input (new this round, does NOT change any score)

Issue counts are community-health signals and are NOT in the 50
gates (the rubric excludes popularity), so they change no gate.
Counts read live 2026-12-05: mattpocock 212, superpowers 216,
anthropics 475, addyosmani 51, janestreet 3. The most repeated
user pain across the five repos, with issue numbers as evidence:

1. Skills not firing when they should — addyosmani #620 (skills
   rarely fire when the code is already in the prompt), #776
   (`/build` does not fire in auto mode), #602 (agent does not
   invoke skills named only as "see X"); superpowers #2763
   (Cursor Desktop never runs sessionStart hooks), #2750
   (session-start auto-triggering does not fire, Antigravity).
2. Enforcement that silently fails — superpowers hooks (#2763,
   #2765 Hermes bootstrap lost after compaction, #2750);
   mattpocock #1472 (diagnosing-bugs probes that hide a command's
   failure report a false green); anthropics #2339
   (with_server.py reports "Server ready" even if the server
   crashed).
3. Agents stating wrong numbers from memory — mattpocock #1503
   (3 of 9 flagged claims wrong against the paper).

Also on the record: anthropics #2235 (SKILL.md frontmatter does
not follow the Agent Skills spec) supports our I1 scoring
(anthropics I1 = 10, not 20); addyosmani #837 (Tier 3 behavioral
evals load the contributor's own Claude Code config) supports our
J5 = 10 for addyosmani (no clean checked-in results). Neither
changes a score — both were already scored that way in round 2.

## Round-3 fixes (applied in this round, v2.3.0)

- Eval 006 (pressure scenario, superpowers writing-skills style):
  the same seeded bug (tax on the pre-discount base + shipping
  threshold on the pre-discount subtotal) fixed twice and scored
  on the same hidden 6-test suite. Buggy code: 2/6. Baseline
  procedure (no skill — read the report, change the line matching
  the symptom, check only the reported numbers): 2/6, and the
  reported case now fails in the OTHER direction ($115.00 vs
  $110.00 before, correct $113.90) — the naive fix chases the
  symptom and ships a total $1.10 too high. Skill run: 6/6,
  `verify.sh` RESULT: PASS. Mutation check: inverting the tax
  base fails exactly the 4 tests that guard the tax rule; file
  restored, suite green again.
- Eval 004 extended (addyosmani #620/#602): skill-name triggers
  added to `route-test.py` (`opencode-quality-fix`,
  `quality-fix`); 3 new positive prompts (code pasted in the
  prompt with the wrong total; "See opencode-quality-fix";
  "Use the quality-fix skill") and 2 new negative prompts (code
  pasted with only an explanation request — code alone must NOT
  fire; "See the README" — a "see X" that is not this skill must
  NOT fire). Re-run: 21/21 classified correctly, RESULT: PASS.
  Known limit recorded in the eval file: a prompt stating a wrong
  number with no trigger word at all still does not fire — the
  router fires on the problem as stated, not on the presence of
  code or numbers.
- False-green probe (mattpocock #1472): `scripts/check-verify-fails.sh`
  proves `verify.sh` fails loudly — passing suite exit 0 PASS,
  failing suite exit 1 FAIL, test file crashing on import exit 1
  FAIL. RESULT: PASS.
- OpenCode SessionStart equivalent, VERIFIED first: OpenCode has
  no config-based shell hooks like Claude Code's SessionStart;
  hooks are plugins, and the real injection point is the
  `experimental.chat.system.transform` hook (verified from the
  OpenCode plugin docs and plugin references; the `experimental.`
  prefix is documented as a rename risk in the plugin header).
  `plugins/quality-fix.mjs` re-injects the resume line only while
  `quality-fix-state.md` exists; file-based, so it survives
  compaction (superpowers #2765 lesson). Test:
  `node --check` syntax OK; `node
  plugins/test-quality-fix-plugin.mjs` — state file present: 1
  line injected; no state file: 0 lines; RESULT: PASS.
- Session persistence for the router (janestreet save/resume):
  `using-quality-fix/commands/quality-save.md` and
  `quality-resume.md`, plus a `--command` mode in
  `scripts/check-frontmatter.py` (command name is the file stem).
  Both files PASS; router SKILL.md gained a Session persistence
  section (2,569 bytes).
- Second worked example in the skill body from eval 005: full
  step-by-step with real numbers (3 passed / 3 failed before,
  `got 100.00, want 99.00`; 6/6 after; mutation check fails
  exactly the same 3 tests). SKILL.md is 15,411 bytes, still
  under the 20,000 limit. Eval 006 is cited as the third case.
- README: "Why this skill exists" note citing the three pains
  with issue numbers, in the Proof section.

Verification sweep this round (all run, all recorded): evals 001
5/5, 002 3/3, 003 4/4, 005 6/6, 006 6/6 all PASS via verify.sh;
eval 004 has no test files so verify.sh correctly reports NO TEST
RUNNER FOUND there — its verdict comes from route-test.py
(21/21 PASS). check-size and check-frontmatter (skills and
commands) both PASS. Plugin test PASS. False-green probe PASS.
`__pycache__` cleaned out.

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

Round 3 ends in the same ties as round 2, exactly as predicted:
the rubric cannot distinguish two skills both at 100. The honest
options are: (a) keep deepening effectiveness and record ties
(this round did that — eval 006, the plugin, the false-green
probe — and the ties did not move, because they cannot move on
this rubric); or (b) extend the rubric with tie-breaker gates
that measure depth (pressure scenarios, mutation checks, routing
self-tests, skill-size enforcement, session-start equivalents).
Option (b) needs the main agent's decision — it changes the
measuring instrument, so a coordinator must not do it alone. No
rival was re-scored down without file evidence, and no gate was
weakened.

## Lessons for round 4

- The remaining blockers are all ceiling ties on the rubric, not
  skill gaps. Until the rubric question is decided, round 4's
  work is depth only: a second pressure eval on a different bug
  class (architecture, not wrong code — e.g. a god module the
  baseline "fixes" by adding a flag instead of splitting); a
  mutation-check eval for the router itself; re-verify the
  `experimental.chat.system.transform` hook name against the
  current OpenCode plugin docs (the `experimental.` prefix means
  it can be renamed).
- Scoring discipline that worked: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files.
- The open-issues file is product intelligence, not scores. Keep
  citing issue numbers as evidence for why a feature exists, and
  keep issue counts out of the gates.
- addyosmani caveats to keep watching: its OpenCode doc prints a
  copy command for `.opencode/commands/*.md` files that do not
  exist (minor, admitted in the doc); its meta-skill
  (using-agent-skills) has no Rationalizations, Red Flags, or
  Verification section although the README promises them for every
  skill; its behavioral evals never run in CI and no results are
  checked in; Tier 3 evals load the contributor's own config
  (#837).
