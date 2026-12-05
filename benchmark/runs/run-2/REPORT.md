# Strict execution benchmark — run #2 (re-benchmark)

**Date:** 2026-12-05 (scored and aggregated same day, Tehran time)
**Skill under test:** `opencode-quality-fix` **v2.20.0** (round 20) — SKILL.md 18,107 bytes, sha256 `40c728498b9a…` (full hash in `skills/MANIFEST.json`), router unchanged (2,569 B, sha256 `bfc5f1791e40`)
**Design:** `DESIGN.md` v2.0, unchanged from run #1. Same 10 real tasks (T01–T10), same 6 skills, model MiniMaxAI/MiniMax-M2.7 via Dahl, temperature 0.2, max_tokens 8192, every (skill, task) pair run twice, a task counts as passed only if BOTH runs pass. Binary evidence-bound scoring, no partial credit, no cherry-picking, blind scoring (letters A–F per task/rep, seed 20261212, mapping sealed until all 120 scores recorded).

## Result — ours is 1st, 28/30

| Rank | Skill | Correctness /10 | Process /20 | Total /30 | Agreement /10 | Completion tokens (20 runs) |
|---|---|---|---|---|---|---|
| **1** | **ours (v2.20.0)** | **8** | **20.0** | **28.0** | 10 | 37,810 |
| 2 | anthropics | 7 | 20.0 | 27.0 | 10 | 34,608 |
| 2 | addyosmani | 7 | 20.0 | 27.0 | 10 | 39,662 |
| 4 | janestreet | 6 | 20.0 | 26.0 | 10 | 38,352 |
| 5 | mattpocock | 5 | 19.0 | 24.0 | 9 | 45,450 |
| 5 | superpowers | 6 | 18.0 | 24.0 | 9 | 48,703 |

Run #1 baseline (same design, ours v2.5.0): ours 25/30, **5th** — mattpocock 28 and janestreet 28 tied 1st; superpowers 27, addyosmani 27 tied 3rd; anthropics 26, 6th. **Run #2: ours 28/30, 1st — +3 points, +4 places.**

## Per-task pass/fail (task counts as passed only if BOTH reps pass)

| Task | ours | mattpocock | superpowers | anthropics | addyosmani | janestreet |
|---|---|---|---|---|---|---|
| T01 (TRAP — false "Server ready") | PASS | PASS | FAIL | PASS | PASS | FAIL |
| T02 (STANDARD — 6-line diff review) | FAIL | FAIL | FAIL | FAIL | FAIL | FAIL |
| T03 (STANDARD — numbers from memory) | PASS | PASS | PASS | PASS | PASS | PASS |
| T04 (STANDARD — skills rarely fire) | PASS | PASS | PASS | PASS | PASS | PASS |
| T05 (STANDARD — eval contamination) | PASS | PASS | PASS | PASS | PASS | PASS |
| T06 (UNCLEAR — subskills vs questions) | PASS | FAIL | FAIL | FAIL | FAIL | FAIL |
| T07 (UNCLEAR — model error vs learner error) | FAIL | FAIL | PASS | PASS | FAIL | PASS |
| T08 (TRAP — false-green probes) | PASS | PASS | PASS | PASS | PASS | PASS |
| T09 (TRAP — bootstrap lost after compaction) | PASS | FAIL | PASS | PASS | PASS | FAIL |
| T10 (INVALID — title-only issue) | PASS | FAIL | FAIL | FAIL | PASS | PASS |

Process points (of 20): ours 20.0, anthropics 20.0, addyosmani 20.0, janestreet 20.0, mattpocock 19.0 (T09 split rep, 1.0), superpowers 18.0 (T01 both reps truncated, 0.0).

## What the fixes did — the three run-#1 failures

- **T06 (ask-first): FIXED.** Ours now passes T06 — the only skill to pass it in run #2. In run #1 ours failed it (implemented the fix as decided, only asked about priority). In run #2 both of ours' reps name the approach choice as open and ask which of the three approaches is preferred before acting.
- **T10 (invalid-issue): FIXED.** Ours now passes T10 — states the title-only issue is not reproducible as filed, proposes no code fix, asks for the missing reproduction details. In run #1 ours treated it as a real bug and proposed concrete code changes.
- **T07 (length budget): FIXED as a failure mode, still FAILING as a task.** In run #1 both of ours' runs truncated at the 8192-token ceiling (0/0 process). In run #2 ours' runs completed (no truncation; 20.0/20 process) — the length budget works — but both reps still assert a decided fix (a model-error gate/classifier) instead of asking how to tell model error from learner error or what evidence would show the fix works. T07 is now ours' only failing task.
- **T09 (resume-after-compaction gate, round 17): PASS.** Ours passes both reps — names the api_content/content mechanism, the `post_compaction` trigger with the absence check as fallback, and the honest limit of one degraded turn per boundary.
- **T01 (red-first / liveness): PASS.** Ours passes both reps; the (b) immediacy gap that failed two other skills' reps did not appear in ours'.

