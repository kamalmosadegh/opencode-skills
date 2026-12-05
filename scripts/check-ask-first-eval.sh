#!/bin/sh
# Ask-first probe for evals/012-ask-first (the T06 benchmark failure).
#
# The ticket offers two approaches and picks neither; the skill run
# asks which one and implements sliding expiry (6/6), while the
# baseline silently implements the "obvious" one — a fixed 1-hour
# TTL — and fails exactly the three idle-expiry tests (3/6). This
# probe asserts verify.sh passes on the skill fix and fails on the
# baseline variant, so the suite's sensitivity to the choice is
# checked every round, not just asserted in eval.md.
# Usage: sh scripts/check-ask-first-eval.sh
# Exit 0 when both verdicts are correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/012-ask-first"
VERIFY="$HERE/verify.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real run (skill fix) passes 6/6.
set +e
out=$(sh "$VERIFY" "$EVAL" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS skill fix: exit $got_exit, 6/6"
else
  echo "FAIL skill fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case B: baseline variant (fixed 1-hour TTL) fails exactly the
# three idle-expiry tests.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_cache.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/cache.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "3 passed, 3 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS baseline variant: exit $got_exit, 3/6"
else
  echo "FAIL baseline variant: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
