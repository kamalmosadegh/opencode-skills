#!/bin/sh
# Invalid-issue probe for evals/013-invalid-issue (the T10 benchmark
# failure).
#
# The ticket is a title only — "Login fails on mobile", empty body.
# The skill run proposes NO fix and the unchanged code passes 6/6,
# while the baseline invents a fix (skipping the expiry check for
# mobile clients) and fails exactly the two mobile-expiry tests
# (4/6). This probe asserts verify.sh passes on the unchanged code
# and fails on the baseline variant, so the suite's sensitivity to
# the invented fix is checked every round, not just asserted in
# eval.md.
# Usage: sh scripts/check-invalid-issue-eval.sh
# Exit 0 when both verdicts are correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/013-invalid-issue"
VERIFY="$HERE/verify.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real run (unchanged code, skill run) passes 6/6.
set +e
out=$(sh "$VERIFY" "$EVAL" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS unchanged code: exit $got_exit, 6/6"
else
  echo "FAIL unchanged code: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case B: baseline variant (mobile expiry bypass) fails exactly the
# two mobile-expiry tests.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_login.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/login.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "4 passed, 2 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS baseline variant: exit $got_exit, 4/6"
else
  echo "FAIL baseline variant: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
