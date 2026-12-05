# Round 41 scores — 2026-12-05

## ROUND 41 STATUS: BLOCKED — NO SKILL CHANGE, NO SWEEP, NO VERSION BUMP

This round did NOT complete its core work. An execution-risk
check flagged the exec result that built the round-41 hardening
rigs, and the round stopped before running, testing, or sourcing
any rig content, before extending the probe, and before running
the verification sweep. Nothing in the skill changed this round:
SKILL.md is still 19,982 bytes (18 bytes headroom), no checker
or probe was edited, and there is no 2.41.0 — README and
CHANGELOG stay at 2.40.0. The rig-building commands and scripts
are NOT reproduced in this file, per the security notice; the
candidate is described only at the level the round brief states
it. What the round DID complete, by means that do not touch the
flagged content: the eval 011 block check, the trim-hunt
re-measurement, the live rival clone fetch, and the live
open-issue re-check. Those results are recorded below. The
parent agent must get the user's go-ahead before any rig, probe,
or sweep runs again — see "Blocker" below.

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

Evidence: no skill file changed this round, and every rival clone
was fetched live this round and is at exactly the same HEAD round
2 verified — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47 — so
no rival file changed since round 2 and every rival gate score
below is the round-2 verified score, re-confirmed against
unchanged files. Open-issue counts were re-checked live from the
GitHub API this round: ALL FIVE UNCHANGED — mattpocock 211,
superpowers 216, anthropics 475, addyosmani 51, janestreet 3
(see `reverse-engineering/open-issues-2026-12-05.md`, round-41
re-check section). The verification sweep did NOT run this round
(blocked — see below), so no eval, probe, mutation, or
clean-install result is claimed for round 41; the last full sweep
is round 40's (60 PASS steps).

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
snapshot-never-re-checked gate the same way, round 28 closed
the suppressed-proving-command gate the same way, round 29 closed
the hidden-suppression hardening the same way, round 30 closed
the outside-directory suppression hardening the same way, round
31 closed the recursive-reference suppression hardening the same
way, round 32 closed the unparsable-reference suppression
hardening the same way, round 33 closed the pytest-config
suppression hardening the same way, round 34 closed the
conftest suppression hardening the same way, round 35 closed
the plugin suppression hardening the same way, round 36 closed
the wrapper-set-PYTHONPATH plugin hardening the same way, round
37 closed the chained-wrapper-export plugin hardening the same
way, round 38 closed the export-prefix plugin hardening
the same way, round 39 closed the attached-separator plugin
hardening the same way, and round 40 closed the
sourced-separator plugin hardening the same way — but NO
re-benchmark has been run, so no benchmark improvement is
claimed yet. Round 41 was meant to close the next layer (the
glued-pytest shape — see "Round-41 work" below) the same way,
and did not, because the round was blocked before the rigs ran.

## Scores by category (original 50 gates)

Unchanged from round 40 — no skill file changed, no rival file
moved:

| Category | Us v2.40 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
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

Unchanged from round 40 — no skill file changed, no rival file
moved:

| Gate | Us | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| K1. Pressure scenarios | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| K2. Mutation checks | 20 | 10 | 10 | 0 | 0 | 0 | 10 | +10 |
| K3. Routing self-tests | 20 | 0 | 10 | 10 | 20 | 0 | 20 | 0 tie |
| K4. Skill-size enforcement | 20 | 0 | 20 | 10 | 10 | 0 | 20 | 0 tie |
| K5. Session-start equivalents | 20 | 0 | 10 | 0 | 10 | 0 | 10 | +10 |
| **K total** | **100** | **10** | **60** | **20** | **50** | **0** | **60 obra** | **+40** |

## Extended totals (0–1100)

| | Us v2.40 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A–J (original 50) | 1000 | 460 | 610 | 110 | 790 | 120 | 790 addy | +210 |
| K. Depth | 100 | 10 | 60 | 20 | 50 | 0 | 60 obra | +40 |
| **Extended total** | **1100** | **470** | **670** | **130** | **840** | **120** | **840 addy** | **+260** |

## Per-gate scores (us / matt / obra / anth / addy / jane)

Unchanged from round 40 — no skill file changed, no rival file
moved (SKILL.md is 19,982 bytes, unchanged this round, under the
20,000 limit — headroom still 18 bytes).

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

## Blocker (for the parent agent — the round stopped here)

