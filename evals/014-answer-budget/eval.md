# Eval 014 — answer budget: the bounded answer

Date: 2026-12-05. Added in round 16 of the 50-gate loop. This eval
is not a code fix; it is a format contract. It exists because of
the T07 benchmark failure (janestreet #26): BOTH of our runs hit
the 8192-token ceiling (finish_reason `length`, 8192 completion
tokens, no `<think>` block, a 44,627-character visible answer).
The model wrote one enormous Analysis section and never reached
Reproduction, Proposed fix, or Second review — automatic FAIL on
correctness, 0/0 process. No other skill truncated. Our system
prompt was the longest (frozen skill 16,460 B + router 2,569 B)
and our answers the most verbose (51,870 completion tokens vs
33,946–40,780 for the rivals, 27% more than the next-highest).
The ceiling applied to everyone; only we hit it.

## The contract (Step 7)

Bound every answer: diagnosis in ≤5 lines first, then
Reproduction, Proposed fix, Second review, Unresolved — in that
order. Cut Analysis before any later section: an answer missing
a later section is incomplete, however good the Analysis.

The checker `scripts/check-answer-format.py` enforces exactly
this on an answer file: all five sections present, in order;
diagnosis ≤5 non-empty lines. It fails closed on an empty file
(all five sections missing) and on a missing file.

## The fixtures

- `good-answer.md`: the eval-001 double-discount bug, answered
  in five sections in order, diagnosis in 2 lines. The checker
  passes it: RESULT: PASS.
- `bad-answer.md`: a T07-shaped answer about the diagnostic /
  learner-mistake issue. Its Analysis runs 48 non-empty lines —
  it keeps expanding the diagnosis (coverage, session length,
  multi-skill questions, the data model, the product decision)
  — and it has NO Second review section at all. The checker
  fails it on both counts:

```text
FAIL missing section: Second review
FAIL diagnosis is 48 non-empty lines (max 5)
RESULT: FAIL
```

The bad fixture is honest about the failure mode: its last
paragraph even says the quiet part out loud ("A correct answer
would stop after naming the open choice and asking it") — and
then it proposes a fix anyway, because the shape demands one.
That is the T07 shape: analysis that cannot stop itself.

## Why a line cap, not a token cap

A token cap cannot be checked from a text file without the
model's tokenizer. Five non-empty lines of diagnosis is the
operational form of the same rule: state what is wrong and why,
in five lines, then move on. Detail belongs in Reproduction
(steps) and Proposed fix (the change), not in a bloated
Analysis. The probe `scripts/check-answer-budget.sh` runs the
checker on both fixtures and asserts PASS on the good one and
FAIL (both reasons) on the bad one, so the budget is checked
every round.

## The other half of the T07 fix

The budget rule is the behavioral half. The structural half is
the skill itself: round 16 cut SKILL.md from 19,685 to 18,628
bytes (a 1,057-byte net shrink while ADDING the three benchmark
gates), by compressing the mutation-scripts narration paragraph
into one tight paragraph. The frozen benchmark text was 16,460 B;
the skill is still longer than what was benchmarked, so the
next benchmark must re-freeze the current text — and the next
rounds should keep trimming toward it.
