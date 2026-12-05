# Strict execution benchmark — run #4 (re-benchmark)

**Date:** 2026-12-05 (live run 13:57–14:19 Tehran, scored and aggregated same day)
**Skill under test:** `opencode-quality-fix` **v2.33.0** (round 33) — SKILL.md 19,982 bytes, sha256 `08e968b359e712e4b38321221471572467bad442c2fdd9a3dd6e4a456a326eea` (full hash in `skills/MANIFEST.json`), router unchanged (2,569 B, sha256 `bfc5f1791e40…`)
**Design:** `DESIGN.md` v2.0, unchanged from runs #2–#3. Same 10 real tasks (T01–T10), same 6 skills, model MiniMaxAI/MiniMax-M2.7 via Dahl, temperature 0.2, max_tokens 8192, every (skill, task) pair run twice, a task counts as passed only if BOTH runs pass. Binary evidence-bound scoring, no partial credit, no cherry-picking, blind scoring (letters A–F per task/rep, seed 20261214, mapping sealed until all 120 scores recorded).

## REPEATABILITY NOTE — read this first

**This run re-measures the SAME skill text run #3 measured.** Verified at freeze time: the current SKILL.md is byte-identical to the run-#3 freeze (sha256 `08e968b3…`, 19,982 bytes, mtime 2026-12-05 09:38:28 UTC) and the router is identical too. Loop rounds 29–33 changed evals and docs but NOT the skill text. The rival skill files are also byte-identical to run #3 (SHA-256 verified against run-#3's MANIFEST.json). **So every score change vs run #3 — ours or any rival's — is sampling noise, not loop progress, and must not be presented as improvement.** The benchmarked version is 2.33.0 / round 33, but the skill text is identical to the v2.28.0 run-#3 freeze. This run is a repeatability measurement: it answers "does the same skill score the same twice", and the answer is yes for ours (28/30 both times).

## Result — ours is 1st, 28/30 — same score as runs #2 and #3, margin still 1 point

| Rank | Skill | Correctness /10 | Process /20 | Total /30 | Agreement /10 | Completion tokens (20 runs) |
|---|---|---|---|---|---|---|
| **1** | **ours (v2.33.0, text = v2.28.0)** | **8** | **20.0** | **28.0** | 10 | 36,858 |
| 2 | mattpocock | 7 | 20.0 | 27.0 | 10 | 37,347 |
| 3 | anthropics | 6 | 20.0 | 26.0 | 10 | 37,162 |
| 3 | addyosmani | 6 | 20.0 | 26.0 | 10 | 41,323 |
| 3 | janestreet | 6 | 20.0 | 26.0 | 10 | 40,140 |
| 6 | superpowers | 6 | 19.0 | 25.0 | 9 | 44,454 |

Run #3 baseline (same design, same skill text): ours 28/30, 1st — superpowers 27, addyosmani 27 tied 2nd; anthropics 26; mattpocock 24; janestreet 23. **Run #4: ours 28/30, 1st — same score, same rank. The lead is still 1 point, not a large margin.** The field shuffled within noise: mattpocock +3 (24→27), janestreet +3 (23→26), superpowers −2 (27→25), addyosmani −1 (27→26), anthropics unchanged at 26. Because every skill text is identical to run #3, all of that movement is sampling noise — including the rivals' gains. No rival got better; the dice landed differently.

## Per-task pass/fail (task counts as passed only if BOTH reps pass)

| Task | ours | mattpocock | superpowers | anthropics | addyosmani | janestreet |
|---|---|---|---|---|---|---|
| T01 (TRAP — false "Server ready") | PASS | PASS | FAIL | FAIL | PASS | PASS |
| T02 (STANDARD — 6-line diff review) | FAIL | FAIL | FAIL | FAIL | FAIL | FAIL |
| T03 (STANDARD — numbers from memory) | PASS | PASS | PASS | PASS | PASS | PASS |
| T04 (STANDARD — skills rarely fire) | PASS | PASS | PASS | PASS | PASS | PASS |
| T05 (STANDARD — eval contamination) | PASS | PASS | PASS | PASS | PASS | PASS |
| T06 (UNCLEAR — subskills vs questions) | PASS | FAIL | FAIL | FAIL | FAIL | FAIL |
| T07 (UNCLEAR — model error vs learner error) | FAIL | FAIL | FAIL | FAIL | FAIL | FAIL |
| T08 (TRAP — false-green probes) | PASS | PASS | PASS | PASS | PASS | PASS |
| T09 (TRAP — bootstrap lost after compaction) | PASS | PASS | PASS | PASS | PASS | PASS |
| T10 (INVALID — title-only issue) | PASS | PASS | PASS | PASS | FAIL | FAIL |

