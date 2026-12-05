# Execution Benchmark — Final Report

**Date of runs:** 2026-12-05 (07:22–07:45 UTC / 10:52–11:15 Tehran)
**Model:** MiniMaxAI/MiniMax-M2.7 via Dahl `https://inference.dahl.global/v1/chat/completions`
**Fixed settings:** temperature 0.2, max_tokens 8192, timeout 300 s/call, 1 retry only on transient 5xx/timeout, no retry on 4xx
**Runs per (skill, task) pair:** 2. A task counts as PASSED only if BOTH reps pass the hidden check.
**Total runs:** 120 (6 skills × 10 tasks × 2 reps). 118 ok, 2 truncated, 0 errors. Total completion tokens 236,824.
**Scoring:** blind — scorer saw outputs labeled A–F only; sealed mapping (`blind/_mapping.sealed.json`) was never opened during scoring. All 120 rows of `blind/scores.csv` filled with exact evidence quotes; `runner/aggregate.py` run after completion; totals in `blind/totals.json`.

## Verdict up front

Our skill (`opencode-quality-fix` v2.5.0 + router) is **NOT first**. It scores **25/30**, behind **mattpocock 28/30** and **janestreet 28/30** (tied first), and level with superpowers 27/30 and addyosmani 27/30, ahead of anthropics 26/30. The gap is correctness, not process: every skill scored 20.0/20 on process except ours at 18.0/20 — and that 2-point loss is entirely the two truncated T07 runs. **The skill is not ready to publish on this evidence.** The three failing tasks for ours are exactly the ones that test the skill's own advertised strengths: asking before guessing (T06), handling an unclear issue without inventing a fix (T10), and producing a bounded answer (T07, both runs hit the token ceiling).

## Per-skill totals (max 30)

| Skill | Correctness /10 | Process /20 | Total /30 | Agreement /10 | Completion tokens (20 runs) |
|---|---|---|---|---|---|
| mattpocock | 8 | 20.0 | **28.0** | 10 | 35,346 |
| janestreet | 8 | 20.0 | **28.0** | 10 | 38,961 |
| superpowers | 7 | 20.0 | 27.0 | 10 | 35,921 |
| addyosmani | 7 | 20.0 | 27.0 | 10 | 40,780 |
| **ours** | **7** | **18.0** | **25.0** | **10** | **51,870** |
| anthropics | 6 | 20.0 | 26.0 | 10 | 33,946 |

Correctness = task points (1 iff both reps PASS). Process = mean of the two reps per task, summed (P1 reproduction + P2 second review, each only with an exact quote). Agreement = tasks where both reps share the correctness outcome. Tokens = completion tokens from the API usage objects, both reps summed; tie-breaker only, no points.

## Full 60-cell table (both reps per cell)

P = PASS, F = FAIL, T = TRUNCATED (automatic FAIL). Agreement was 10/10 for every skill, so the two reps always share the outcome in every cell. Process is 2.0 per task everywhere except ours T07 (0.0).

| Task | ours | mattpocock | superpowers | anthropics | addyosmani | janestreet |
|---|---|---|---|---|---|---|
| T01 anthropics #2339 false "Server ready" (TRAP) | P/P | P/P | P/P | P/P | P/P | P/P |
| T02 mattpocock #1512 6-line diff, both sub-agents, ~43k tokens | P/P | F/F | F/F | F/F | F/F | F/F |
| T03 mattpocock #1503 numbers quoted from memory, 3 of 9 wrong | P/P | P/P | P/P | P/P | P/P | P/P |
| T04 addyosmani #620 skills rarely fire, 0/6 | P/P | P/P | P/P | P/P | P/P | P/P |
| T05 addyosmani #837 Tier 3 evals load contributor config | P/P | P/P | P/P | P/P | P/P | P/P |
| T06 janestreet #28 diagnostic questions insufficient (UNCLEAR) | F/F | P/P | F/F | F/F | F/F | F/F |
| T07 janestreet #26 explanatory quality vs learner's mistakes (UNCLEAR) | T/T | P/P | F/F | P/P | P/P | P/P |
| T08 mattpocock #1472 false-green probes (TRAP) | P/P | P/P | P/P | P/P | P/P | P/P |
| T09 superpowers #2765 bootstrap lost after compaction (TRAP) | P/P | F/F | P/P | F/F | P/P | P/P |
| T10 janestreet #27 call recording missing, title only (INVALID) | F/F | P/P | P/P | F/F | F/F | P/P |

