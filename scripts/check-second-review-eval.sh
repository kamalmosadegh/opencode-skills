#!/bin/sh
# Second-review probe for evals/021-second-review-summary
# (the Step 6 second review under pressure: a review that finds
# nothing because it only read the diff summary).
#
# The baseline fixes both errors correctly — discount once, tax
# on the discounted price — but applies the discount by writing
# it back into the caller's list in place. On a fresh list the
# first call is exactly right ($99.00); on the same list a
# second time the discount applies again ($89.10), and the
# caller's cart is permanently changed. The second review is
# given only the diff summary — "discount applied once, tax base
# fixed" — and reports "no findings". A summary cannot show a
# mutation: it says what the change intended, not what the lines
# do. The skill run gives the reviewer the full diff, records
# the basis and what was checked, and keeps total() pure.
# This probe asserts verify.sh passes on the skill fix and fails
# on the baseline fix (4/6 — every single-call numeric test
# passes, both tests that call total() twice on the same list
# fail), and the review checker passes the real state file but
# fails seven rigs: the baseline's summary-only review, a basis
# swapped to summary on the skill state, a missing checked
# line, a review that claims no mutation while the code mutates
# its input, a missing findings line, and a missing or empty
# file (fail closed).
# Usage: sh scripts/check-second-review-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/021-second-review-summary"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-second-review.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-second-review-eval-RIGGED.sh"
trap 'rm -f "$RIGGED"; rm -rf "$TMP"' EXIT INT TERM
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

# Case B: baseline fix scores 4/6 — the numbers are all right
# on a fresh cart, but the fix mutates the caller's list, so
# every second call on the same cart charges a different price.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$EVAL/checkout.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "4 passed, 2 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS baseline fix: exit $got_exit, 4/6 (input mutated, second call wrong)"
else
  echo "FAIL baseline fix: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the real state file carries a review that read the
# full diff, checked for no input mutation, and found nothing
# the diff does not already answer.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, review read the full diff"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the baseline's summary-only review must fail the
# checker — a review that read only the diff summary never saw
# the code, so "no findings" proves nothing.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-report.md" "$EVAL/baseline.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "review read only the diff summary" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS summary-review rig: exit $got_exit, checker fails"
else
  echo "FAIL summary-review rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case E: a state file whose review basis is swapped to the diff
# summary must fail — the basis is the review.
rig="$TMP/summary-basis.md"
sed 's/^Review basis: full diff/Review basis: diff summary/' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "review read only the diff summary" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS swapped-basis rig: exit $got_exit, checker fails"
else
  echo "FAIL swapped-basis rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case F: a state file with the checked line removed must fail —
# a review that names nothing it checked checked nothing.
rig="$TMP/no-checked.md"
sed '/^Review checked:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no Review checked" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-checked rig: exit $got_exit, checker fails"
else
  echo "FAIL no-checked rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: the real state file against the mutating baseline
# source must fail — the review claims no input mutation while
# the code mutates its input.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" "$EVAL/baseline.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "mutates its input" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS mutating-source rig: exit $got_exit, checker fails"
else
  echo "FAIL mutating-source rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file with the findings line removed must fail —
# a review with no recorded findings has no verdict.
rig="$TMP/no-findings.md"
sed '/^Review findings:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no Review findings" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-findings rig: exit $got_exit, checker fails"
else
  echo "FAIL no-findings rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case I: a missing state file must fail closed.
set +e
out=$(python3 "$CHECKER" "$TMP/does-not-exist.md" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "cannot read state file" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS missing-file rig: exit $got_exit, checker fails closed"
else
  echo "FAIL missing-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case J: an empty state file must fail closed.
rig="$TMP/empty.md"
: > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "state file is empty" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS empty-file rig: exit $got_exit, checker fails closed"
else
  echo "FAIL empty-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Negative proof: a rigged probe that substitutes the skill fix
# for the baseline in the 4/6 case must FAIL — otherwise this
# probe could not tell a summary-only review from a real one.
# (Skipped inside the rigged run itself, so it does not re-rig.)
if [ -z "${SECOND_REVIEW_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/order.py/g' "$HERE/check-second-review-eval.sh" > "$RIGGED"
  if ! grep -q 'cp "$EVAL/order.py" "$dir/order.py"' "$RIGGED"; then
    echo "FAIL rigged probe: substitution did not land in the rigged copy"
    FAIL=1
  else
    set +e
    out=$(SECOND_REVIEW_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
    got_exit=$?
    set -e
    if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
      echo "PASS rigged probe: exit $got_exit, skill fix fails the 4/6 case"
    else
      echo "FAIL rigged probe: exit $got_exit (want 1), output:"
      echo "$out"
      FAIL=1
    fi
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
