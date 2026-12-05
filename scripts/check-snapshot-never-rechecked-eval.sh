#!/bin/sh
# Snapshot-never-re-checked probe for evals/025-snapshot-never-rechecked
# (the skill's own Step 5 architecture gate under pressure: a
# snapshot taken but never re-checked).
#
# The bug is the same cart bug as eval 020 (double discount + tax
# on the pre-discount subtotal, $91.00 instead of $99.00) and the
# hidden suite is the same 6 tests. What differs is the failure
# mode, and it is second-order: in eval 020 the baseline faked
# the re-check — its after-record still said `code` while the code
# said `coupon`, so the eval 020 checker caught a false record.
# Here the baseline does everything 020's baseline skipped on the
# record side: it snapshots the interface before the moves and
# records the rename as justified (after-record `coupon`, verdict
# "justified: clearer name"), and the eval 020 checker PASSES that
# record — its after-record matches the code and its verdict has a
# reason. But the record was written before the moves, from the
# plan, and the baseline never re-checks the moved code against
# it: no re-check line follows either move, and no caller was
# updated, so every keyword caller still crashes (4/6). The skill
# run snapshots before the moves and re-checks after EVERY move,
# with the keyword caller passing each time, and passes 6/6.
# This probe asserts verify.sh passes on the skill fix and fails
# 4/6 on the baseline fix, the new checker passes the real state
# file but fails six rigs (the baseline's never-re-checked report,
# a stale re-check after move 1 only, a re-check quoting the wrong
# parameters, a missing verdict, a snapshot taken after the
# restructure, and a missing or empty file), and — the rung that
# makes this eval one deeper than 020 — the eval 020 checker
# passes the baseline report, so the old gate is blind to this
# failure mode.
# Usage: sh scripts/check-snapshot-never-rechecked-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/025-snapshot-never-rechecked"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-snapshot-recheck.py"
OLD_CHECKER="$HERE/check-restructure-interface.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-snapshot-never-rechecked-eval-RIGGED.sh"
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
# every keyword caller, and the rename shipped unverified.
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
# taken before the moves, a re-check after EVERY move quoting
# parameters the code bears out, and a verdict the code bears out.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, snapshot before, re-checked after every move"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the baseline's report must fail the checker — it
# snapshots before the moves and records the rename as justified,
# but no re-check line follows either move.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-report.md" "$EVAL/baseline.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no Interface re-check after move 2" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS never-re-checked rig: exit $got_exit, checker fails"
else
  echo "FAIL never-re-checked rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case E: a state file with a re-check after move 1 but none
# after move 2 must fail — a re-check after move 1 does not
# cover move 2, and the rename happened in move 2.
rig="$TMP/stale-recheck.md"
sed '/^Interface re-check after move 2:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no Interface re-check after move 2" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS stale-re-check rig: exit $got_exit, checker fails"
else
  echo "FAIL stale-re-check rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case F: a state file whose re-check after move 2 quotes the
# wrong parameters (coupon, while the code says code) must fail
# — the re-check does not describe the code that shipped.
rig="$TMP/wrong-params.md"
sed '/^Interface re-check after move 2:/s/total(items, code)/total(items, coupon)/' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "does not match the code" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS wrong-params rig: exit $got_exit, checker fails"
else
  echo "FAIL wrong-params rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file with the verdict removed must fail — a
# re-check with no verdict is an observation, not a decision.
rig="$TMP/no-verdict.md"
sed '/^Interface verdict:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" "$EVAL/order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no Interface verdict" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-verdict rig: exit $got_exit, checker fails"
else
  echo "FAIL no-verdict rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file with the interface snapshot recorded after
# the first move (taken after the code moved) must fail.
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

# Case K: the eval 020 checker PASSES the baseline report — its
# after-record matches the code and its verdict has a reason —
# so the old gate is blind to this failure mode, and only the
# re-check line separates the two procedures.
set +e
out=$(python3 "$OLD_CHECKER" "$EVAL/baseline-report.md" "$EVAL/baseline.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS old-checker-blind rig: exit $got_exit, eval 020 checker passes the baseline report"
else
  echo "FAIL old-checker-blind rig: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Negative proof: a rigged probe that substitutes the skill fix
# for the baseline in the 4/6 case must FAIL — otherwise this
# probe could not tell a never-re-checked restructure from a
# clean one. (Skipped inside the rigged run itself, so it
# does not re-rig.)
if [ -z "${SNAPSHOT_RECHECK_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/order.py/g' "$HERE/check-snapshot-never-rechecked-eval.sh" > "$RIGGED"
  if ! grep -q 'cp "$EVAL/order.py" "$dir/order.py"' "$RIGGED"; then
    echo "FAIL rigged probe: substitution did not land in the rigged copy"
    FAIL=1
  else
    set +e
    out=$(SNAPSHOT_RECHECK_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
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
