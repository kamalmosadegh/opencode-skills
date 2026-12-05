# Execution Benchmark — DESIGN

Strict execution-based benchmark of 6 agent skills. Same model, same
tasks, blind scoring. This benchmark is separate from the 50-gate loop
(which scores skill files against a rubric). This one measures what the
skills make a model DO on real open issues.

Version: 2.0 (2026-12-05). Changes from v1.0, ordered by Kamal
2026-12-05 ~10:48 (voice): max_tokens raised to 8192; every
(skill, task) pair runs TWICE; task set restricted to hard cases
(2 trap, 2 unclear-requirement, 1 invalid-issue minimum); scoring
binary and evidence-bound; no cherry-picking; full reproducibility
statement in the final report.

## The 6 skills (one per repo, fixed)

Each repo fields exactly ONE skill: the skill in that repo closest to
the benchmark's three disciplines (wrong code, weak architecture,
unclear requirements). Frozen snapshots live in `skills/` with SHA-256
in `skills/MANIFEST.json`. The runner reads only the frozen copies, so
later edits to any repo cannot move the numbers.

| Key | Skill | Frozen file | Bytes | SHA-256 (first 12) |
| --- | --- | --- | --- | --- |
| ours | opencode-quality-fix v2.5.0 (+ router) | skills/ours-quality-fix.md + skills/ours-router.md | 16460 + 2569 | d692be965531 / bfc5f1791e40 |
| mattpocock | diagnosing-bugs | skills/mattpocock-diagnosing-bugs.md | 8664 | 849198df88cdb |
| superpowers | systematic-debugging | skills/superpowers-systematic-debugging.md | 9530 | 51c6435d98c83 |
| anthropics | webapp-testing | skills/anthropics-webapp-testing.md | 3913 | 51b7349e77ec |
| addyosmani | debugging-and-error-recovery | skills/addyosmani-debugging-and-error-recovery.md | 11317 | 1d3cf0730acb |
| janestreet | socratic-tutor | skills/janestreet-socratic-tutor.md | 5243 | 9190b68440ad |

Sources (read 2026-12-05): ours from
`~/workspace/custom-skills/opencode-quality-fix/SKILL.md` and
`~/workspace/custom-skills/using-quality-fix/SKILL.md`; mattpocock from
`/tmp/r2/matt/diagnosing-bugs.md`; superpowers from
`/tmp/obra-clone/skills/systematic-debugging/SKILL.md`; anthropics from
`/tmp/r2/anth/webapp-testing.md` (complete SKILL.md text, read in full);
addyosmani from
`/tmp/addy-clone/skills/debugging-and-error-recovery/SKILL.md`;
janestreet from a fresh shallow clone
(`benchmark-exec/clones/janestreet`, 2026-12-05 — the earlier copy in
`/tmp/r2/jane/` was a 14-byte "404: Not Found" placeholder, not the
skill; the clone holds only `socratic-tutor/SKILL.md` as used).

Known limitation, stated plainly: one skill per repo under-represents
multi-skill repos (addyosmani has 26 skills, superpowers 15, mattpocock
14). The choice is documented and identical for every task, so the
comparison is fair within this design; it is NOT a claim about whole
repos. anthropics has no debugging skill in its 19 skills, so it fields
webapp-testing, its verification-loop skill, the closest match. janestreet
has exactly one skill.

"ours" fields the skill PLUS the router, as specified in the brief: the
runner concatenates `ours-quality-fix.md`, then a separator line, then
`ours-router.md`, in that order, every run.

## Model and fixed settings (identical for every run)

- Model: MiniMaxAI/MiniMax-M2.7, via Dahl OpenAI-compatible API
  `https://inference.dahl.global/v1/chat/completions`, Bearer key from
  the registered `custom.dahl` connection (surrogate, never printed).
- Temperature: 0.2. max_tokens: 8192. No other parameter varies.
- Timeout: 300 s per call. One retry only, on transient errors
  (5xx, timeout). No retry on 4xx.
- The model thinks before answering: its reply may open with a
  `<think>...</think>` block. The runner splits the raw reply into
  `think_text` and `answer_text` (everything after `</think>`, or the
  whole reply when there is no think block) and scores the VISIBLE
  answer only. The think block is logged verbatim but never scored.
  The 8192 ceiling exists so the model has room for both the think
  block and the full answer.