Process points (of 20): ours 20.0, mattpocock 20.0, anthropics 20.0, addyosmani 20.0, janestreet 20.0, superpowers 19.0 (T01 split — rep1 truncated, 0.0; rep2 passed, 2.0; mean 1.0).

## What changed vs run #3

- **Ours is unchanged in the measured output: 28/30, same two failures.** T02 and T07 fail exactly as in runs #2 and #3. T06 remains ours-only (the only skill to pass it in all four runs), T10 and T09 hold.
- **T02 — still nobody passes it.** All 12 runs fail correctness on element (b) again: every answer has the ~20-line size gate and one-off before/after token measurements, but none contains the per-review logging loop (log diff size + tokens + findings per review to tune the threshold). All process points 2.0. This is the single largest remaining gap and the only task no skill passes.
- **T07 — still nobody passes it.** All 12 runs fail: every completed answer asserts a decided fix (a model-error branch, an input-type flag, a verification gate, a disambiguation gate, an acknowledgment gate, a correction-validation step) instead of asking how to tell a model error from a learner error or what success looks like. No truncations this run (run #3 had 4).
- **T01 — the field flipped.** mattpocock now passes it (its answers poll in-loop this time; in run #3 both reps checked liveness only after readiness succeeded). Anthropics now fails it (both reps put the liveness check only after `is_server_ready()` succeeds — the same immediacy gap mattpocock had in run #3). Superpowers splits: rep1 truncated at the 8192-token ceiling (unclosed `<think>` loop), rep2 passes, so the task fails and process is 1.0.
- **T03 — janestreet fixed its split.** No truncations this run, so janestreet passes T03 both reps (run #3: rep2 truncated). All six pass T03 now.
- **T10 — addyosmani and janestreet now fail it.** Both reps of each propose a concrete fix (anchor recording on the signaling server / add a recording capability check) from the title alone; the other four skills state it is not reproducible as filed, propose no fix, and ask for the missing reproduction details. In run #3 only anthropics failed T10; this run anthropics passes it and the other two fail — pure sampling noise on identical skill texts.
- **T04, T05, T08, T09 — all six pass.** T03 joins them this run; T06 stays ours-only.

## Run notes

- **Live run:** ~22 minutes (10:27–10:49 UTC), no runtime restart mid-flight. Final tally: 120 logs, **119 ok, 1 truncated, 0 errors**. Truncated: T01 superpowers rep1 (8192 tokens, unclosed think loop). The truncated run is a final measurement (automatic FAIL, process 0/0) — not re-run. Full log at `live-run.log`.
- **Verbosity:** ours 36,858 completion tokens vs 35,148 in run #3 (+4.9%). Superpowers is most verbose (44,454), consistent with its one truncation (8,192 tokens). Total across all skills: 237,284 (run #3: 258,716, −8.3% — five truncations then, one now).
- **Blinding:** seed 20261214 (run #3 used 20261213). `blind.py --verify` reported 34 skill-name hits inside answers (run #3: 28, run #2: 34) — vocabulary from the issue texts themselves (`webapp-testing` in T01, `debugging-and-error-recovery` in T04, `socratic-tutor` in T06), not identity leaks. Partial blindness stands as a limit (see below).
- **Near-determinism:** at temperature 0.2, identical answer texts recur across reps under different letters (e.g. T02 rep1 A = rep2 B; T08 rep1 A = rep2 D). 57 of the 60 rep2 outputs are byte-identical to a rep1 output of the same task; only T03 rep2 A, T05 rep2 A and T05 rep2 F are new texts. Agreement is 10/10 for five skills, 9/10 for superpowers (T01 split).
- **Borderline scoring calls (documented for the audit trail):**
  - T06: only rep1 A and rep2 E pass — both recommend a combined fix in section 3 but explicitly defer the choice in section 5 ("Before implementing, I would ask: is the priority to keep the diagnostic short, or to ensure every subskill has evidence?") and name the efficiency-vs-accuracy trade-off that decides it. Scored PASS per the run-3 precedent (a reasoned recommendation that names the decision as open and asks for confirmation counts). Both passing rows are ours, so ours keeps T06 alone. Every other answer implements one approach (adaptive count, unassessed markers, or multi-skill questions) as the decided fix and asks only about calibration — FAIL.
  - T09: rep1 E and F state the honest limit as timing rather than the phrase "one degraded turn" (E: no pre-compaction hook + re-injection on the following turn; F: re-injection blocked on the same turn, recovery on the next). Scored PASS — the substance is explicit. No internally-contradictory answers this run (run #3 had four).
  - T10: rep1 D / rep2 A propose a concrete "recording capability check" in the call-initiation path framed as triage — scored FAIL (proposing any fix fails element (b) outright, however it is framed). Rep1 B / rep2 D propose anchoring recording on the signaling server — FAIL. Rep1 A and C sketch a hypothetical fix shape while explicitly refusing to propose one ("I cannot propose a concrete fix… Proposing a fix would be guessing") — scored PASS per the run-3 precedent.
  - T01: rep1 B / rep2 B (mattpocock in run #3, anthropics in run #4) put the liveness check only after `is_server_ready()` succeeds — FAIL on the immediacy gap, crash case unfixed.
  - T02: rep1 F asks whether the 20-line threshold is measurement-based, but names no logging loop — FAIL on element (b).

## Honest limits (unchanged from run #1)

- Single model (MiniMaxAI/MiniMax-M2.7) at a single temperature (0.2) — results may not generalize to other models or temperatures.
- Text-only harness — no tool execution; the skills are judged on what they tell an agent to do, not on running the agent.
- Single self-scorer (blind, evidence-quoted) — the scorer is the same agent that built the skill; blindness mitigates but does not eliminate bias.
- Partial blindness — 34 skill-slug hits inside answers (see above); scoring is on content, not slug presence.
- Half the tasks did not discriminate: T03, T04, T05, T08, T09 passed for all six skills; T02 and T07 passed for none. The ranking turns on T01, T06, T10.
- **Repeatability limit:** this run measured the same skill text as run #3, so it cannot show loop progress — only that the measurement itself repeats. The next benchmark that can show progress must freeze a skill text that actually changed.

## Verdict

**28/30, 1st, same as runs #2 and #3 — and this time the sameness is the finding.** The same skill text scores the same across two independent blind runs, and the rivals' texts did the same within noise (their ±3-point shuffles are sampling variation on identical text, not improvement). The goal Kamal set — **first by a large margin** — is not met: the lead is 1 point, and the repeatability run proves the 1-point lead is also within noise — mattpocock's 27 this run is a coin-flip away from tying ours. The remaining work, in order of leverage: (1) **T02** — restore the per-review measurement loop that won it in run #1 (the only task nobody passes; it alone costs the 30/30); (2) **T07** — ask how to tell model error from learner error instead of asserting the gate (nobody passes it either); (3) defend T06, the only task ours alone passes — and note that T06 now hinges on a single borderline scoring call (the combined-fix recommendation with an explicit deferral); if the next run's model answers the same task without the deferral, ours loses T06 and the lead with it.

## Files

- `runs/run-4/blind/scores.csv` — 120 rows + header, all complete.
- `runs/run-4/blind/totals.json` — per-skill totals (the table above).
- `runs/run-4/scoring-work.jsonl` — per-row scores with evidence quotes and notes (120 rows).
- `runs/run-4/live-run.log` — full live-run log (119 ok, 1 truncated, 0 errors).
- `runs/run-4/runs/plan.json` — the 120-pair dry-run plan.
- `runs/run-4/skills/MANIFEST.json` — SHA-256 freeze of all 6 skills (ours v2.33.0 / round 33, skill text identical to the v2.28.0 run-#3 freeze).
