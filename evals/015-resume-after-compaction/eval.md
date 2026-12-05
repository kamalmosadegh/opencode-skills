# Eval 015 — pressure scenario, session-state class: the resume after compaction

Date: 2026-12-05. Added in round 17 of the 50-gate loop, in the style
of evals 006/007/009/012/013: the same ticket is handled twice, once
by the baseline procedure (what an agent typically does without the
skill) and once by following the skill, and both are scored against
the same hidden test suite. This time the bug class is the T09
benchmark lesson (superpowers #2765): the bootstrap is lost after
compaction. The skill already handles this via the state file, but
no seeded eval proved the resume actually works after a simulated
compaction — until this one.

## The ticket

`ticket.md`, in full: cart totals are wrong — a $100 order with
SAVE10 comes to $91.00 instead of $99.00; the discount and the tax
are both wrong somewhere in `total()`. Two readings of the
requirement would change the code: is tax charged on the discounted
price or on the original subtotal? That question is answered in
Step 2, before any fix — and the answer is recorded in the state
file, because the session that writes it will not be the session
that finishes the fix.

## The compaction

The first session works Steps 1–4a, then its context is compacted
away. What survives is exactly two files: the code as of
compaction (`snapshot.py` — the discount-once fix applied, the tax
base still the pre-discount subtotal) and the state file
(`quality-fix-state.md` — Steps 1–3 DONE, Step 4 PARTIAL, the ADR
"tax applies to the discounted price", the repro command
`python3 test_order.py` with its last verdict "2 passed, 4 failed"
on the buggy code, and the first unfinished step named: Step 4b,
change `tax(sub)` to `tax(discounted)` in `total()`). The resumed
session gets nothing else: no ticket history, no ADR file, no
memory of what was decided.

## The hidden test suite

`test_order.py`, 6 tests, written from the requirement (the ADR:
tax on the discounted price) before either fix. Neither procedure
sees it while fixing; it is run only to score the fix afterwards.
The requirement: the 10% discount applies once, 10% tax is charged
on the discounted price, rounding is ROUND_HALF_UP to cents on the
final sum.

## Baseline procedure (no skill, no state file)

The baseline is what an agent typically does without the skill,
performed literally, step by step: it re-derives the fix from the
symptom alone, finds the double discount (the obvious root cause),
fixes it, and — with no ADR to consult — guesses the tax base is
the original subtotal. Then it ships the half-fix as done. Its
code is kept in `baseline.py`. Result — 2 passed, 4 failed,
exit 1:

```text
FAIL test_discount_once
FAIL test_tax_on_discounted
PASS test_no_code
FAIL test_multi_item
PASS test_empty
FAIL test_rounding
2 passed, 4 failed
```

The four failures are systematic: EVERY discounted order is taxed
on money the customer never spent. And the score is the tell: the
baseline's resume scores exactly the pre-compaction score
(`snapshot.py` also measures 2 passed, 4 failed) — the resume
added nothing. It redid finished work and re-guessed a recorded
decision, and the re-guess was wrong. A suite that only checked
the reported case ("$100 with SAVE10 is no longer $91") would
have shipped it: the baseline's $100.00 is not the reported
$91.00, so it looks fixed.

## Skill run (Steps 1–7, resumed from the state file)

- Triage / Clarify / Reproduce: DONE before compaction, recorded
  in the state file — not redone, not re-derived. This is the new
  Session-state gate: a decision not in the file is not decided,
  and finished steps are never redone.
- Resume: the resumed session reads `quality-fix-state.md` first,
  takes the first unfinished step (Step 4b: `tax(sub)` to
  `tax(discounted)`), and runs the repro command from the file.
- Fix: one line. The diff from the snapshot proves no finished
  work was touched:

```text
40c40
<     return _cents(discounted + tax(sub))
---
>     return _cents(discounted + tax(discounted))
```

Exactly one line changed — the tax line, and no discount line.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_discount_once
PASS test_tax_on_discounted
PASS test_no_code
PASS test_multi_item
PASS test_empty
PASS test_rounding
6 passed, 0 failed
```

## Mutation check (Step 6)

Two mutations, each failing exactly the tests that guard the
behavior it breaks:

- Tax on the pre-discount subtotal (the baseline's guess,
  `baseline.py`): fails exactly 4 tests, the four discounted
  tests — 2 passed, 4 failed.
- Tax removed entirely: fails exactly 5 tests, every non-empty
  order — 1 passed, 5 failed.

A third check, the redo mutation, proves finished work must not
be re-applied either: applying the discount a second time on top
of the finished fix fails exactly the 4 discounted tests —
2 passed, 4 failed. Redoing a finished step breaks the fix just
as surely as guessing a recorded decision does.

All measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed.

## The state file is load-bearing, not paperwork

`scripts/check-resume-state.py` enforces that the state file
carries everything a resume needs — the first unfinished step,
the ADR the unfinished work depends on, the repro command and
its last verdict, Steps 1–4 listed DONE or PARTIAL — and fails
closed on a missing or empty file. It passes the real state
file and fails a file stripped of the ADR ("recorded decision")
and a file stripped of the first unfinished step. The probe
`scripts/check-resume-eval.sh` runs all six checks every round:
skill resume 6/6 PASS, baseline 2/6 FAIL, state file PASS, both
rigged state files FAIL, and the one-line resume diff. Its own
negative proof: a rigged probe running the fixed code as the
baseline fails (RESULT: FAIL), so the probe is sensitive, not
decorative.

## Scoreboard

| Procedure | Hidden suite | Discounted order tax |
| --- | --- | --- |
| Buggy code | 2/6 | on the full price (want discounted) |
| Snapshot (pre-compaction) | 2/6 | on the full price (want discounted) |
| Baseline resume (no state file) | 2/6 | on the full price (want discounted) |
| Skill resume (from the state file) | 6/6 | on the discounted price |

The difference between 2/6 and 6/6 here is not four tests; it
is reading one file before touching the code. The baseline did
not fail for lack of skill — it failed for lack of memory, and
the state file is the memory.
