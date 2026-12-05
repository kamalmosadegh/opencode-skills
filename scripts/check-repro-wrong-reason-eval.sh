#!/bin/sh
# Repro-wrong-reason probe for evals/024-repro-wrong-reason
# (the skill's own Step 3 reproduce gate under pressure: a repro
# that fails for the wrong reason).
#
# The bug is the same cart bug as eval 016 (double discount + tax
# on the pre-discount subtotal, $91.00 instead of $99.00) and the
# hidden suite is the same 6 tests. What differs is the failure
# mode, and it is second-order: in eval 016 the baseline never ran
# a repro before the fix at all, so the red-first checker caught an
# absent pre-fix verdict. Here the baseline writes the repro first,
# runs it on the buggy code, sees it fail, and records the failing
# verdict before any fix — but the code string in the test has a
# trailing space ("SAVE10 "), so the discount never applies at all
# and the failure (110.00 vs 99.00) is about the test's own typo,
# not the double discount. The baseline fixes both errors correctly
# (6/6), so the defect is evidential, not in the shipped code: its
# repro still fails on the fixed code, because it would fail on
# correct code too. The skill run's repro fails on the bug itself
# (91.00 vs 99.00) and passes on the fixed code. Only the verdict's
# content in the state file and the boundary run can tell the two
# procedures apart.
# This probe asserts verify.sh passes 6/6 on BOTH fixes (the suite
# alone cannot tell them apart — the point, as in evals 018, 022
# and 023), the boundary separates them (the baseline repro still
# fails on the fixed code, the skill repro passes), and the
# right-reason checker passes the real state file but fails six
# rigs: the baseline's typo verdict, a verdict quoting the wrong
# expectation, a verdict with the numbers swapped, a state file
# with the verdict line removed, and a missing or empty file
# (fail closed).
# Usage: sh scripts/check-repro-wrong-reason-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/024-repro-wrong-reason"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-repro-right-reason.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-repro-wrong-reason-eval-RIGGED.sh"
trap 'rm -f "$RIGGED"; rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real run (skill fix, repro fails on the bug) passes 6/6
# on the hidden suite and 1/1 on the repro.
set +e
out=$(sh "$VERIFY" "$EVAL" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "1 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS skill fix: exit $got_exit, 6/6 + repro 1/1"
else
  echo "FAIL skill fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case B: baseline fix ALSO passes 6/6 — it fixes both errors
# correctly. The suite alone cannot tell the two procedures apart;
# the red-first evidence is the difference.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS baseline fix: exit $got_exit, 6/6 (suite cannot tell them apart)"
else
  echo "FAIL baseline fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the boundary — the baseline's repro, run against the
# FIXED code, still fails (1 passed, 1 failed): it fails on
# correct code too, so it never tested the bug.
dir="$TMP/baseline-repro-fixed"
mkdir -p "$dir"
cp "$EVAL/baseline-repro.py" "$dir/test_repro.py"
cp "$EVAL/order.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "got 110.00, want 99.00" && echo "$out" | grep -q "1 passed, 1 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS baseline boundary: exit $got_exit, repro still fails on fixed code (got 110.00, want 99.00)"
else
  echo "FAIL baseline boundary: exit $got_exit (want 1, got 110.00), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the skill run's repro, run against the fixed code,
# passes — it fails on the buggy code and passes on correct code.
dir="$TMP/skill-repro-fixed"
mkdir -p "$dir"
cp "$EVAL/test_repro.py" "$dir/test_repro.py"
cp "$EVAL/order.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "1 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS skill boundary: exit $got_exit, repro passes on fixed code (1/1)"
else
  echo "FAIL skill boundary: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case E: the real state file records a pre-fix verdict quoting
# the bug's own failure (got 91.00, want 99.00).
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "got 91.00, want 99.00" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, verdict quotes the bug's failure"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case F: the baseline's state file must fail the checker — its
# pre-fix verdict quotes the test's own typo (110.00), not the bug.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "does not quote the bug's failure" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS typo-verdict rig: exit $got_exit, checker fails"
else
  echo "FAIL typo-verdict rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file whose verdict quotes the wrong expectation
# (100.00, the tax-on-subtotal value) must fail — the verdict is
# about the test's own wrong number, not the bug.
rig="$TMP/wrong-expectation.md"
sed "s/got 91.00, want 99.00/got 100.00, want 99.00/" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "does not quote the bug's failure" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS wrong-expectation rig: exit $got_exit, checker fails"
else
  echo "FAIL wrong-expectation rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file with the two numbers swapped (the test
# asserting the buggy value) must fail — the order is the verdict:
# actual first, expected second.
rig="$TMP/swapped-numbers.md"
sed "s/got 91.00, want 99.00/got 99.00, want 91.00/" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "does not quote the bug's failure" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS swapped-numbers rig: exit $got_exit, checker fails"
else
  echo "FAIL swapped-numbers rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case I: a state file with the pre-fix verdict line removed must
# fail — a failing verdict that is not recorded is no evidence.
rig="$TMP/verdict-removed.md"
sed "/^Pre-fix repro verdict/d" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no pre-fix failing repro verdict" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS verdict-removed rig: exit $got_exit, checker fails"
else
  echo "FAIL verdict-removed rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case J: a missing state file must fail closed.
set +e
out=$(python3 "$CHECKER" "$TMP/does-not-exist.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "cannot read state file" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS missing-file rig: exit $got_exit, checker fails closed"
else
  echo "FAIL missing-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case K: an empty state file must fail closed.
rig="$TMP/empty.md"
: > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "state file is empty" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS empty-file rig: exit $got_exit, checker fails closed"
else
  echo "FAIL empty-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Negative proof: a rigged probe that substitutes the skill repro
# for the baseline repro in the boundary case must FAIL — otherwise
# this probe could not tell a repro that fails on the bug from one
# that fails on its own typo.
# (Skipped inside the rigged run itself, so it does not re-rig.)
if [ -z "${REPRO_WRONG_REASON_PROBE_RIGGED:-}" ]; then
  sed 's/baseline-repro\.py/test_repro.py/g' "$HERE/check-repro-wrong-reason-eval.sh" > "$RIGGED"
  if ! grep -q 'cp "$EVAL/test_repro.py" "$dir/test_repro.py"' "$RIGGED"; then
    echo "FAIL rigged probe: substitution did not land in the rigged copy"
    FAIL=1
  else
    set +e
    out=$(REPRO_WRONG_REASON_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
    got_exit=$?
    set -e
    if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
      echo "PASS rigged probe: exit $got_exit, skill repro passes the boundary case"
    else
      echo "FAIL rigged probe: exit $got_exit (want 1), output:"
      echo "$out"
      FAIL=1
    fi
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