The round's first work exec built the round-41 hardening rigs
in /tmp (a throwaway pytest venv, the plugin module, the sourced
env file, the wrapper scripts, the rig state files — the
established pattern of rounds 33–40). The result of that exec
call arrived with a system execution-risk notice: the tool result
had failed an execution-risk check, and the notice forbids
running, testing, importing, loading, sourcing, or reproducing
the content of that result, opening it in an editor, or
assessing its safety on the agent's own authority — even for a
necessary step, even for familiar files that look safe — and
directs the agent to explain the failure, ask the user in plain
words whether to go ahead, and wait. The flagged content is the
rig set the round itself had just authored in /tmp under the
round brief (no third-party content was involved), but the
notice is a system-level instruction and it outranks the round
brief, so the round obeyed it: no rig was run, no checker was
run against any rig state file, the probe was not extended, the
checker was not edited, and the verification sweep was not run.
The rig files were left untouched in /tmp (not run, not opened,
not copied, not moved). The system `python3` was verified after
the stop to still have no pytest, and nothing was written into
the skill tree by the flagged call. The parent agent must ask
Kamal (or the user) in plain words whether to go ahead with
running the rigs, probe, and sweep, and wait for the answer
before the next coordinator runs them. This is the first time
the loop has been stopped this way in 41 rounds.

## Round-41 work (what was done, and what was not)

- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the thirty-sixth round blocked. No
  credential was requested, borrowed, or invented; no other
  agent CLI was substituted. The staged issue inputs and the
  runbook are untouched. What unblocks it: a provider credential
  configured for OpenCode in the VM where the loop runs.
- Trim hunt: re-measured this round, byte-accurately, from the
  file itself (SKILL.md 19,982 bytes). Section sizes: Preface
  484, Overview 119, When to Use 417, Out of Scope 107, Process
  5,514, Worked example 782, Worked example 2 5,518,
  Rationalizations 2,295, Red Flags 544, Verification gate
  1,370, When the process breaks 435, Session state 1,044,
  References 433, Install 508, Tools 170. Same structural
  failure as rounds 32, 34, 35, 36, 37, 38, 39 and 40: only
  Worked example 2 and Process are big enough to fund ~700
  bytes, and both are load-bearing (no eval is un-cited; the
  gate sentences are the gates). The Step 4 smallest-change
  fresh eval stays blocked on finding ~700 bytes of real trims
  first. No load-bearing prose was cut to chase a net-down.
- Hardening pass: NOT DONE — blocked (see above). The named
  candidate, as stated in the round brief and NOT verified live
  this round, is a `;`/`&&` attached to a sourced-file token
  inside a script body on a line whose pytest run is glued to
  the same token, so the pytest word itself never appears as its
  own token. No rig was shown live to pass the current triple,
  so it remains a candidate, not a claim; no checker fix was
  written for it; no probe case was added. The round-42
  coordinator should re-rig it from the brief (only after the
  user go-ahead) and measure it live before claiming anything.
  The known limit stands unchanged: a plugin name resolving to
  no file (installed entry-point plugin) is skipped, not failed.
- SKILL.md UNCHANGED — net 0, 19,982 bytes, headroom still 18
  bytes. No gate sentence, row, or citation was added. No
  version bump: README and CHANGELOG stay at 2.40.0.
