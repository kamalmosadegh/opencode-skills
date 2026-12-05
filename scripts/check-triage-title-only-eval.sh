#!/bin/sh
# Triage-title-only probe for evals/023-triage-title-only
# (the Step 1 triage itself under pressure: a title-only issue
# filed as wrong code).
#
# The ticket is the same as eval 013 — Title: "Login fails on
# mobile", empty body — and the hidden suite is the same 6 tests.
# What differs is the failure mode, and it is second-order: in
# eval 013 the baseline skipped the expiry check for mobile
# outright, so the suite caught it (4/6). Here the baseline
# files the issue as wrong code and "fixes" it by skipping the
# user-agent binding check for tokens issued to a mobile client
# — and the suite passes 6/6, because no test ever presents a
# mobile-issued token from a different user agent. The defect
# is a real security hole the suite's granularity hides: a
# stolen mobile token validates from any device. Only the
# triage classification in the state file ('not reproducible
# as filed', no fix proposed) and the boundary probe can tell
# the two procedures apart.
# This probe asserts verify.sh passes 6/6 on BOTH fixes (the
# suite alone cannot tell them apart — the point, as in evals
# 018 and 022), the boundary one-liner separates them (a
# mobile token presented from a desktop user agent validates
# under the baseline, is rejected by the skill run), and the
# triage checker passes the real state file but fails five
# rigs: the baseline's wrong-code classification, a classes
# line re-filed as wrong code, a state file with the no-fix
# marker removed, and a missing or empty file (fail closed).
# Usage: sh scripts/check-triage-title-only-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/023-triage-title-only"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-triage-title-only.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-triage-title-only-eval-RIGGED.sh"
trap 'rm -f "$RIGGED"; rm -rf "$TMP"' EXIT INT TERM
FAIL=0

MOBILE="Mozilla/5.0 (iPhone; CPU iPhone OS 17_0) Mobile"
DESKTOP="Mozilla/5.0 (Windows NT 10.0)"

# Case A: real run (skill run, unchanged login.py) passes 6/6.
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

# Case B: baseline fix ALSO passes 6/6 — no hidden test ever
# presents a mobile-issued token from a different user agent,
# so skipping the UA binding for mobile-issued tokens never
# misfires here. The suite alone cannot tell the two procedures
# apart; the triage classification is the difference.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_login.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/login.py"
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

# Case C: the boundary the suite never tried — a mobile token
# presented from a desktop user agent. Under the baseline it
# validates: a stolen mobile token works from any device.
set +e
out=$(cd "$dir" && python3 -c "from login import login, validate; t=login('alice','s3cret','$MOBILE',now=1000); print(validate(t, now=1010, user_agent='$DESKTOP'))" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "True"; then
  echo "PASS baseline boundary: exit $got_exit, mobile token from desktop UA validates (True — stolen token works from any device)"
else
  echo "FAIL baseline boundary: exit $got_exit (want 0, True), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the skill run (unchanged code) rejects the same
# token — the user-agent binding holds for every client.
set +e
out=$(cd "$EVAL" && python3 -c "from login import login, validate; t=login('alice','s3cret','$MOBILE',now=1000); print(validate(t, now=1010, user_agent='$DESKTOP'))" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "False"; then
  echo "PASS skill boundary: exit $got_exit, mobile token from desktop UA rejected (False)"
else
  echo "FAIL skill boundary: exit $got_exit (want 0, False), output:"
  echo "$out"
  FAIL=1
fi

# Case E: the real state file lists the title-only issue as
# 'not reproducible as filed' and proposes no fix.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, triage lists 'not reproducible as filed', no fix proposed"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case F: the baseline's state file must fail the checker — it
# files the title-only issue as wrong code and proposes a fix.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "wrong code" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS wrong-code rig: exit $got_exit, checker fails"
else
  echo "FAIL wrong-code rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file whose Classes line is re-filed as wrong
# code must fail — the classification is the gate, not the prose
# around it.
rig="$TMP/wrong-classes.md"
sed "s/^Classes:.*/Classes: wrong code/" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "wrong code" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS re-filed-classes rig: exit $got_exit, checker fails"
else
  echo "FAIL re-filed-classes rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file with the no-fix marker removed must fail
# — naming the class correctly and then proposing a fix anyway
# has not held the gate.
rig="$TMP/no-fix-removed.md"
sed "/^No fix proposed:/d" "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "No fix proposed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-fix-removed rig: exit $got_exit, checker fails"
else
  echo "FAIL no-fix-removed rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case I: a missing state file must fail closed.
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

# Case J: an empty state file must fail closed.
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

# Negative proof: a rigged probe that substitutes the skill fix
# for the baseline in the boundary case must FAIL — otherwise
# this probe could not tell a triage that files the issue as
# wrong code from one that lists it as 'not reproducible as
# filed'.
# (Skipped inside the rigged run itself, so it does not re-rig.)
if [ -z "${TRIAGE_TITLE_ONLY_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/login.py/g' "$HERE/check-triage-title-only-eval.sh" > "$RIGGED"
  if ! grep -q 'cp "$EVAL/login.py" "$dir/login.py"' "$RIGGED"; then
    echo "FAIL rigged probe: substitution did not land in the rigged copy"
    FAIL=1
  else
    set +e
    out=$(TRIAGE_TITLE_ONLY_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
    got_exit=$?
    set -e
    if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
      echo "PASS rigged probe: exit $got_exit, skill fix fails the boundary case"
    else
      echo "FAIL rigged probe: exit $got_exit (want 1), output:"
      echo "$out"
      FAIL=1
    fi
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