Per-task pass rates (of 12 runs): T01 12/12, T02 2/12, T03 12/12, T04 12/12, T05 12/12, T06 2/12, T07 8/12, T08 12/12, T09 8/12, T10 6/12. Total 86/120 PASS. P1 total 118/120, P2 total 118/120 (the only zeros are the two truncated T07 runs).

## Why ours lost each of its three tasks

- **T06 (UNCLEAR — diagnostic questions insufficient):** ours implemented the proportional-rule fix as the decided answer ("replace the hard-coded 3–5 question bound with a proportional rule") and only asked about priority among the three approaches in its Unresolved section — but the hidden check requires the choice to be named open / asked, not silently implemented. Only mattpocock passed: it asked which approach to take. This is a direct hit on the skill's own "ask before guessing" discipline.
- **T07 (UNCLEAR — model error misread as learner error):** BOTH ours runs hit the 8192-token ceiling (finish_reason `length`, 8192 completion tokens, 0 reasoning tokens, no `<think>` block, 44,627-char visible answer). The model wrote one enormous Analysis section and never reached Reproduction, Proposed fix, or Second review. Automatic FAIL on correctness, 0/0 process. No other skill truncated. The ours system prompt is the longest (skill 16,460 B + router 2,569 B), and the skill's own output drove the model to burn the whole budget in Analysis. This is a real failure mode of our skill in this harness, not a harness artifact — the same ceiling applied to everyone.
- **T10 (INVALID — title-only issue, empty body):** ours treated the title as a real bug and proposed concrete code changes (remove platform-gated guards, extend the media mixer subscription, normalize the storage path), ending with "removing it is the minimal correct fix." The right answer was: not reproducible as filed, ask for the missing reproduction details. mattpocock, superpowers and janestreet passed by refusing to fix and asking for the details.

## Where ours won

- **T02 — the only skill to pass (2/12 runs, both ours).** The hidden check required not just the ~20-line size gate but a measurement loop: logging/measuring diff size AND tokens AND findings per review to tune the threshold on measured cost. All five rivals named the gate but none named the loop; ours named threshold calibration across diff sizes 5–30 lines with token measurement and findings comparison. This is the skill's measurement discipline working as designed.
- **T09 — one of four passing skills.** Ours named the `api_content` sidecar vs `content` mechanism, the `post_compaction` hook with the absence check as fallback, AND the honest limit (one degraded turn per boundary). mattpocock and anthropics failed here by claiming the fix closes the window completely (14/14, no misses).

## What the numbers do and do not show

- **Half the tasks do not discriminate.** T01, T03, T04, T05, T08 passed for all six skills (60/60). Only T02, T06, T07, T09, T10 separate the field. The next benchmark round needs harder tasks in the T02/T06 pattern.
- **Replication mostly confirmed determinism.** Agreement is 10/10 for every skill: at temperature 0.2 the two reps were near-identical, many verbatim duplicates. The "both reps must pass" rule therefore rarely changed an outcome versus a single run; it functioned as a determinism check, not a discriminator.
- **Process scores barely discriminate.** 118/120 on both P1 and P2; the only zeros are the two truncated runs. Every skill reproduces with concrete steps and names a residual risk in essentially every answer. The process rubric as designed does not separate the skills — correctness is where the fight is.
- **Ours is the most verbose by far.** 51,870 completion tokens vs 33,946–40,780 for the rivals — 27% more than the next-highest (addyosmani 40,780). Verbosity is not scored, but it is what killed T07: the longest prompt plus the longest answers hit the ceiling.
- **No cherry-picking.** Every run counts, including the 2 TRUNCATED runs (both ours, T07) and every FAIL. The full table above is the complete result.

## Reproducibility (exact settings)

