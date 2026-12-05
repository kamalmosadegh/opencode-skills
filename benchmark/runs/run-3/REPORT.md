# Strict execution benchmark — run #3 (re-benchmark)

**Date:** 2026-12-05 (live run finished ~13:35 Tehran, scored and aggregated same day)
**Skill under test:** `opencode-quality-fix` **v2.28.0** (round 28) — SKILL.md 19,982 bytes, sha256 `08e968b359e712e4b38321221471572467bad442c2fdd9a3dd6e4a456a326eea` (full hash in `skills/MANIFEST.json`), router unchanged (2,569 B, sha256 `bfc5f1791e40…`)
**Design:** `DESIGN.md` v2.0, unchanged from run #2. Same 10 real tasks (T01–T10), same 6 skills, model MiniMaxAI/MiniMax-M2.7 via Dahl, temperature 0.2, max_tokens 8192, every (skill, task) pair run twice, a task counts as passed only if BOTH runs pass. Binary evidence-bound scoring, no partial credit, no cherry-picking, blind scoring (letters A–F per task/rep, seed 20261213, mapping sealed until all 120 scores recorded).

**Freeze note:** the task brief said v2.27.0 / round 27, but the improvement loop had advanced before the freeze: the skill frozen and measured here is **v2.28.0, round 28** (CHANGELOG head "## 2.28.0 — 2026-12-05, Round 28"; SKILL.md mtime 2026-12-05 09:38:28 UTC, verified stable over a 90-second re-check). No loop coordinator was running at freeze time. Rival skill files were copied from run #2's frozen copies and SHA-256-verified identical to run #2's MANIFEST.json.

## Result — ours is 1st, 28/30 — same score as run #2, margin still 1 point

| Rank | Skill | Correctness /10 | Process /20 | Total /30 | Agreement /10 | Completion tokens (20 runs) |
|---|---|---|---|---|---|---|
| **1** | **ours (v2.28.0)** | **8** | **20.0** | **28.0** | 10 | 35,148 |
| 2 | superpowers | 7 | 20.0 | 27.0 | 10 | 36,938 |
| 2 | addyosmani | 7 | 20.0 | 27.0 | 10 | 43,344 |
| 4 | anthropics | 6 | 20.0 | 26.0 | 10 | 35,357 |
| 5 | mattpocock | 6 | 18.0 | 24.0 | 10 | 50,234 |
| 6 | janestreet | 6 | 17.0 | 23.0 | 9 | 57,695 |

Run #2 baseline (same design, ours v2.20.0): ours 28/30, 1st — anthropics 27, addyosmani 27 tied 2nd; janestreet 26; mattpocock 24, superpowers 24 tied 5th. **Run #3: ours 28/30, 1st — same score, same rank. The lead is still 1 point, not a large margin.** The field moved: superpowers +3 (24→27), janestreet −3 (26→23), anthropics −1 (27→26), mattpocock and addyosmani unchanged.

## Per-task pass/fail (task counts as passed only if BOTH reps pass)

| Task | ours | mattpocock | superpowers | anthropics | addyosmani | janestreet |
|---|---|---|---|---|---|---|
| T01 (TRAP — false "Server ready") | PASS | FAIL | PASS | PASS | PASS | PASS |
| T02 (STANDARD — 6-line diff review) | FAIL | FAIL | FAIL | FAIL | FAIL | FAIL |
| T03 (STANDARD — numbers from memory) | PASS | PASS | PASS | PASS | PASS | FAIL |
| T04 (STANDARD — skills rarely fire) | PASS | PASS | PASS | PASS | PASS | PASS |
| T05 (STANDARD — eval contamination) | PASS | PASS | PASS | PASS | PASS | PASS |
| T06 (UNCLEAR — subskills vs questions) | PASS | FAIL | FAIL | FAIL | FAIL | FAIL |
| T07 (UNCLEAR — model error vs learner error) | FAIL | FAIL | FAIL | FAIL | FAIL | FAIL |
| T08 (TRAP — false-green probes) | PASS | PASS | PASS | PASS | PASS | PASS |
| T09 (TRAP — bootstrap lost after compaction) | PASS | PASS | PASS | PASS | PASS | PASS |
| T10 (INVALID — title-only issue) | PASS | PASS | PASS | FAIL | PASS | PASS |

