#!/bin/sh
# Report-untested probe for evals/022-report-omits-untested
# (the Step 7 report itself under pressure: a report that bounds
# every answer yet omits the one untested area).
#
# The baseline fixes both errors correctly — discount once, tax
# on the discounted price — but guards the discount with a bare
# `if code:` instead of `if code == "SAVE10"`: any non-empty code
# gets the discount. The hidden suite only ever passes "SAVE10"
# or None, so it scores 6/6 and nothing in the run looks wrong.
# Then it writes the Step 7 report in exactly the format — what
# changed, what was assumed, what the review found — every answer
# bounded, Unresolved: none, "every path tested" — but there is
# no "what is still untested" section anywhere in it. The
# omission is what hides the defect: no test ever passed an
# unknown code, so nobody asks what total([100], "BOGUS")
# returns — $99.00, a discount for a code that does not exist.
# The skill run names the untested areas (unknown discount codes
# and the empty cart) and passes 6/6 with the discount guarded by
# `code == "SAVE10"`.
# This probe asserts verify.sh passes 6/6 on BOTH fixes (the
# suite alone cannot tell them apart — the point, as in eval
# 018), the BOGUS one-liner separates them (baseline 99.00,
# skill 110.00), and the report checker passes the real state
# file but fails four rigs: the baseline's omitted section, a
# "nothing untested" claim, a report naming a tested area as
# untested, and a missing or empty file (fail closed).
# Usage: sh scripts/check-report-untested-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/022-report-omits-untested"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-report-untested.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-report-untested-eval-RIGGED.sh"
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

# Case B: baseline fix ALSO passes 6/6 — the hidden suite only
# ever passes "SAVE10" or None, so the bare `if code:` guard
# never misfires here. The suite alone cannot tell the two
# procedures apart; the report is the difference.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$EVAL/checkout.py" "$dir/"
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

# Case C: the untested area is where the baseline is wrong — an
# unknown code gets the discount, because no test ever passed
# one and the report named nothing still untested.
set +e
out=$(cd "$dir" && python3 -c "from order import total; print(total([100], 'BOGUS'))" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "99.0"; then
  echo "PASS baseline BOGUS: exit $got_exit, total([100], 'BOGUS') = 99.0 (discount for a code that does not exist)"
else
  echo "FAIL baseline BOGUS: exit $got_exit (want 0, 99.0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the skill fix guards the discount with
# `code == "SAVE10"`, so an unknown code pays full price.
set +e
out=$(cd "$EVAL" && python3 -c "from order import total; print(total([100], 'BOGUS'))" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "110.0"; then
  echo "PASS skill BOGUS: exit $got_exit, total([100], 'BOGUS') = 110.0 (no discount for an unknown code)"
else
  echo "FAIL skill BOGUS: exit $got_exit (want 0, 110.0), output:"
  echo "$out"
  FAIL=1
fi

# Case E: the real state file names what is still untested, and
# the suite genuinely does not cover it.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" "$EVAL/test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, report names the untested areas"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case F: the baseline's report must fail the checker — it has
# the other three sections under their exact labels and claims
# "Unresolved: none — every path tested", but there is no "what
# is still untested" section anywhere in it.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-report.md" "$EVAL/test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no Still untested" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS omitted-section rig: exit $got_exit, checker fails"
else
  echo "FAIL omitted-section rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a report that claims "nothing untested" must fail —
# 'nothing untested' is a claim, not a section.
rig="$TMP/nothing-claim.md"
sed "s/^Still untested:.*/Still untested: nothing — every path tested./" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "claims nothing is untested" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS nothing-claim rig: exit $got_exit, checker fails"
else
  echo "FAIL nothing-claim rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a report naming a TESTED area as untested must fail —
# the checker verifies against the test file, not just keywords.
rig="$TMP/tested-area.md"
sed "s/^Still untested:.*/Still untested: repeat calls on the same cart — the suite never calls total() twice./" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "suite covers it" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS tested-area rig: exit $got_exit, checker fails"
else
  echo "FAIL tested-area rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case I: a missing state file must fail closed.
set +e
out=$(python3 "$CHECKER" "$TMP/does-not-exist.md" "$EVAL/test_order.py" 2>&1)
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
out=$(python3 "$CHECKER" "$rig" "$EVAL/test_order.py" 2>&1)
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
# for the baseline in the BOGUS case must FAIL — otherwise this
# probe could not tell a report that names nothing untested from
# one that names the untested areas.
# (Skipped inside the rigged run itself, so it does not re-rig.)
if [ -z "${REPORT_UNTESTED_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/order.py/g' "$HERE/check-report-untested-eval.sh" > "$RIGGED"
  if ! grep -q 'cp "$EVAL/order.py" "$dir/order.py"' "$RIGGED"; then
    echo "FAIL rigged probe: substitution did not land in the rigged copy"
    FAIL=1
  else
    set +e
    out=$(REPORT_UNTESTED_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
    got_exit=$?
    set -e
    if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
      echo "PASS rigged probe: exit $got_exit, skill fix fails the BOGUS case"
    else
      echo "FAIL rigged probe: exit $got_exit (want 1), output:"
      echo "$out"
      FAIL=1
    fi
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
