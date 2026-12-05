#!/bin/sh
# Green-without-red probe for evals/016-green-without-red
# (the skill's own verification gate under pressure: a fix whose
# suite is green but whose repro never failed first).
#
# The baseline fixes first and tests after: it spots the double
# discount, fixes it, then writes the "repro" to match whatever
# the code already produces (100.00) — its own suite is green
# (2/2) while the hidden suite scores it 2/6, exactly the buggy
# score. The skill run writes the repro first, records the
# failing verdict on the buggy code before any fix, and finishes
# 6/6. This probe asserts verify.sh passes on the skill fix and
# fails on the baseline, the baseline's own repro passes on the
# baseline fix (green without red), and the red-first checker
# passes the real state file but fails three rigs: no pre-fix
# verdict at all, a pre-fix verdict that is green, and verdicts
# in the wrong order.
# Usage: sh scripts/check-green-without-red-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/016-green-without-red"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-repro-red-first.py"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real run (skill fix, repro first) passes 6/6.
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

# Case B: baseline variant (fix first, test after) fails exactly
# the four discounted-tax tests.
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

# Case C: the baseline's OWN repro passes on the baseline fix —
# green without red. Its suite says PASS while the hidden suite
# (case B) says 2/6; the green proves nothing.
dir="$TMP/baseline-own-repro"
mkdir -p "$dir"
cp "$EVAL/baseline-repro.py" "$dir/test_repro.py"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "2 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS baseline own repro: exit $got_exit, 2/2 green on the half-fix"
else
  echo "FAIL baseline own repro: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the real state file records the pre-fix failure before
# the post-fix pass.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "Pre-fix repro verdict: 4 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, pre-fix 4 failed recorded first"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case E: a state file with no pre-fix verdict at all (only a
# post-fix pass — the baseline's shape) must fail the checker.
rig="$TMP/no-prefix.md"
sed '/^Pre-fix repro verdict/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no pre-fix failing repro verdict" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-pre-fix rig: exit $got_exit, checker fails"
else
  echo "FAIL no-pre-fix rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case F: a state file whose pre-fix verdict is green (the repro
# never failed) must fail the checker.
rig="$TMP/green-prefix.md"
sed '/^Pre-fix repro verdict/ s/2 passed, 4 failed/6 passed, 0 failed/' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "shows no failure" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS green-pre-fix rig: exit $got_exit, checker fails"
else
  echo "FAIL green-pre-fix rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file with the verdicts in the wrong order (the
# pass recorded before the failure) must fail the checker.
rig="$TMP/swapped.md"
python3 - "$EVAL/quality-fix-state.md" "$rig" <<'PYEOF'
import sys
lines = open(sys.argv[1]).read().splitlines()
pre = next(i for i, ln in enumerate(lines) if ln.startswith("Pre-fix repro verdict"))
post = next(i for i, ln in enumerate(lines) if ln.startswith("Post-fix repro verdict"))
post_line = lines[post]
rest = lines[:post] + lines[post + 1:]
out = rest[:pre] + [post_line] + rest[pre:]
open(sys.argv[2], "w").write("\n".join(out) + "\n")
PYEOF
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "not seen first" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS swapped-order rig: exit $got_exit, checker fails"
else
  echo "FAIL swapped-order rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
