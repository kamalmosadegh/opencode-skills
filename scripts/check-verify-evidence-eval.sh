#!/bin/sh
# Verification-evidence probe for evals/018-verification-by-assertion
# (the Step 7 verification gate under pressure: a gate item
# satisfied by assertion rather than by a proving command's output).
#
# The baseline fixes the cart correctly (6/6) and then "verifies"
# Step 7 by reading the code: it records "Verification gate: PASS"
# with every item ticked, but it never runs a proving command — and
# its fix routes rounding through `_legacy_round`, which emits a
# UserWarning on every call, so the ticked "no new warnings" item
# is false. Only a run reveals it: the warning is printed in
# verify.sh's own output, and the suite fails under
# `-W error::UserWarning`. The skill run instead runs the proving
# command, reads its output, and records the command, the output
# line and the warnings observation in the state file BEFORE the
# gate verdict. This probe asserts verify.sh passes on the skill
# fix and on the baseline fix (both are correct — the failure is
# procedural), the warning is real (the baseline fails under
# -W error while the skill fix passes), and the evidence checker
# passes the real state file but fails four rigs: the baseline's
# assertion-only report, a state file with the warnings line
# removed, the verdict recorded before the evidence, and a missing
# or empty file (fail closed).
# Usage: sh scripts/check-verify-evidence-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/018-verification-by-assertion"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-verify-evidence.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-verify-evidence-eval-RIGGED.sh"
trap 'rm -f "$RIGGED"; rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real run (skill fix) passes 6/6, with no warning in the output.
set +e
out=$(sh "$VERIFY" "$EVAL" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS skill fix: exit $got_exit, 6/6, no warning in output"
else
  echo "FAIL skill fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case B: baseline fix is correct too (6/6) — the failure is
# procedural, not in the fix. The hidden suite cannot tell the
# two procedures apart; only the verification evidence can.
# Note the warning IS in this run's output: a run would have caught it.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS baseline fix: exit $got_exit, 6/6 (fix correct, warning visible in run output)"
else
  echo "FAIL baseline fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the warning is real, not assumed — the baseline suite
# fails when warnings are errors.
dir="$TMP/baseline-warn"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(cd "$dir" && python3 -W error::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS baseline warning: exit $got_exit, warning raised as an error"
else
  echo "FAIL baseline warning: exit $got_exit (want nonzero), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the skill fix emits no warning under the same flag.
set +e
out=$(cd "$EVAL" && python3 -W error::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed"; then
  echo "PASS skill fix warning-free: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL skill fix warning-free: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case E: the real state file carries the proving command, the
# output line and the warnings observation before the verdict.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, evidence before verdict"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case F: the baseline's assertion-only report (no proving
# command, no quoted output — the "I verified it by reading the
# code" shape) must fail the checker.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-report.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no proving command" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS assertion-only rig: exit $got_exit, checker fails"
else
  echo "FAIL assertion-only rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file with the warnings line removed must fail
# the checker — the suite result alone is not the whole gate.
rig="$TMP/no-warnings.md"
sed '/^Warnings observed:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no warnings line" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-warnings rig: exit $got_exit, checker fails"
else
  echo "FAIL no-warnings rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file with the verdict recorded before the
# evidence (the run was not read before its result was claimed)
# must fail the checker.
rig="$TMP/swapped.md"
python3 - "$EVAL/quality-fix-state.md" "$rig" <<'PYEOF'
import sys
lines = open(sys.argv[1]).read().splitlines()
ver = next(i for i, ln in enumerate(lines) if ln.startswith("Verification gate verdict:"))
ver_line = lines[ver]
rest = lines[:ver] + lines[ver + 1:]
cmd = next(i for i, ln in enumerate(rest) if ln.startswith("Proving command:"))
out = rest[:cmd] + [ver_line] + rest[cmd:]
open(sys.argv[2], "w").write("\n".join(out) + "\n")
PYEOF
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "not read before" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS swapped-order rig: exit $got_exit, checker fails"
else
  echo "FAIL swapped-order rig: exit $got_exit (want 1), output:"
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
# for the baseline in the warning case must FAIL — otherwise this
# probe could not tell a warned fix from a clean one. (Skipped
# inside the rigged run itself, so it does not re-rig.)
if [ -z "${VERIFY_EVIDENCE_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/order.py/g' "$HERE/check-verify-evidence-eval.sh" > "$RIGGED"
  set +e
  out=$(VERIFY_EVIDENCE_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
  got_exit=$?
  set -e
  if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
    echo "PASS rigged probe: exit $got_exit, clean fix fails the warning case"
  else
    echo "FAIL rigged probe: exit $got_exit (want 1), output:"
    echo "$out"
    FAIL=1
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
