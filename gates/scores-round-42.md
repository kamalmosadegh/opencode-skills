# Round 42 scores — 2026-12-05

## ROUND 42 STATUS: BLOCKED — NO SKILL CHANGE, NO SWEEP, NO VERSION BUMP

This round did NOT complete its core work. The execution-risk
blocker from round 41 still stands: no user go-ahead has arrived,
so no rig was built or run, no probe was extended, no checker was
edited, and the verification sweep was not run. Nothing in the
skill changed this round: SKILL.md is still 19,982 bytes (18
bytes headroom), and there is no 2.41.0 — README and CHANGELOG
stay at 2.40.0. The flagged round-41 rig files in /tmp were not
opened, run, copied, moved, or inspected in any way, and no
rig-building command or script is reproduced in this file. What
the round DID complete, by means that do not touch the flagged
content: the eval 011 block check, the trim-hunt re-measurement,
the live rival clone fetch + HEAD compare, and the live
open-issue re-check. Those results are recorded below — and this
round they include the FIRST rival movement since round 2. The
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

Evidence: no skill file changed this round. Four rival clones
fetched live this round are at exactly the same HEADs round 2
verified — superpowers 22f0b46, anthropics c82f95b, addyosmani
57d90c8, janestreet 45a7e47. Mattpocock MOVED: remote HEAD is now
f72828b ("implement-spec: delegate all hands-on work, including
debugging (#1556)"), one commit ahead of the local clone's
72188b2 — the first rival movement since round 2. The full diff
was read this round (5 files, 14 insertions, 2 deletions) and
moves NO gate (see "Round-42 work"). The local clone was left
untouched at 72188b2 (read-only discipline); the new remote HEAD
and the diff analysis are recorded here and in
`reverse-engineering/mattpocock.md`. Open-issue counts were
re-checked live from the GitHub API this round: FOUR UNCHANGED
(superpowers 216, anthropics 475, addyosmani 51, janestreet 3)
and mattpocock MOVED 211 → 209 — #1555 and #1377 both closed
today (see `reverse-engineering/open-issues-2026-12-05.md`,
round-42 re-check section). The verification sweep did NOT run
this round (blocked — see below), so no eval, probe, mutation, or
clean-install result is claimed for round 42; the last full sweep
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
re-benchmark has been run on the rounds 39–40 hardening, so no
benchmark improvement is claimed yet. Round 41 was meant to
close the next layer (the glued-pytest shape — see "Round-42
work" below) the same way, and did not, because the round was
blocked before the rigs ran; round 42 is blocked the same way.

## Scores by category (original 50 gates)

Unchanged from round 41 — no skill file changed, and the one
rival movement this round (mattpocock f72828b) moves no gate:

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

Unchanged from round 41 — no skill file changed, no rival gate
moves:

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

Unchanged from round 41 — no skill file changed, no rival gate
moves (SKILL.md is 19,982 bytes, unchanged this round, under the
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

The execution-risk blocker from round 41 still stands and no
user go-ahead has arrived. Round 41's rig-building exec result
was flagged by a system execution-risk notice that forbids
running, testing, importing, loading, sourcing, or reproducing
the flagged content, opening it in an editor, or assessing its
safety on the agent's own authority — even for a necessary step,
even for familiar files that look safe — and directs the agent
to explain the failure, ask the user in plain words whether to
go ahead, and wait. The flagged content is the rig set round 41
itself had just authored in /tmp (no third-party content
involved). Round 42 obeyed the same notice: no rig was built or
run, no probe was extended, no checker was edited, the
verification sweep was not run, and the flagged /tmp rig files
were not opened, run, copied, moved, or inspected in any way.
The parent agent must ask Kamal in plain words whether to go
ahead with running the rigs, probe, and sweep, and wait for the
answer before the next coordinator runs them. This is the second
round stopped this way; the loop's depth work cannot advance a
single rung until the answer is yes.

## Round-42 work (what was done, and what was not)

- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6, binary at
  `~/workspace/tools/opencode/node_modules/.bin/opencode`) still
  shows 0 credentials — the thirty-seventh round blocked. No
  credential was requested, borrowed, or invented; no other
  agent CLI was substituted. The staged issue inputs and the
  runbook are untouched. What unblocks it: a provider credential
  configured for OpenCode in the VM where the loop runs.
- Trim hunt: re-measured this round, byte-accurately, from the
  file itself (SKILL.md 19,982 bytes). Section sizes (heading
  lines counted with their sections): Preface 484, Overview 119,
  When to Use 417, Out of Scope 107, Process 5,514, Worked
  example 782, Worked example 2 5,518, Rationalizations 2,295,
  Red Flags 544, Verification gate 1,370, When the process
  breaks 435, Session state 1,044, References 433, Install 508,
  Tools 170 — identical to round 41. Same structural failure as
  rounds 32, 34, 35, 36, 37, 38, 39, 40 and 41: only Worked
  example 2 and Process are big enough to fund ~700 bytes, and
  both are load-bearing (no eval is un-cited; the gate sentences
  are the gates). The Step 4 smallest-change fresh eval stays
  blocked on finding ~700 bytes of real trims first. No
  load-bearing prose was cut to chase a net-down.
- Hardening pass: NOT DONE — blocked (see above). The named
  candidate, as stated in the round brief and NOT verified live
  this round, is a `;`/`&&` attached to a sourced-file token
  inside a script body on a line whose pytest run is glued to
  the same token, so the pytest word itself never appears as its
  own token. No rig was shown live to pass the current triple,
  so it remains a candidate, not a claim; no checker fix was
  written for it; no probe case was added. The round-43
  coordinator should re-rig it from the brief (only after the
  user go-ahead) and measure it live before claiming anything.
  The known limit stands unchanged: a plugin name resolving to
  no file (installed entry-point plugin) is skipped, not failed.
- SKILL.md UNCHANGED — net 0, 19,982 bytes, headroom still 18
  bytes. No gate sentence, row, or citation was added. No
  version bump: README and CHANGELOG stay at 2.40.0.
- Rival movement — MATTPOCOCK MOVED, the first movement since
  round 2. Remote HEAD is now f72828b ("implement-spec:
  delegate all hands-on work, including debugging (#1556)"),
  one commit ahead of the local clone's 72188b2. The full diff
  was read this round (5 files, 14 insertions, 2 deletions):
  `.changeset/handoff-dated.md` and
  `.changeset/implement-spec-delegate-debugging.md` (new);
  `docs/productivity/handoff.md` (one line — the handoff
  document "is dated, and it tells the next agent to check
  branches, PRs and issues before acting");
  `skills/engineering/implement-spec/SKILL.md` (one line —
  "Delegate all hands-on work, including debugging, to
  subagents, each started with a fresh context window.");
  `skills/productivity/handoff/SKILL.md` (two lines — start the
  document with the date and time, and tell the next agent
  every claim was true then but may have moved on: check any
  state before acting on it). NO GATE MOVES, for these reasons:
  the implement-spec delegation line adds no reproduce-first
  step, no debugging loop, no second review, and no
  verification gate (A stays 30); the handoff dating/check-state
  lines add no eval, no test suite, no anti-rationalization
  content, and no verification evidence requirement (E stays
  20, G stays 70 — two doc-hygiene lines in a productivity
  skill do not move a docs gate). The other four clones fetched
  live are at exactly the same HEADs as round 2 (superpowers
  22f0b46, anthropics c82f95b, addyosmani 57d90c8, janestreet
  45a7e47), so no rival file changed there. The local mattpocock
  clone was left untouched at 72188b2 (read-only discipline);
  the new remote HEAD and this diff analysis are recorded here
  and in `reverse-engineering/mattpocock.md`.
- Open-issue counts MOVED in mattpocock only: 211 → 209. Two
  issues closed today — #1555 (docs-only link normalization,
  created 2026-12-05T11:32:03Z, closed 2026-12-05T11:59:28Z)
  and #1377 ("implement-spec: clarify the orchestrator's
  implementation and debugging boundary", closed
  2026-12-05T12:04:55Z). #1377 is now the most recently closed
  mattpocock issue by closed date, replacing #1475 — judged by
  the closed_at values the search API returned for all three
  (1377 12:04:55Z > 1555 11:59:28Z > 1475 09:45:41Z), NOT by
  search sort order. The direct-fetch confirmation is still
  pending: the unauthenticated core API rate limit was already
  at 0 remaining when this round checked (limit 60, reset
  2026-12-05T17:31:46 Tehran), so the #1377, #1475 and #1556
  direct fetches returned the rate-limit message instead of
  issue data. One core call did get through before the limit
  bit — #306, verified by direct fetch this round, still closed
  (2026-12-05T07:40:39Z, "Enhancement: handoff skill —
  verify-vs-assumed discipline + resume protocol"). #1475's
  closed date (2026-12-05T09:45:41Z, won't-fix) now appears
  identically in two separate search results, which corroborates
  round 40's direct-fetch value, but it is still NOT a fresh
  direct re-fetch — second round unreconfirmed. The search for
  issues closed after #306 now returns 3 (#1377, #1555, #1475).
  #1377's fix is the implement-spec one-liner in f72828b: it is
  thematically adjacent to #306 (handoff verify discipline) but
  it is PR #1556's work, not #306's — judge by content, not by
  theme adjacency. The other four counts are UNCHANGED
  (superpowers 216, anthropics 475, addyosmani 51, janestreet
  3) and their newest open issues are unchanged too
  (superpowers #2771, anthropics #2339, addyosmani #837,
  janestreet #28). Mattpocock's newest open issue is now #1512
  (created 2026-11-30T16:53:07Z, "code-review: a 6-line diff
  still starts both sub-agents"). The newest-open query was run
  PR-filtered from the start (`type:issue` in the search query),
  per the round-22 lesson. No #306 work has landed (the f72828b
  diff contains no #306 content). Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-42 re-check section.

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
round 42, and none is claimed. The last full sweep is round 40's
(60 PASS steps, no FAIL steps). The only live checks this round
were the eval 011 credential check (0 credentials), the SKILL.md
section measurement, the five rival clone fetches, the
open-issue search queries, and the #306 direct fetch — all
recorded above. `verify.sh` was not touched.

## Stop-condition verdict: NEW GOAL, NOT YET MEASURED

- Rubric stop condition: STILL NOT met — C, F, H, I are ceiling
  ties (the best rival is also at 100). On this rubric a +20
  lead there is mathematically impossible, and the ceiling clause
  as written covers only rivals below 100. Recorded honestly,
  not faked. But the rubric is NO LONGER the sole target: it
  said #1 while the blind benchmark said 5th.
- New goal (Kamal ~11:33): FIRST BY A LARGE MARGIN in the next
  benchmark. Status this round: UNCHANGED from round 41 — the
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
  was NOT closed this round either, because the round was
  blocked before the rigs ran — and NO re-benchmark was run
  this round (per the brief, the re-benchmark is a separate
  blind run the parent orders). So no benchmark score is claimed
  here. What remains toward first place: (1) the user go-ahead
  to run the rigs, probe, and sweep again, then the round-41/42
  hardening itself (the glued-pytest candidate, still unrigged);
  (2) the re-benchmark itself — the watchdog's spawn log notes
  the next benchmark is due at round 42 (last benchmarked round
  38, run #5, v2.38.0, 28/30, tied 1st with mattpocock), a
  decision that belongs to the watchdog, flagged here for the
  parent, not acted on by this round; (3) SKILL.md is still
  19,982 bytes (net 0 this round, 18 bytes headroom) — the trim
  margin is effectively exhausted, so the next prose-adding
  round (the Step 4 smallest-change fresh eval) must find ~700
  bytes of real trims first, and a gate + row + citation
  (~725 bytes) is further out of reach than ever; (4) eval 011
  still needs an OpenCode provider credential in the VM; (5)
  the #1377 / #1475 closed dates need a direct re-fetch after
  the core API rate-limit reset (2026-12-05T17:31:46 Tehran).

## Lessons for round 43

- EXECUTION-RISK LESSON, still in force: an exec result that
  builds rigs can arrive with a system execution-risk notice,
  and that notice is a system-level instruction that outranks
  the round brief — it forbids running, testing, sourcing, or
  reproducing the flagged content, even for a necessary step,
  even for files the round itself authored and that look safe.
  Do not make an exception on the round's own authority. The
  prescribed response is to stop that work, explain the failure,
  ask the user in plain words whether to go ahead, and wait —
  as a subagent, that ask goes in the report to the parent, who
  has the user channel. Work that does not touch the flagged
  content (file reads, measurements, clone fetches, API checks)
  can still continue, and its results should be recorded so the
  next round does not re-do them. This is the second round
  stopped this way; if the user approves, the next coordinator
  re-rigs the candidate from the brief and runs the probe and
  sweep as usual — the rigs in /tmp from round 41 are NOT to be
  reused (they were never verified, and the notice forbids
  reproducing them).
- RIVAL-MOVEMENT LESSON, learned this round: after 39 rounds of
  no movement, mattpocock moved. The procedure that worked:
  fetch each clone live, compare remote HEAD to local HEAD,
  read the full diff of any new commit, score the changed lines
  against the rubric gates by content (not by theme adjacency),
  and record the remote HEAD + analysis while leaving the local
  clone untouched at its old HEAD (read-only discipline — the
  next round re-fetches and re-diffs only if the remote moves
  again). A one-line process sentence and two doc-hygiene lines
  do not move a gate; say why, gate by gate, instead of waving
  the movement through or ignoring it.
- RATE-LIMIT LESSON, updated this round: check
  `rate_limit` FIRST — this round the core window was already
  at 0 remaining before any issue fetch, and the reset the round
  read (2026-12-05T17:31:46 Tehran) is later than round 41's
  recorded reset (16:08:10 Tehran), which had already passed —
  the fresh window was exhausted by other work before this round
  started. Do not waste core calls when remaining is 0. The
  SEARCH bucket is separate from core: search queries worked
  fine while core was at 0, and search results carry closed_at,
  so a search-reported closed date corroborates an old
  direct-fetch value — but it is NOT a direct fetch, and the
  standard stays: judge "most recently closed" by closed date
  on the directly fetched issue. Record exactly which values
  were direct-fetched and which were search-reported. Also note
  the oddity this round: one core call (#306) succeeded while
  the calls around it returned the rate-limit message — do not
  treat a single success as proof the window is open; re-check
  `rate_limit` before spending more core calls.
- #1377 LESSON: the most-recently-closed issue changed this
  round (#1475 → #1377, closed 2026-12-05T12:04:55Z). Its fix
  is the implement-spec one-liner in f72828b, and it is
  thematically adjacent to #306 (handoff verify discipline) —
  but it is PR #1556's work, not #306's, and #306's own content
  did not land. Judge by content, not by theme adjacency. And
  #1555 closed 27 minutes after it was created (docs-only link
  normalization) — a fast close of a trivial issue is activity,
  not a skill change; it moved the count, not a gate.
- TRIM-HUNT LESSON, re-confirmed this round: the hunt was
  re-measured from scratch with byte-accurate section sizes
  (Worked example 2 5,518 bytes, Process 5,514 bytes,
  Rationalizations 2,295) and failed again on the same
  structural grounds as rounds 32, 34, 35, 36, 37, 38, 39, 40
  and 41 — only Worked example 2 and Process are big enough to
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
  5,514) and failed on the same grounds; round 42's hunt
  measured every section byte-accurately again (Worked
  example 2 5,518, Process 5,514) and failed on the same
  grounds. The hardening rounds correctly add no prose. Round
  43's strongest remaining candidate is still the fresh
  second-order shape on Step 4's smallest-change rule (a fix
  that bundles a restructure and still passes 6/6) or Step 7's
  remaining items (full-suite-no-skips, interface-justified,
  small-diff) — but it must be paid for with real trims first,
  found before any prose is added, and if the trim hunt fails,
  fall back to another hardening pass. Do NOT breach the 20,000
  limit, and do NOT cut load-bearing prose to chase a net-down.
  The worked-example section is cited through eval 026 — no eval
  is un-cited.
- Do NOT re-audit check-size.sh, check-verify-fails.sh, verify.sh, check-frontmatter.py, route-test.py, the plugin test, the router commands, or the round-17/18/19/20/21/22/23/24/25/26/27/28/29/30/31/32/33/34/35/36/37/38/39/40/41 checker/probe pairs — all audited/clean/fixed. Do NOT re-audit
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
  thirty-seven rounds. Do not re-stage it; do not substitute
  another agent CLI; run it the moment a credential exists, and
  record a failure as a finding if the agent fails.
- Mattpocock #1475's closed date (round 40: 2026-12-05T09:45:41Z)
  was NOT re-verified by direct fetch this round either — the
  core API rate limit was at 0 (reset 2026-12-05T17:31:46
  Tehran). Two separate search results now return the same
  closed date for #1475, which corroborates it, but the direct
  re-fetch is still owed — run it after the reset. The search
  endpoint's `sort=closed` order is still not trustworthy for
  "most recently closed" — judge by closed date, not by search
  order. The PR-filter lesson from round 22 still stands:
  filter PRs out of the newest-open query (this round it was
  done from the start and the values came back right first
  time). #306's work has still not landed (the f72828b diff
  contains no #306 content) — keep watching the next fetch: if
  it lands, re-read the changed files and re-score honestly.
- The `benchmark-exec/` anomaly is now thirty-seven rounds old.
  It is another agent's work and must not be deleted on this
  loop's authority, but every round it stays it risks being
  shipped inside the skill folder (the round-6 clean-install
  test copied it along, and round 40's did too). Flag it every
  round until the parent decides.
- Scoring discipline that worked again: fetch the clones live and
  compare HEADs first — when nothing moved, the round-2 scores
  stand as verified, and the round's effort goes into depth
  instead of re-reading unchanged files. When something DOES
  move, read the full diff and score the changed lines by
  content. The repo slugs for the open-issue check come from the
  clone remotes (mattpocock/skills, obra/superpowers,
  anthropics/skills, addyosmani/agent-skills,
  janestreet/agent_skills) — a guessed slug returns a wrong
  count or nothing, so always take them from
  `git remote get-url`.
- Path discipline: the frontmatter checker is
  `scripts/check-frontmatter.py` (there is no `.sh`), and the
  plugin test is `plugins/test-quality-fix-plugin.mjs` (not
  under `plugins/quality-fix/`). Recorded again so round 43
  does not re-learn them.
- CHAINING: this coordinator runs at depth 1 and CAN spawn the
  round-43 coordinator itself — it has done so (child runs at
  depth 2 and cannot spawn further; the round-43 coordinator
  must report its blocker to the parent with the updated brief
  instead of waiting). The updated brief carries the
  execution-risk go-ahead ask FIRST: the round-43 coordinator
  must not build or run rigs, probes, or the sweep until the
  user has said yes in plain words. It also carries the
  mattpocock movement (remote HEAD f72828b, local clone left at
  72188b2), the #1377/#1475 direct re-fetch owed after the core
  API reset (2026-12-05T17:31:46 Tehran), and the benchmark
  cadence note (watchdog: next benchmark due at round 42 —
  the watchdog owns that decision).
