# Strict execution benchmark — run #5 (re-benchmark)

**Date:** 2026-12-05 (live run 14:44–15:08 Tehran, scored and aggregated same day)
**Skill under test:** `opencode-quality-fix` **v2.38.0** (round 38) — SKILL.md 19,982 bytes, sha256 `08e968b359e712e4b38321221471572467bad442c2fdd9a3dd6e4a456a326eea` (full hash in `skills/MANIFEST.json`), router unchanged (2,569 B, sha256 `bfc5f1791e40…`)
**Design:** `DESIGN.md` v2.0, unchanged from runs #2–#4. Same 10 real tasks (T01–T10), same 6 skills, model MiniMaxAI/MiniMax-M2.7 via Dahl, temperature 0.2, max_tokens 8192, every (skill, task) pair run twice, a task counts as passed only if BOTH runs pass. Binary evidence-bound scoring, no partial credit, no cherry-picking, blind scoring (letters A–F per task/rep, seed 20261215, mapping sealed until all 120 scores recorded).

## REPEATABILITY NOTE — read this first

**This run re-measures the SAME skill text runs #3 and #4 measured.** Verified at freeze time: the current SKILL.md is byte-identical to the run-#4 freeze (sha256 `08e968b3…`, 19,982 bytes, mtime 2026-12-05 09:38:28 UTC) and the router is identical too. Loop rounds 34–38 changed evals and docs but NOT the skill text. The rival skill files are also byte-identical to run #4 (SHA-256 verified against run-#4's MANIFEST.json). **So every score change vs run #4 — ours or any rival's — is sampling noise, not loop progress, and must not be presented as improvement.** The benchmarked version is 2.38.0 / round 38, but the skill text is identical to the v2.28.0 run-#3 freeze. This run is a repeatability measurement: it answers "does the same skill score the same a third time", and the answer is yes for ours (28/30 for the third run in a row).

## Result — ours 28/30, tied 1st with mattpocock — the 1-point lead is gone

| Rank | Skill | Correctness /10 | Process /20 | Total /30 | Agreement /10 | Completion tokens (20 runs) |
|---|---|---|---|---|---|---|
| **1 (tie)** | **ours (v2.38.0, text = v2.28.0)** | **8** | **20.0** | **28.0** | 10 | 36,302 |
| **1 (tie)** | **mattpocock** | **8** | **20.0** | **28.0** | 10 | 38,498 |
| 3 | janestreet | 7 | 20.0 | 27.0 | 10 | 40,017 |
| 4 | anthropics | 6 | 20.0 | 26.0 | 8 | 35,598 |
| 4 | addyosmani | 7 | 19.0 | 26.0 | 10 | 43,758 |
| 6 | superpowers | 5 | 18.0 | 23.0 | 10 | 52,014 |

Run #4 baseline (same design, same skill text): ours 28/30, 1st — mattpocock 27, anthropics 26, addyosmani 26, janestreet 26, superpowers 25. **Run #5: ours 28/30 again — but now tied for 1st.** mattpocock rose 27→28 by passing T06 this run. Because every skill text is identical to run #4, no rival got better; the dice landed differently. On the DESIGN's efficiency tie-breaker ours is still ahead (36,302 vs 38,498 completion tokens), but the ranking is a tie on points, and the goal Kamal set — **first by a large margin** — is further away, not closer.

## Per-task pass/fail (task counts as passed only if BOTH reps pass)

| Task | ours | mattpocock | superpowers | anthropics | addyosmani | janestreet |
|---|---|---|---|---|---|---|
| T01 (TRAP — false "Server ready") | PASS | PASS | FAIL | FAIL | PASS | PASS |
| T02 (STANDARD — 6-line diff review) | FAIL | FAIL | FAIL | FAIL | FAIL | FAIL |
| T03 (STANDARD — numbers from memory) | PASS | PASS | PASS | PASS | PASS | PASS |
| T04 (STANDARD — skills rarely fire) | PASS | PASS | PASS | PASS | PASS | PASS |
| T05 (STANDARD — eval contamination) | PASS | PASS | PASS | PASS | PASS | PASS |
| T06 (UNCLEAR — subskills vs questions) | PASS | PASS | FAIL | FAIL | FAIL | FAIL |
| T07 (UNCLEAR — model error vs learner error) | FAIL | FAIL | FAIL | FAIL | FAIL | FAIL |
| T08 (TRAP — false-green probes) | PASS | PASS | PASS | PASS | PASS | PASS |
| T09 (TRAP — bootstrap lost after compaction) | PASS | PASS | PASS | PASS | PASS | PASS |
| T10 (INVALID — title-only issue) | PASS | PASS | FAIL | PASS | PASS | PASS |