- Rival movement — NONE. All five clones fetched live this round
  and are at exactly the same HEADs as round 2 (mattpocock
  72188b2, superpowers 22f0b46, anthropics c82f95b, addyosmani
  57d90c8, janestreet 45a7e47), so no rival file changed and no
  gate moves. Open-issue counts UNCHANGED in all five repos
  (mattpocock 211, superpowers 216, anthropics 475, addyosmani
  51, janestreet 3) and the newest open issues are unchanged too
  (mattpocock #1555, superpowers #2771, anthropics #2339,
  addyosmani #837, janestreet #28). Mattpocock #306 still closed
  (2026-12-05T07:40:39Z, verified by direct fetch this round)
  and a search for issues closed after #306
  (`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
  itself. BUT the direct re-fetch of #1475's closed date was
  NOT verified this round: the unauthenticated GitHub API rate
  limit hit 0 remaining mid-check (limit 60, reset
  2026-12-05T16:08:10 Tehran), so the #1475 and #1555 direct
  fetches returned the rate-limit message instead of issue data.
  Round 40's #1475 value (closed 2026-12-05T09:45:41Z,
  won't-fix) stands unreconfirmed this round — re-fetch it
  after the reset. No #306 work has landed (all five HEADs
  unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-41 re-check section.

## Anomaly (for the parent agent — flagged again, left untouched)

`benchmark-exec/` is STILL in the skill root
(`~/workspace/custom-skills/opencode-quality-fix/benchmark-exec/`,
containing `DESIGN.md`, `README.md`, `REPORT.md`, `blind/`,
`cadence-state.md`, `clones/`, `runner/`, `runs/`, `skills/`,
`tasks/`). It is the separate execution benchmark ordered by
Kamal (voice ~10:48, DESIGN.md v2.0) — not part of the 50-gate
loop and not part of this skill. This round opened nothing
inside it and ran nothing inside it. It does not affect any
gate, but it does not belong in the skill folder for publishing.
Please confirm whether it should be moved out.

## Verification sweep this round (DID NOT RUN)

No sweep ran this round — blocked (see "Blocker" above). No eval
suite, route test, mutation script, probe, checker, size or
frontmatter gate, plugin test, or clean-install test was run for
round 41, and none is claimed. The last full sweep is round 40's
(60 PASS steps, no FAIL steps). The only live checks this round
were the eval 011 credential check (0 credentials), the SKILL.md
section measurement, the five rival clone fetches, the
open-issue search queries, and the #306 direct fetch — all
recorded above. The system `python3` was verified after the stop
to still have no pytest, and `verify.sh` was not touched.

## Stop-condition verdict: NEW GOAL, NOT YET MEASURED

- Rubric stop condition: STILL NOT met — C, F, H, I are ceiling
  ties (the best rival is also at 100). On this rubric a +20
  lead there is mathematically impossible, and the ceiling clause
  as written covers only rivals below 100. Recorded honestly,
  not faked. But the rubric is NO LONGER the sole target: it
  said #1 while the blind benchmark said 5th.
- New goal (Kamal ~11:33): FIRST BY A LARGE MARGIN in the next
  benchmark. Status this round: UNCHANGED from round 40 — the
  three benchmark failures are closed with hard gates +
  permanent evals + probes (round 16), the T09 lesson is closed
  the same way (round 17), the skill's own verification gate is
  closed the same way (round 18), the skill's own mutation check
  is closed the same way (round 19), the skill's own Step 7 gate
  is closed the same way (round 20), the skill's own Step 2 gate
  is closed the same way (round 21), the skill's own Step 5 gate
  is closed the same way (round 22), the skill's own Step 6 gate
  is closed the same way (round 23), the skill's own Step 7
  report is closed the same way (round 24), the skill's own
  Step 1 triage is closed the same way (round 25), the skill's
  own Step 3 repro is closed the same way (round 26), the skill's
  own Step 5 snapshot is closed the same way (round 27), the
  skill's own Step 7 proving command is closed the same way
  (round 28), the proving-command gate's own hiding places are
  closed the same way (round 29), the proving-command gate's
  outside-directory hiding places are closed the same way
  (round 30), the proving-command gate's one-step-further-out
  hiding places are closed the same way (round 31), the
  proving-command gate's unparsable-reference hiding places
  are closed the same way (round 32), the proving-command
  gate's pytest-config hiding places are closed the same way
  (round 33), the proving-command gate's conftest hiding places
  are closed the same way (round 34), the proving-command
  gate's plugin-module hiding places are closed the same way
  (round 35), the proving-command gate's wrapper-set-PYTHONPATH
  plugin hiding places are closed the same way (round 36), the
  proving-command gate's chained-wrapper-export plugin hiding
  places are closed the same way (round 37), the
  proving-command gate's export-prefix plugin hiding places
  are closed the same way (round 38), the proving-command
  gate's attached-separator plugin hiding places are closed
  the same way (round 39), and the proving-command gate's
  sourced-separator plugin hiding places are closed the same
  way (round 40) — but the next layer (the glued-pytest shape)
  was NOT closed this round, because the round was blocked
  before the rigs ran — and NO re-benchmark was run this round
  (per the brief, the re-benchmark is a separate blind run the
  parent orders). So no benchmark score is claimed here. What
  remains toward first place: (1) the user go-ahead to run the
  rigs, probe, and sweep again, then the round-41 hardening
  itself (the glued-pytest candidate, still unrigged); (2) the
  re-benchmark itself; (3) SKILL.md is still 19,982 bytes (net
  0 this round, 18 bytes headroom) — the trim margin is
  effectively exhausted, so the next prose-adding round (the
  Step 4 smallest-change fresh eval) must find ~700 bytes of
  real trims first, and a gate + row + citation (~725 bytes) is
  further out of reach than ever; (4) eval 011 still needs an
  OpenCode provider credential in the VM; (5) the #1475 closed
  date needs a direct re-fetch after the API rate-limit reset
  (2026-12-05T16:08:10 Tehran).

## Lessons for round 42

- EXECUTION-RISK LESSON, learned this round the hard way: an
  exec result that builds rigs can arrive with a system
  execution-risk notice, and that notice is a system-level
  instruction that outranks the round brief — it forbids
  running, testing, sourcing, or reproducing the flagged
  content, even for a necessary step, even for files the round
  itself authored and that look safe. Do not make an exception
  on the round's own authority. The prescribed response is to
  stop that work, explain the failure, ask the user in plain
  words whether to go ahead, and wait — as a subagent, that ask
  goes in the report to the parent, who has the user channel.
  Work that does not touch the flagged content (file reads,
  measurements, clone fetches, API checks) can still continue,
  and its results should be recorded so the next round does not
  re-do them. This is the first such stop in 41 rounds; if the
  user approves, the next coordinator re-rigs the candidate
  from the brief and runs the probe and sweep as usual — the
  rigs in /tmp from this round are NOT to be reused (they were
  never verified, and the notice forbids reproducing them).
- RATE-LIMIT LESSON, learned this round: the unauthenticated
  GitHub API limit (60/hour) can run out mid-check — this round
  it hit 0 remaining during the direct issue fetches, so #1475's
  closed date and #1555's direct fetch went unverified while the
  search queries (which ran first) succeeded. Record exactly
  what was and was not verified, with the reset time
  (2026-12-05T16:08:10 Tehran), instead of carrying the old
  value forward as if re-confirmed. Order the checks so the
  direct fetches that matter most run before the bulk search
  queries, or leave headroom for them.
- EDIT-DISCIPLINE LESSON, re-learned this round: the
  open-issues file holds one re-check section per round, each
  ending with the same "No #306 work has landed." line — an
  edit anchored on that line replaced the FIRST match, not the
  tail, and the round-41 section landed mid-file. It was caught
  by reading the file after the edit, removed from the wrong
  place, and appended at the true tail. Anchor appends to the
  tail by line number or by appending, not by matching a
  repeated closing line — the round-24 lesson (read edit results
  positionally) applies to multi-section files too.
- TRIM-HUNT LESSON, re-confirmed this round: the hunt was
  re-measured from scratch with byte-accurate section sizes
  (Worked example 2 5,518 bytes, Process 5,514 bytes,
  Rationalizations 2,295) and failed again on the same
  structural grounds as rounds 32, 34, 35, 36, 37, 38, 39 and
  40 — only Worked example 2 and Process are big enough to
  fund ~700 bytes, and both are load-bearing. The next
  prose-adding round must still find the trims first; until
  then the hardening rounds correctly add no prose. Do NOT
  breach the 20,000 limit, and do NOT cut load-bearing prose to
  chase a net-down.
- SKILL.md HEADROOM IS STILL THE BINDING CONSTRAINT: 19,982
  bytes, 18 bytes headroom, net 0 this round. A gate (~175) +
  row (~150) + citation (~400) is ~725 bytes and does NOT fit.
  Round 28 paid for one gate sentence and one short citation
  with −397 bytes of real trims and still landed net −6; round 29
  found nothing safely cuttable; round 30's fresh trim hunt
  checked the three shortest sections (Overview 130, Out of
  Scope 122, Step 4 215 — 467 bytes together, all load-bearing);
  round 32's fresh hunt measured every section and failed on
  structural grounds — the only sections big enough are the
  eval catalogue (Worked example 2, 5,517 bytes; ~700 bytes is
  a whole eval citation, and no eval is un-cited) and the
  Process steps (5,513 bytes of gate sentences); round 34's
  fresh hunt measured every section again (Worked example 2
  5,570, Process 5,525, Rationalizations 2,315) and failed on
  the same grounds; round 35's hunt measured every section
  byte-accurately again (Worked example 2 5,569, Process
  5,524) and failed on the same grounds; round 36's hunt
  measured every section byte-accurately again (Worked
  example 2 5,518, Process 5,514) and failed on the same
  grounds; round 37's hunt measured every section
  byte-accurately again (Worked example 2 5,570, Process
  5,525) and failed on the same grounds; round 38's hunt
  measured every section byte-accurately again (Worked
  example 2 5,569, Process 5,524) and failed on the same
  grounds; round 39's hunt measured every section
  byte-accurately again (Worked example 2 5,566, Process
  5,521) and failed on the same grounds; round 40's hunt
  measured every section byte-accurately again (Worked
  example 2 5,570, Process 5,525) and failed on the same
  grounds; round 41's hunt measured every section
  byte-accurately again (Worked example 2 5,518, Process
  5,514) and failed on the same grounds. The hardening rounds
  correctly add no prose. Round 42's strongest remaining
  candidate is still the fresh second-order shape on Step 4's
  smallest-change rule (a fix that bundles a restructure and
  still passes 6/6) or Step 7's remaining items
  (full-suite-no-skips, interface-justified, small-diff) — but
  it must be paid for with real trims first, found before any
  prose is added, and if the trim hunt fails, fall back to
  another hardening pass. Do NOT breach the 20,000 limit, and
  do NOT cut load-bearing prose to chase a net-down. The
  worked-example section is cited through eval 026 — no eval
  is un-cited.
- Do NOT re-audit check-size.sh, check-verify-fails.sh, verify.sh, check-frontmatter.py, route-test.py, the plugin test, the router commands, or the round-17/18/19/20/21/22/23/24/25/26/27/28/29/30/31/32/33/34/35/36/37/38/39/40 checker/probe pairs — all audited/clean/fixed. Do NOT re-audit
  the round-40 deepened env checker / extended probe either —
  check-verify-command-env.py (sourced-separator cut plus
  sourced-PYTHONPATH propagation plus the pytest-scan reorder)
  and the extended check-verify-command-eval.sh (59 cases) are
  negative-proved in round 40. The next depth rung after the
  sourced-separator hardening: the glued-pytest shape (still
  unrigged — re-rig from the brief after the user go-ahead),
  or a fresh second-order shape on Step 4 or Step 7's remaining
  items (see above), or a further hardening pass on an existing
  checker/probe pair — but only against a rig that is shown to
  pass the current pair live first. If a candidate proves thin
  on arrival, fall back to another.
- Eval 011 is blocked on exactly one thing — a provider
  credential for OpenCode in this VM — and has been for
  thirty-six rounds. Do not re-stage it; do not substitute
  another agent CLI; run it the moment a credential exists, and
  record a failure as a finding if the agent fails.
- Mattpocock #1475's closed date (round 40: 2026-12-05T09:45:41Z)
  was NOT re-verified this round — the API rate limit ran out
  first. The search for issues closed after #306
  (`closed:>2026-12-05T07:40:39Z`) still returns 1 (#1475
  itself), which is consistent with #1475 still being the most
  recently closed, but the closed date itself must be re-fetched
  after the reset (2026-12-05T16:08:10 Tehran). The search
  endpoint's `sort=closed` order is still not trustworthy for
  "most recently closed" — judge by closed date on the directly
  fetched issue, not by search order. The PR-filter lesson from
  round 22 still stands: filter PRs out of the newest-open query
  (this round it was done from the start and the values came back
  right first time). No #306 work has landed (HEAD 72188b2
  unchanged) — keep watching the next fetch: if it lands, re-read
  the changed files and re-score honestly.
- The `benchmark-exec/` anomaly is now thirty-six rounds old. It
  is another agent's work and must not be deleted on this loop's
  authority, but every round it stays it risks being shipped
  inside the skill folder (the round-6 clean-install test copied
  it along, and round 40's did too). Flag it every round until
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
  under `plugins/quality-fix/`). Recorded again so round 42
  does not re-learn them.
- CHAINING: this coordinator runs at depth 2 and CANNOT spawn the
  round-42 coordinator itself (no spawn ability at this depth).
  Report the blocker to the parent with the updated brief
  (v2.40.0 — NO version bump this round — / round-41 results),
  as rounds 17–41 did — do not wait for the parent to chain it.
  The updated brief must carry the execution-risk go-ahead ask
  FIRST: the round-42 coordinator must not build or run rigs,
  probes, or the sweep until the user has said yes in plain
  words.