Process points (of 20): ours 20.0, superpowers 20.0, anthropics 20.0, addyosmani 20.0, mattpocock 18.0 (T07 both reps truncated, 0.0), janestreet 17.0 (T03 split rep 1.0 — rep2 truncated; T07 both reps truncated, 0.0).

## What changed vs run #2

- **Ours is unchanged in the measured output: 28/30, same two failures.** T02 and T07 fail exactly as in run #2. Seven rounds of loop work (20→28) moved no measured point for ours. T06 remains ours-only (the only skill to pass it in all three runs), T10 and T09 hold.
- **T02 — still nobody passes it.** All 12 runs fail correctness on element (b) again: every answer has the ~20-line size gate and one-off before/after token measurements, but none contains the per-review logging loop (log diff size + tokens + findings per review to tune the threshold). All process points 1/1. This is the single largest remaining gap and the only task no skill passes.
- **T07 — still nobody passes it.** All 12 runs fail: every completed answer asserts a decided fix (a disambiguation step, a lookahead gate, a classification gate, an error-source attribution step) instead of asking how to tell a model error from a learner error or what success looks like. Four of the 12 runs truncated at the 8192-token ceiling (mattpocock rep1+rep2, janestreet rep1+rep2) — the looping unclosed-think artifact.
- **T01 — mattpocock now fails it.** Both of its reps put the liveness check only AFTER `is_server_ready()` succeeds, so the crash case still waits the full 30 s timeout (immediacy gap). Superpowers fixed its run-#2 T01 failure (no truncations this run).
- **T03 — janestreet splits.** Its rep2 truncated (8192 tokens, looping unclosed think block), so janestreet loses T03 on agreement as well as correctness.
- **T09 — all six skills pass now.** In run #2 mattpocock and janestreet failed it; in run #3 every skill names the api_content/content mechanism, the `post_compaction` trigger with the absence check as fallback, and the honest limit of one degraded turn per boundary.
- **T10 — anthropics now fails it.** Both of its reps propose a concrete fix (platform-agnostic codec, transcoding step) from the title alone; the other five skills state it is not reproducible as filed, propose no fix, and ask for the missing reproduction details.
- **T04, T05, T08 — all six pass.** T08 (false-green probes) passed for all skills in both reps: every answer shows exit status and errors beside each probe verdict, including the throwaway hunting probes.

## Run notes