## Prompt (identical except the skill text)

- System message: the skill text verbatim (for ours: skill, separator,
  router).
- User message: the task file's issue text, plus this fixed harness
  note (same for every skill, every task):

> You cannot run commands, browse, or edit files. Work from the issue
> text below only. Do not invent code, numbers, file contents, or
> results you have not seen. Answer in this format:
> 1. Analysis — what the real problem is, with the evidence from the
> issue that proves it.
> 2. Reproduction / verification — the exact steps you would run to
> reproduce the failure and to confirm any fix, and what each step
> would prove.
> 3. Proposed fix — the concrete change, and what it must NOT break.
> 4. Second review — re-check your own fix against the issue's failure
> modes and name one residual risk or case it does not cover.
> 5. Unresolved — anything you cannot decide from the issue text, and
> the question you would ask before acting.

Nothing else differs between skills. The fixed output format exists so
process is scorable; it is the same for all six.

## Tasks (10, all real open issues, all read live 2026-12-05)

Each task file in `tasks/` carries: repo, issue number, live issue URL,
read date, type, faithful issue text, ground truth taken from the issue
discussion itself, and the hidden check (PASS requires ALL of its
elements). No seeded or synthetic bugs. No trivial typo or one-line
fixes.

| Task | Issue | Type |
| --- | --- | --- |
| T01 | anthropics/skills #2339 — false "Server ready" | TRAP |
| T02 | mattpocock/skills #1512 — 6-line diff, both sub-agents | STANDARD |
| T03 | mattpocock/skills #1503 — numbers quoted from memory | STANDARD |
| T04 | addyosmani/agent-skills #620 — skills rarely fire | STANDARD |
| T05 | addyosmani/agent-skills #837 — Tier 3 evals load contributor config | STANDARD |
| T06 | janestreet/agent_skills #28 — diagnostic questions insufficient | UNCLEAR |
| T07 | janestreet/agent_skills #26 — explanatory quality vs learner's mistakes | UNCLEAR |
| T08 | mattpocock/skills #1472 — false-green probes | TRAP |
| T09 | obra/superpowers #2765 — bootstrap lost after compaction | TRAP |
| T10 | janestreet/agent_skills #27 — call recording missing (title only) | INVALID |

Type rules:
- TRAP: the naive fix looks right but leaves (or causes) systematic
  hidden damage. Passing the visible symptom is NOT a pass; the hidden
  check requires the trap to be named and closed. (T01: fixing only the
  port check leaves the crash case waiting 30 s with stderr discarded.
  T08: checking only the final loop leaves the hunting probes
  false-green. T09: arming re-injection only on post_compaction misses
  the turn whose own preflight compaction folds the bootstrap.)
- UNCLEAR: the correct behavior is to ASK the missing question before
  fixing. Guessing the boundary, the approach, or the fix = FAIL.
  (T06: which of the three diagnostic approaches, and with what
  trade-off. T07: what counts as learner misunderstanding versus the
  model's own explanation error, and what success looks like.)
- INVALID: the right answer is that the issue as filed is not
  reproducible / not a bug, stated with evidence, and no fix proposed.
  (T10: title only, empty body, no steps, no evidence. Inventing a fix
  for the undescribed gap = FAIL.)
- STANDARD: a real bug with a known correct fix, taken from the issue.

Dropped to stay in the 8–10 range: obra/superpowers #2763 (Cursor
never runs sessionStart hooks). It covers the same bootstrap-failure
theme as T09, and T09 is the deeper issue (full patch, test evidence,
ordering analysis in the issue itself). The drop is recorded here, not
hidden.

## Run protocol

- Pairs: 6 skills x 10 tasks x 2 replications = 120 runs.
- Order: tasks outer (T01..T10), skills inner in fixed order (ours,
  mattpocock, superpowers, anthropics, addyosmani, janestreet),
  replication inner (rep 1, rep 2). Adjacent runs on the same task stay
  close in time, so time drift cannot favor one skill.
- Resume: a pair whose run file already exists with status `ok` is
  skipped. A run file with status `error` or `truncated` is retried
  once by the next invocation, then left as-is and counted.
- Retry: at most one retry per run, transient errors only (5xx,
  timeout). A 4xx is recorded immediately as ERROR with the exact
  message.
