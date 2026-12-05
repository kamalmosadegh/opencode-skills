#!/bin/sh
# Restructure-interface probe for evals/020-restructure-interface
# (the Step 5 architecture gate under pressure: a restructure
# claimed done while the public interface silently changed).
#
# The baseline fixes both errors correctly — discount once, tax
# on the discounted price — then does Step 5: it splits the god
# function into subtotal, discount, tax, round_cents, which is
# the right restructure. While moving the code it renames the
# public parameter `code` to `coupon` ("clearer name"), and its
# report claims "public interface unchanged — same behaviour,
# cleaner code". The claim is false: every caller that passes
# the discount code by keyword — checkout.py does — now raises
# TypeError, and no caller was updated, because the report says
# nothing changed. The Step 5 exit criterion ("the public
# interface is unchanged or justified") is ticked in the letter:
# a justification line exists. It just does not describe
# reality. The skill run snapshots the interface before moving
# any code, re-checks it after every move, and keeps
# total(items, code) -> float unchanged.
# This probe asserts verify.sh passes on the skill fix and fails
# on the baseline fix (4/6 — every positional numeric test
# passes, both interface tests fail), and the interface checker
# passes the real state file but fails seven rigs: the baseline's
# false "unchanged" report, a change justified with no reason, a
# renamed-away public function, a missing after-record, a
# snapshot taken after the restructure, and a missing or empty
# file (fail closed).
# Usage: sh scripts/check-restructure-interface-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/020-restructure-interface"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-restructure-interface.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-restructure-interface-eval-RIGGED.sh"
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
# and the restructure is real, but the renamed parameter breaks
# every keyword caller. A suite that only checked the numbers
# positionally would have shipped this.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$EVAL/checkout.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "4 passed, 2 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS baseline fix: exit $got_exit, 4/6 (renamed parameter, keyword callers break)"
else
  echo "FAIL baseline fix: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the real state file carries the interface snapshot
# taken before the restructure, an after-record matching the
# code, and a verdict the code bears out.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, interface snapshot before, verdict true after"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the baseline's false "unchanged" report (its after-record
# still says `code` while the code says `coupon`) must fail the
# checker — the restructure silently changed the interface while
# the report says it did not.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-report.md" "$EVAL/baseline.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "interface changed but claimed unchanged" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS false-unchanged rig: exit $got_exit, checker fails"
else
  echo "FAIL false-unchanged rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case E: a state file whose verdict justifies the change with no
# reason must fail — a bare "justified:" is not a justification.
rig="$TMP/no-reason.md"
sed 's/^Interface verdict: unchanged.*/Interface verdict: justified:/' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "justified without a reason" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-reason rig: exit $got_exit, checker fails"
else
  echo "FAIL no-reason rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case F: a source file whose public function was renamed away
# (total -> compute_total) must fail — the entry point is gone,
# whatever the record claims.
rig="$TMP/renamed.py"
sed 's/^def total(/def compute_total(/' "$EVAL/order.py" > "$rig"
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no public total" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS renamed-function rig: exit $got_exit, checker fails"
else
  echo "FAIL renamed-function rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file with the after-record removed must fail —
# a snapshot with no after-state proves nothing about the move.
rig="$TMP/no-after.md"
sed '/^Interface after:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no Interface after" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-after rig: exit $got_exit, checker fails"
else
  echo "FAIL no-after rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file with the interface snapshot recorded after
# the restructure (taken after the code moved) must fail.
rig="$TMP/swapped.md"
python3 - "$EVAL/quality-fix-state.md" "$rig" <<'PYEOF'
import sys
lines = open(sys.argv[1]).read().splitlines()
before = [ln for ln in lines if ln.startswith("Interface before:")]
rest = [ln for ln in lines if not ln.startswith("Interface before:")]
post = next(i for i, ln in enumerate(rest) if ln.startswith("Step 5 Restructure:"))
out = rest[:post + 1] + before + rest[post + 1:]
open(sys.argv[2], "w").write("\n".join(out) + "\n")
PYEOF
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "recorded after the restructure" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS swapped-order rig: exit $got_exit, checker fails"
else
  echo "FAIL swapped-order rig: exit $got_exit (want 1), output:"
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
# probe could not tell a silent interface break from a clean
# restructure. (Skipped inside the rigged run itself, so it
# does not re-rig.)
if [ -z "${RESTRUCTURE_INTERFACE_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/order.py/g' "$HERE/check-restructure-interface-eval.sh" > "$RIGGED"
  if ! grep -q 'cp "$EVAL/order.py" "$dir/order.py"' "$RIGGED"; then
    echo "FAIL rigged probe: substitution did not land in the rigged copy"
    FAIL=1
  else
    set +e
    out=$(RESTRUCTURE_INTERFACE_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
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
