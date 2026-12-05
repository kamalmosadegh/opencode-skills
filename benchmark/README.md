# Execution Benchmark — README

Strict execution-based benchmark of 6 agent skills on 10 real open
issues. Same model, same tasks, blind scoring. See `DESIGN.md` for the
full design (skill mapping, prompt template, run protocol, scoring
rubric, hard rules).

## Layout

- `DESIGN.md` — the design, frozen in version 2.0.
- `skills/` — frozen skill texts + `MANIFEST.json` (SHA-256).
- `tasks/T01.md` … `tasks/T10.md` — the 10 real-issue tasks, each with
  its live issue URL, ground truth, and hidden check.
- `runner/run_benchmark.py` — the runner (`--dry-run` / `--live`).
- `runner/blind.py` — blinding (`--seed`, `--verify`).
- `runner/score_sheet_template.md` — how to score the blind outputs.
- `runner/aggregate.py` — totals from the filled scores sheet.
- `runs/` — one JSON log per run (`Txx/<skill>-rep<n>.json`), plus
  `plan.json` and `progress.log`.
- `blind/` — blinded outputs, `scores.csv`, the sealed mapping, totals.
- `clones/janestreet/` — shallow read-only clone used only to read the
  janestreet skill text (the earlier copy was a 404 placeholder).

## Phase 2 — run it

1. Prove the key is live first (harmless read, no benchmark call):

```text
python3 ~/workspace/custom-connectors/custom.dahl/bin/test-connection.py
```

2. Validate the harness without any network call:

```text
python3 runner/run_benchmark.py --dry-run
```

3. Run all 120 pairs (6 skills x 10 tasks x 2 reps). Resumable; a
   re-run skips pairs already logged `ok` and never retries a pair
   past 2 attempts total:

```text
python3 runner/run_benchmark.py --live
```

4. Blind the outputs (seed is recorded in the sealed mapping):

```text
python3 runner/blind.py --seed 20261205
python3 runner/blind.py --verify
```

5. Score from the blind files only, filling `blind/scores.csv` (see
   `runner/score_sheet_template.md`). Do NOT open
   `blind/_mapping.sealed.json` until every row is filled.

6. Aggregate:

```text
python3 runner/aggregate.py
```

## Rules (from DESIGN.md — no exceptions)

- Never publish anything. Never touch competitor repos (read-only).
- Never print or share the Dahl key.
- Every run counts, including ERRORs and TRUNCATED runs. The final
  report shows the full table.
- No number without a run log behind it.