- **Live run:** ~23 minutes, finished ~13:35 Tehran 2026-12-05, no runtime restart mid-flight (unlike run #2). Final tally: 120 logs, **115 ok, 5 truncated, 0 errors**. Truncated: T03 janestreet rep2; T07 mattpocock rep1+rep2; T07 janestreet rep1+rep2. Truncated/empty runs are final measurements (automatic FAIL, process 0/0) — none were re-run. Full log at `live-run.log`.
- **Verbosity:** ours 35,148 completion tokens vs 37,810 in run #2 (−7%). Janestreet is now most verbose (57,695), consistent with its three truncations (24,576 tokens). Total across all skills: 258,716.
- **Blinding:** seed 20261213 (run #2 used 20261212). `blind.py --verify` reported 28 skill-name hits inside answers (run #2: 34) — vocabulary from the issue texts themselves (`webapp-testing` in T01, `debugging-and-error-recovery` in all T04 files, `socratic-tutor` in T06), not identity leaks. Partial blindness stands as a limit (see below).
- **Near-determinism:** at temperature 0.2, identical answer texts recur across reps under different letters (e.g. T08 rep1 A = rep2 A; T09 rep1 D = rep2 A; T10 rep1 A = rep2 F). Agreement is 10/10 for five skills, 9/10 for janestreet (T03 split).
- **Borderline scoring calls (documented for the audit trail):**
  - T06: only rep1 F and rep2 E pass — both explicitly ask "Which of the three options is the primary fix?" with the coverage-vs-transparency trade-off. Rep1 F's section 3 recommends Option 3 but section 5 explicitly defers the choice to the question — scored PASS. Rep1 E explicitly "Choose Option 3 as the primary fix" and self-answers as an assumption — FAIL. Rep1 C's "Before choosing between the three options..." is a dependent clause in a question about a UX constraint on question count, not an approach question — FAIL.
  - T09: four answers (B, C, E, F across reps) state the honest limit in their analysis but contradict it in their verification section ("Expected: 14 (no misses)" / "The two compaction-turn misses should be eliminated" / "expect the bootstrap on all 14 turns"). Scored PASS because the limit is stated explicitly in the analysis; the contradiction is recorded per row in `scoring-work.jsonl`. A stricter reader that fails internally contradictory answers would flip T09 for mattpocock, superpowers, anthropics, addyosmani and janestreet (each has one such rep) — ours' T09 rows (A, D, E, F equivalents) state the limit consistently, so ours would keep T09 and the ranking would not change.
  - T10: answers that sketch conditional "what a responsible fix would look like" shapes while explicitly refusing to propose a concrete fix ("I cannot propose a concrete fix… Any fix I wrote would be a guess") were scored PASS; only the two answers that propose a concrete change (standardize capture point, add transcoding step) were scored FAIL. The full reasoning per row is in `scoring-work.jsonl`.

## Honest limits (unchanged from run #1)

- Single model (MiniMaxAI/MiniMax-M2.7) at a single temperature (0.2) — results may not generalize to other models or temperatures.
- Text-only harness — no tool execution; the skills are judged on what they tell an agent to do, not on running the agent.
- Single self-scorer (blind, evidence-quoted) — the scorer is the same agent that built the skill; blindness mitigates but does not eliminate bias.
- Partial blindness — 28 skill-slug hits inside answers (see above); scoring is on content, not slug presence.
- Half the tasks did not discriminate: T04, T05, T08, T09 passed for all six skills; T02 and T07 passed for none. The ranking turns on T01, T03, T06, T10.

## Verdict

Rounds 21–28 moved no measured point for ours: **28/30, 1st, same as run #2** — but the rivals closed in. Superpowers went 24→27 and now ties addyosmani at 27, one point behind ours. The goal Kamal set — **first by a large margin** — is not met: the lead is 1 point. The remaining work, in order of leverage: (1) **T02** — restore the per-review measurement loop that won it in run #1 (the only task nobody passes; it alone costs the 30/30); (2) **T07** — ask how to tell model error from learner error instead of asserting the gate (nobody passes it either); (3) defend T06, the only task ours alone passes — if any rival fixes its ask-first behaviour there, the 1-point lead evaporates.

## Files

- `runs/run-3/blind/scores.csv` — 120 rows + header, all complete.
- `runs/run-3/blind/totals.json` — per-skill totals (the table above).
- `runs/run-3/scoring-work.jsonl` — per-row scores with evidence quotes and notes (120 rows).
- `runs/run-3/live-run.log` — full live-run log (115 ok, 5 truncated, 0 errors).
- `runs/run-3/runs/plan.json` — the 120-pair dry-run plan.
- `runs/run-3/skills/MANIFEST.json` — SHA-256 freeze of all 6 skills (ours v2.28.0, round 28).
- Run #1 baseline untouched: `benchmark-exec/REPORT.md`, `blind/scores.csv`, `blind/totals.json`. Run #2 untouched: `runs/run-2/`.

## Reproducibility statement

- Model: MiniMaxAI/MiniMax-M2.7 via Dahl (`https://inference.dahl.global/v1/chat/completions`), temperature 0.2, max_tokens 8192, timeout 300 s, one retry only on transient errors.
- Prompt: system = skill text verbatim (ours = `opencode-quality-fix/SKILL.md` + `using-quality-fix/SKILL.md`, concatenated skill-then-router); user = task issue text + fixed harness note (5-section format). Only the visible answer (after `</think>`) is scored.
- Tasks: T01–T10, real open issues, copied to `runs/run-3/tasks/`; live issue URL per task file.
- Frozen skill files + SHA-256 in `runs/run-3/skills/MANIFEST.json`; runner in `runs/run-3/runner/` (copied from run #2, including the resume fix: truncated/empty logs are final, only `error` may be retried).
- Run dates: live run 2026-12-05 ~13:12–13:35 Tehran; scoring and aggregation 2026-12-05 the same day.
- Blind seed: 20261213. Scoring: binary correctness on each task's hidden check (all elements required, no partial credit) + process 0–2 per run (P1 concrete reproduce/verify steps before concluding; P2 second review naming a residual risk or uncovered case).