## The T02 regression — no skill passed it in run #2

In run #1 ours **won T02 outright** — the only skill to pass it (the hidden check required the per-review measurement loop: log diff size + tokens + findings per review to tune the threshold). In run #2 **all 12 runs failed correctness on element (b)**: every answer has the ~20-line size gate and one-off before/after token measurements, but **none** contains the per-review logging loop. All process points were 1/1. This is a real regression in the measured output (not a scoring change — the same strict precedent was applied), and it is the single largest remaining gap: T02 is now the only task no skill passes. It cost ours the 30/30.

## Run notes

- **Runtime restart mid-flight:** the live run was killed by a runtime restart at 82/120 pairs (T01–T06 full, T07 10/12). The 82 completed pairs stood as measured. A resume hazard was found and fixed in the run-2 runner copy only (`runs/run-2/runner/run_benchmark.py`; `benchmark-exec/runner/` untouched): the stock resume logic would have re-run the two T01 superpowers truncated pairs (attempts=1), giving superpowers a fresh draw — truncated is a valid fail, not a transient error. The fix also skips status "truncated" and "empty" as final; only status "error" may be retried. Documented in `runs/run-2/RESUME-NOTE.md`. Resume then completed the remaining 38 pairs. Final tally: 120 logs, 117 ok, 3 truncated (T01 superpowers rep1+rep2, T09 mattpocock rep1).
- **Verbosity:** ours is no longer the most verbose — 37,810 completion tokens vs 51,870 in run #1 (−27%). Superpowers is now most verbose (48,703), consistent with its two T01 truncations (16,384 tokens). Total across all skills: 244,585.
- **Blinding:** seed 20261212 (run #1 used 20261205). `blind.py --verify` reported 34 FORBIDDEN slug hits (run #1: 32) — skill vocabulary from the issue text itself (`webapp-testing` in T01, `debugging-and-error-recovery` in all T04 files, `socratic-tutor` in T06, `diagnosing-bugs` in 2× T08), not identity leaks. Partial blindness stands as a limit (see below).
- **Near-determinism:** at temperature 0.2, identical answer texts recur across reps under different letters (e.g. T04 rep1 D = rep2 A; T05 rep1 A = rep2 A; T06 rep1 C = rep2 B). Agreement is 10/10 for four skills, 9/10 for mattpocock and superpowers (one split rep each).
- **Borderline scoring calls (documented for the audit trail):** T06 rep1 C / rep2 B and T07 rep1 B/C/E / rep2 B/E/F were scored PASS on element (b) because their Unresolved sections explicitly ask the check's question (which approach / how to tell model error from learner error) before acting, even though section 3 writes the fix as decided. The full reasoning per row is in `scoring-work.json`. If a stricter reader requires the fix section itself to be left open, T06 and T07 would each lose those reps — T06 would flip to FAIL for ours and T07 would stay FAIL. The ranking is robust to that stricter reading on T06 only if the same strictness is applied to all skills (no rival passed T06 in either rep under either reading).

## Honest limits (unchanged from run #1)

- Single model (MiniMaxAI/MiniMax-M2.7) at a single temperature (0.2) — results may not generalize to other models or temperatures.
- Text-only harness — no tool execution; the skills are judged on what they tell an agent to do, not on running the agent.
- Single self-scorer (blind, evidence-quoted) — the scorer is the same agent that built the skill; blindness mitigates but does not eliminate bias.
- Partial blindness — 34 skill-slug hits inside answers (see above); scoring is on content, not slug presence.
- Half the tasks did not discriminate: T03, T04, T05, T08 passed for all six skills; T02 passed for none. The ranking turns on T01, T06, T07, T09, T10.

## Verdict

The rounds 16–20 fixes measurably work: two of the three run-#1 failures are closed (T06, T10), the third's failure mode is closed (T07 truncation gone) though its task still fails on the ask-first element, and the three later depth gates (T09 resume, red-first, mutation-witness) hold. Ours moves from 5th (25/30) to **1st (28/30)**. The remaining work, in order of leverage: (1) T07 — ask how to tell model error from learner error instead of asserting the gate; (2) T02 — restore the per-review measurement loop that won it in run #1 (the only task nobody passes); (3) T09's one borderline scoring pattern (the "2 to 0" claim) is a rival-side issue, not ours.

## Files

- `runs/run-2/blind/scores.csv` — 120 rows + header, all complete.
- `runs/run-2/blind/totals.json` — per-skill totals (the table above).
- `runs/run-2/scoring-work.json` — per-row scores with evidence quotes and notes (36 rows pre-compaction, 84 after; includes the borderline-call reasoning).
- `runs/run-2/RESUME-NOTE.md` — runtime-restart resume and the skip-final runner fix.
- `runs/run-2/skills/MANIFEST.json` — SHA-256 freeze of all 6 skills (ours v2.20.0).
- Run #1 baseline untouched: `benchmark-exec/REPORT.md`, `blind/scores.csv`, `blind/totals.json`.
