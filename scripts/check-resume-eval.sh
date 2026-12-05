#!/bin/sh
# Resume-after-compaction probe for evals/015-resume-after-compaction
# (the T09 benchmark lesson: bootstrap lost after compaction).
#
# A fix is interrupted mid-Step-4; only the state file survives.
# The skill resume reads it, does the first unfinished step, and
# finishes (6/6). The baseline resume has no state file: it
# re-derives the fix from the symptom, redoes the finished
# discount work, re-guesses the tax base wrong, and ships the
# half-fix (2/6, exactly the pre-compaction score). This probe
# asserts verify.sh passes on the skill fix and fails on the
# baseline, the state file carries everything a resume needs
# (checked by check-resume-state.py, which must fail on state
# files stripped of the ADR or of the first unfinished step),
# and the resume changed exactly one line of code from the
# pre-compaction snapshot — the tax line, nothing finished.
# Usage: sh scripts/check-resume-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/015-resume-after-compaction"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-resume-state.py"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real run (skill resume) passes 6/6.
set +e
out=$(sh "$VERIFY" "$EVAL" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS skill resume: exit $got_exit, 6/6"
else
  echo "FAIL skill resume: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case B: baseline variant (resume without the state file) fails
# exactly the four discounted-tax tests.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "2 passed, 4 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS baseline variant: exit $got_exit, 2/6"
else
  echo "FAIL baseline variant: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the real state file carries everything a resume needs.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "First unfinished step: Step 4b" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, names Step 4b"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: a state file stripped of the ADR must fail the checker.
rig="$TMP/no-adr.md"
grep -v "tax applies to the discounted price" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "recorded decision" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-ADR rig: exit $got_exit, checker fails"
else
  echo "FAIL no-ADR rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case E: a state file stripped of the first unfinished step must
# fail the checker.
rig="$TMP/no-next-step.md"
grep -v "First unfinished step" "$EVAL/quality-fix-state.md" > "$rig"
# The continuation line of that step ("tax(discounted) in ...")
# is part of the same step; drop it too so the rig is a clean
# missing-step file rather than a dangling fragment.
grep -v "tax(discounted) in total()" "$rig" > "$rig.tmp" && mv "$rig.tmp" "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "first unfinished step" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-next-step rig: exit $got_exit, checker fails"
else
  echo "FAIL no-next-step rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case F: the resume changed exactly one line from the snapshot —
# the tax line, and no finished (discount) line was touched.
set +e
diffout=$(diff "$EVAL/snapshot.py" "$EVAL/order.py" 2>&1)
changed=$(printf '%s\n' "$diffout" | grep -c '^[<>]' || true)
set -e
if [ "$changed" -eq 2 ] && printf '%s\n' "$diffout" | grep -q "tax(discounted)" && ! printf '%s\n' "$diffout" | grep '^[<>]' | grep -q "discount("; then
  echo "PASS resume diff: exactly 1 line changed (tax line only)"
else
  echo "FAIL resume diff: $changed changed lines (want 2), diff:"
  echo "$diffout"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