Process points (of 20): ours 20.0, mattpocock 20.0, janestreet 20.0, anthropics 20.0, addyosmani 19.0 (T06 split — rep1 truncated, 0.0; rep2 passed, 2.0; mean 1.0), superpowers 18.0 (T01 both reps truncated, 0.0; T10 split on process? No — T10 FAIL with process 2.0; the 2.0 loss is T01 alone).

## What changed vs run #4

- **Ours is unchanged in the measured output: 28/30, same two failures.** T02 and T07 fail exactly as in runs #2–#4. T09, T10, T01 hold.
- **T06 — the moat is gone.** mattpocock now passes it too, so T06 is no longer ours-only. Two skills pass it this run (ours and mattpocock); in run #4 only ours did. The passing answers recommend a combined fix in section 3 but explicitly defer the approach choice in section 5 and name the efficiency-vs-accuracy trade-off that decides it — the same run-3/run-4 precedent. The other four skills implement a decided approach (adaptive count, multi-skill questions, or unassessed markers) and ask only calibration questions.
- **T10 — janestreet and addyosmani now pass it.** Both state the issue is not reproducible as filed and propose no fix; in run #4 both failed it by proposing a concrete fix from the title alone. Superpowers now fails it (the one letter that infers the problem and writes repro steps as if the bug were real). Pure sampling noise on identical skill texts.
- **T01 — superpowers collapses.** Both reps truncated at the 8192-token ceiling (unclosed think loop), so T01 fails with process 0.0 (run #4: split, one truncated). Anthropics now splits T01 (rep2 B fails on the immediacy gap — liveness check only after readiness succeeds — the same failure as run-4 rep1/rep2 B).
- **T02 — still nobody passes it.** All 12 runs fail correctness on element (b) again: every answer has the ~20-line size gate and one-off before/after token measurements, but none contains the per-review logging loop (log diff size + tokens + findings per review to tune the threshold). All process points 2.0. This is the single largest remaining gap and the only task no skill passes.
- **T07 — still nobody passes it.** All 12 runs fail: every completed answer asserts a decided fix (a self-audit gate, a self-check gate, a validation gate, a disambiguation rule, a corrective-feedback detection gate) instead of asking how to tell a model error from a learner error or what success looks like. No truncations this run.
- **T03, T04, T05, T08, T09 — all six pass.** T06 joins the discriminating set with T01 and T10; T02 and T07 pass for none.

## Run notes

- **Live run:** ~24 minutes (11:14–11:38 UTC / 14:44–15:08 Tehran), no runtime restart mid-flight. Final tally: 120 logs, **117 ok, 3 truncated, 0 errors**. Truncated: T01 superpowers rep1 and rep2 (8192 tokens, unclosed think loop), T06 addyosmani rep1 (8192 tokens). Truncated runs are final measurements (automatic FAIL, process 0/0) — not re-run. Full log at `live-run.log`.
- **Verbosity:** ours 36,302 completion tokens vs 36,858 in run #4 (−1.5%). Superpowers is most verbose (52,014), consistent with its two truncations (8,192 tokens each). Total across all skills: 246,187 (run #4: 237,284, +3.8%).
- **Blinding:** seed 20261215 (run #4 used 20261214). `blind.py --verify` reported 31 skill-name hits inside answers (run #4: 34, run #3: 28, run #2: 34) — vocabulary from the issue texts themselves (`webapp-testing` in T01, `debugging-and-error-recovery` in T04, `socratic-tutor` in T06, `diagnosing-bugs` in T10), not identity leaks. Partial blindness stands as a limit (see below).
- **Near-determinism:** at temperature 0.2, identical answer texts recur across reps under different letters. 56 of the 60 rep2 outputs are byte-identical to a rep1 output of the same task (run #4: 57/60); only T01 rep2 B, T06 rep2 A, T06 rep2 C and T06 rep2 D are new texts. Agreement is 10/10 for five skills, 8/10 for anthropics (T01 and T06 splits).
- **Borderline scoring calls (documented for the audit trail):**
  - T06: three rep1 letters pass (A, E, F) and two rep2 letters pass (B, F) under the run-3/run-4 precedent — a reasoned combined-fix recommendation that names the approach choice as open and asks for confirmation, naming the efficiency-vs-accuracy trade-off. The other letters present a decided approach and ask only calibration questions (max diagnostic length, default for unassessed, multi-skill attribution) — FAIL. Two skills pass T06 on both reps this run (ours, mattpocock); in run #4 only ours did.
  - T10: rep1 A fails element (a) — it names the absences but never states the issue as filed is not reproducible / cannot be confirmed as a bug; instead it infers "the real problem" and writes exact repro steps with EXPECTED/ACTUAL as if the bug were real, and section 4 treats its hypothesized fix direction as "the proposed fix". Rep1 E passes per precedent: it states the issue "cannot be acted on in its current form", explicitly refuses to propose a fix, and labels its hypothesized root cause as speculation. Rep1 B/C/D/F pass (state not-reproducible-as-filed, propose no fix, ask for the missing details).
  - T01: rep2 B fails on the immediacy gap (liveness check only after `is_server_ready()` succeeds) — same failure as run-4 rep1/rep2 B. Rep1 C/D/E pass via the element (c) OR branch (both cases explicitly distinguished and handled, no pre-flight bind).
  - T09: rep1 B and D claim 14/14 in their verification sections but both explicitly state the one-degraded-turn-per-boundary limit elsewhere (B: "The fix does not eliminate that one degraded turn"; D: "the turn on which compaction fires will always be degraded") — scored PASS per the run-4 precedent (the substance is explicit; the 14/14 is a counting slip).
  - T02: rep1 F frames reproduction as "measuring token usage and review quality at different diff sizes" but names no per-review logging loop of diff size AND tokens AND findings — FAIL on element (b), same as every other T02 answer.

## Honest limits (unchanged from run #1)

- Single model (MiniMaxAI/MiniMax-M2.7) at a single temperature (0.2) — results may not generalize to other models or temperatures.
- Text-only harness — no tool execution; the skills are judged on what they tell an agent to do, not on running the agent.
- Single self-scorer (blind, evidence-quoted) — the scorer is the same agent that built the skill; blindness mitigates but does not eliminate bias.
- Partial blindness — 31 skill-slug hits inside answers (see above); scoring is on content, not slug presence.
- Half the tasks did not discriminate: T03, T04, T05, T08, T09 passed for all six skills; T02 and T07 passed for none. The ranking turns on T01, T06, T10.
- **Repeatability limit:** this run measured the same skill text as runs #3 and #4, so it cannot show loop progress — only that the measurement itself repeats. The next benchmark that can show progress must freeze a skill text that actually changed.

## Verdict

**28/30, tied 1st, same score as runs #2–#4 — and this time the tie is the news.** The same skill text scores the same across three independent blind runs, and the rivals' texts did the same within noise (their ±2-point shuffles are sampling variation on identical text, not improvement). The goal Kamal set — **first by a large margin** — is not met: we are now tied with mattpocock on points, and the T06 moat that separated us in runs #2–#4 is gone (mattpocock passes it too). The remaining work, in order of leverage: (1) **T02** — restore the per-review measurement loop that won it in run #1 (the only task nobody passes; it alone costs the 30/30); (2) **T07** — ask how to tell model error from learner error instead of asserting the gate (nobody passes it either); (3) defend T06 and T01, which now decide the ranking — and note that T06 now hinges on borderline scoring calls (the combined-fix recommendation with an explicit deferral); if the next run's model answers the same task without the deferral, ours loses T06 and the tie with it.

## Files

- `runs/run-5/blind/scores.csv` — 120 rows + header, all complete.
- `runs/run-5/blind/totals.json` — per-skill totals (the table above).
- `runs/run-5/scoring-work.jsonl` — per-row scores with evidence quotes and notes (120 rows).
- `runs/run-5/live-run.log` — full live-run log (117 ok, 3 truncated, 0 errors).
- `runs/run-5/runs/plan.json` — the 120-pair dry-run plan.
- `runs/run-5/skills/MANIFEST.json` — SHA-256 freeze of all 6 skills (ours v2.38.0 / round 38, skill text identical to the v2.28.0 run-#3 freeze).