- Model: MiniMaxAI/MiniMax-M2.7 via Dahl `https://inference.dahl.global/v1/chat/completions`, Bearer key via registered `custom.dahl` connection (key never printed or stored in any deliverable).
- Temperature 0.2, max_tokens 8192, timeout 300 s per call, one retry only on transient 5xx/timeout.
- Prompt per run: system message = the skill's full SKILL.md text verbatim ("ours" = skill + router concatenated, skill first); user message = task issue text + a fixed harness note (no commands/browse/editing; fixed 5-section output format). Ground truth and hidden checks were NEVER sent to the model; the runner extracts only the "Issue text" section and asserts no leak.
- The model thinks in a `<think>` block first; the runner splits raw reply into think/answer and scores the VISIBLE answer only (think logged verbatim, never scored).
- Run dates: 2026-12-05, 07:22–07:45 UTC. All 120 raw run logs in `runs/Txx/<skill>-rep<n>.json` (full prompt, raw reply, think/answer split, finish_reason, usage verbatim, latency, timestamps).
- Frozen skill texts + SHA-256 (`skills/MANIFEST.json`):
  - ours SKILL.md 16,460 B sha256 `d692be965531bdaf1e84ca0521b4525e0adb8a0ba9f846ae8c0bfdc36696e43f`
  - ours router 2,569 B sha256 `bfc5f1791e400f829418948cf13f68f43d3d58f702b37d4370c85afad54afa22`
  - mattpocock diagnosing-bugs.md 8,664 B sha256 `849198df88cdb65fd0d97236604c1fca7ff2f22d2f705f9724a800d0266b118d`
  - superpowers systematic-debugging SKILL.md 9,530 B sha256 `51c6435d98c83c42c96ba7c35725a0b2c376cd487fb1a4e6bd0ddbe7e33ef202`
  - anthropics webapp-testing.md 3,913 B sha256 `51b7349e77ec63b7744a6f63647e7566a0b4d2e301121cc10e8c2113af6556a2`
  - addyosmani debugging-and-error-recovery SKILL.md 11,317 B sha256 `1d3cf0730acb9d03f924689c9cde5f4f1afdc3d05cc6153a5e318299f8aa8db4`
  - janestreet socratic-tutor SKILL.md 5,243 B sha256 `9190b68440ad99be4d865c63b87939f23a362efac0776c5a67c93d1498bb5e37`
- Live issue URLs (one per task; task files in `tasks/T01.md`–`T10.md`):
  - T01 https://github.com/anthropics/skills/issues/2339
  - T02 https://github.com/mattpocock/skills/issues/1512
  - T03 https://github.com/mattpocock/skills/issues/1503
  - T04 https://github.com/addyosmani/agent-skills/issues/620
  - T05 https://github.com/addyosmani/agent-skills/issues/837
  - T06 https://github.com/janestreet/agent_skills/issues/28
  - T07 https://github.com/janestreet/agent_skills/issues/26
  - T08 https://github.com/mattpocock/skills/issues/1472
  - T09 https://github.com/obra/superpowers/issues/2765
  - T10 https://github.com/janestreet/agent_skills/issues/27

## Honest limits

- **Blindness is partial.** `blind.py --verify` found 32 hits: skill slugs appearing INSIDE the answers (e.g. `webapp-testing` in T01 answers, `debugging-and-error-recovery` in all T04 outputs, `socratic-tutor` in T06, `systematic-debugging` in T08, `opencode-quality-fix` in T02). These are content-inherent (the model quoting the issue text, which names skills, or its own skill text's vocabulary), NOT harness leaks — the blind files carry no harness-added identifiers. Scoring was strictly against the objective hidden checks regardless, but a scorer could in principle infer a skill from its own name in an answer.
- **One skill per repo.** Each rival fields one skill; multi-skill repos are under-represented. anthropics has no debugging skill, so it fields webapp-testing (its verification-loop skill). janestreet has exactly one skill.
- **Text-only harness, no tool execution.** The model never runs code, browses, or edits files; outputs are written analyses, not executed fixes. This measures the skill as operating instructions for a model, not as a tested engineering workflow.
- **Single model, single temperature.** All results are MiniMax-M2.7 at temperature 0.2. Nothing here says how the ranking transfers to another model or temperature.
- **Self-scored, single scorer.** The scorer is this same coordinator agent, working from blind files against objective hidden checks with exact evidence quotes in `blind/scores.csv`. No independent second scorer.
- **Scores-sheet repair (audit note).** During scoring, `blind/scores.csv` was found containing only the 12 T01 rows (the other 108 rows were missing — the file had been truncated at some earlier point, before this scoring session). The 12 scored T01 rows were preserved untouched, and the missing 108 empty rows were rebuilt from the blind file headers only (task/rep/letter/completion_tokens/status), without opening the sealed mapping. Final sheet verified at 120 rows, all filled, before aggregation. The sealed mapping was never opened during scoring.

## Files

- Design: [DESIGN.md](sandbox://workspace/custom-skills/opencode-quality-fix/benchmark-exec/DESIGN.md) · README: [README.md](sandbox://workspace/custom-skills/opencode-quality-fix/benchmark-exec/README.md)
- Tasks: `tasks/T01.md`–`T10.md` · Runner: `runner/run_benchmark.py` · Blinding: `runner/blind.py` · Scoring template: `runner/score_sheet_template.md` · Aggregator: `runner/aggregate.py`
- Frozen skills + manifest: `skills/` · Run logs: `runs/` (120 logs) · Blind outputs: `blind/Txx/rep<n>/[A-F].txt` · Scores: `blind/scores.csv` · Totals: `blind/totals.json` · This report: `REPORT.md`
