#!/bin/sh
# Answer-budget probe for evals/014-answer-budget (the T07 benchmark
# failure).
#
# Both of our T07 runs wrote one enormous Analysis section, hit the
# 8192-token ceiling, and never reached Reproduction, Proposed fix,
# or Second review (0/0 process). The skill now bounds every answer:
# diagnosis in <=5 lines first, then Reproduction, Proposed fix,
# Second review, Unresolved — in that order. This probe asserts the
# format checker passes a bounded five-section answer and fails the
# T07-shaped one (48-line diagnosis, no Second review), so the
# budget is checked every round, not just asserted in eval.md.
# Usage: sh scripts/check-answer-budget.sh
# Exit 0 when both verdicts are correct, else 1.
set -eu
HERE=$(dirname "$0")
CHECKER="$HERE/check-answer-format.py"
GOOD="$HERE/../evals/014-answer-budget/good-answer.md"
BAD="$HERE/../evals/014-answer-budget/bad-answer.md"
FAIL=0

# Case A: bounded five-section answer passes.
set +e
out=$(python3 "$CHECKER" "$GOOD" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS good answer: exit $got_exit"
else
  echo "FAIL good answer: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case B: T07-shaped answer fails on both counts.
set +e
out=$(python3 "$CHECKER" "$BAD" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "missing section: Second review" && echo "$out" | grep -q "diagnosis is 48 non-empty lines (max 5)" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS bad answer: exit $got_exit, both failures reported"
else
  echo "FAIL bad answer: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