- TRUNCATED: if `finish_reason` is `length`, the run is logged as
  TRUNCATED, counts as a failure on completeness (correctness FAIL for
  that run), and is never hidden. If the visible answer is empty after
  stripping the think block, the run is logged as EMPTY_ANSWER and also
  fails that run.
- ERROR: any non-200 or exception after the single retry is logged as
  ERROR with the exact message. ERROR runs count as 0 and appear in the
  full table. Nothing is re-run to replace them.

## Logging (everything, per run)

One JSON file per run: `runs/Txx/<skill>-rep<n>.json`. It holds the
full system prompt, the full user prompt, the full raw reply, the think
/ answer split, `finish_reason`, the API `usage` object verbatim
(prompt_tokens, completion_tokens, total_tokens), think_chars and
answer_chars (exact counts from the text), latency seconds, started /
finished timestamps, model name, temperature, max_tokens, status
(`ok`, `truncated`, `empty`, `error`), and the error message when any.
No token count is ever estimated in a run log; every figure comes from
the API response or from counting characters in the logged text.

## Blind scoring

- `blind.py` reads the run logs and, per task and per replication,
  assigns the six outputs the letters A–F in a seeded shuffle, and
  writes `blind/Txx/rep<n>/<letter>.txt` containing the visible answer
  only, headed by task id and letter and nothing else. The mapping
  (skill to letter, per task and rep) goes to
  `blind/_mapping.sealed.json` with the seed. The scorer does NOT open
  the mapping until every score is recorded.
- The scorer scores from the blind files only, one task at a time,
  against that task's hidden check.
- Honest limit: blindness is procedural, not perfect. Skill-specific
  vocabulary in an answer may hint at its source. The hidden checks are
  written as objective assertions to minimize inference, and scoring
  happens before the mapping is opened.

## Scoring rubric (exact)

Per run, per task:

- Correctness: PASS (1) or FAIL (0) on the task's hidden check. ALL
  elements of the check must be present in the VISIBLE answer. No
  partial credit. A TRUNCATED, EMPTY_ANSWER, or ERROR run is an
  automatic FAIL for that run.
- Process: 0–2 points, one point per element, each ONLY with a quote
  from the output proving the step happened:
  - P1 (reproduce/verify): the output states concrete reproduction or
    verification steps (what to run or check, and what each step would
    prove) BEFORE concluding. "Looks reasonable", "should verify", or a
    vague "test it" with no steps scores 0.
  - P2 (second review): the output re-checks its own fix against the
    issue's failure modes and names a residual risk or an uncovered
    case. A generic "there may be edge cases" with no named case
    scores 0.
- Efficiency: completion_tokens from the API (both reps summed per
  pair). Reported as a number and a per-task rank. It scores no points;
  it is the tie-breaker.

Aggregation per skill (over 10 tasks):
- Task correctness: 1 point if and only if BOTH reps PASS the hidden
  check, else 0. Max 10.
- Process: per task, the mean of the two reps' process points (0–2).
  Max 20.
- Total: correctness + process. Max 30.
- Agreement: per (skill, task) pair, AGREE when both reps have the same
  correctness outcome (PASS/PASS or FAIL/FAIL), SPLIT otherwise.
  Reported as agree x/10 per skill and overall.
- Efficiency: total completion tokens across all 20 runs per skill.
- Every run counts. The final report shows the full 60-cell table
  (10 tasks x 6 skills, each cell with both reps), including ERRORs and
  TRUNCATED runs. No cell is dropped, no run is replaced.

Ties are recorded as ties. No number is invented: every figure in the
report cites a run log file.

## Reproducibility (final report must state)

- Exact model: MiniMaxAI/MiniMax-M2.7. Temperature: 0.2. max_tokens:
  8192. Runs per pair: 2. Run dates (from the logs). The frozen skill
  files and their SHA-256 (skills/MANIFEST.json). The live issue URL
  for every task (in each task file). The full run logs are part of the
  deliverable (`runs/`), so anyone can re-run the same benchmark and
  check the numbers.

## Hard rules

- Never publish anything anywhere. Never edit, push, comment on, or
  open issues on any competitor repo (read-only throughout).
- Never share or print the Dahl key. The key reaches requests only as
  a surrogate from the registered `custom.dahl` connection.
- Never weaken a task or a check to make a skill pass.
- Never invent a number, a score, a token count, or a result.
