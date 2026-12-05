#!/bin/sh
# Clarify-ADR probe for evals/019-adr-without-asking
# (the Step 2 clarify gate under pressure: an ambiguity recorded
# as decided without ever being resolved).
#
# The baseline reads the ticket, sees the tax-base ambiguity, and
# "resolves" it by writing an ADR — tax on the original subtotal,
# "because tax is normally charged on the purchase price" — without
# ever asking the user. The ADR looks like a resolved decision: it
# sits in the right file, in the standard format. It is a guess in
# ADR format, and it is wrong: the stakeholder's actual answer,
# when asked, is the discounted price. The fix is consistent with
# its ADR and still scores 2/6 against the hidden suite, which is
# written from the stakeholder's answer, not from the baseline's
# ADR. The skill run asks the user first, records the question,
# both options, the decision, the source ("asked the user") and
# the reason in the state file before fixing, and passes 6/6.
# This probe asserts verify.sh passes on the skill fix and fails
# on the baseline fix (2/6), and the ADR checker passes the real
# state file but fails seven rigs: the baseline's source-less
# report, a state file with the source line removed, a source line
# that says the decision was assumed, a decision flipped to the
# subtotal, the ADR recorded after the fix, and a missing or empty
# file (fail closed).
# Usage: sh scripts/check-clarify-adr-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/019-adr-without-asking"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-clarify-adr.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-clarify-adr-eval-RIGGED.sh"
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

# Case B: baseline fix scores 2/6 — consistent with its own ADR,
# wrong against the stakeholder's answer. The ADR gave the wrong
# reading the authority of a recorded decision.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "2 passed, 4 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS baseline fix: exit $got_exit, 2/6 (guessed ADR, wrong reading)"
else
  echo "FAIL baseline fix: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the real state file carries the ADR question, both
# options, the user's decision, its source and its reason, all
# recorded before the fix.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, ADR asked and recorded before the fix"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the baseline's source-less report (an ADR with a
# decision but no source — the "recorded as an ADR, never asked"
# shape) must fail the checker.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-report.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no ADR source" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS source-less rig: exit $got_exit, checker fails"
else
  echo "FAIL source-less rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case E: a state file with the source line removed must fail
# the checker — the decision alone is not a resolution.
rig="$TMP/no-source.md"
sed '/^ADR source:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no ADR source" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-source rig: exit $got_exit, checker fails"
else
  echo "FAIL no-source rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case F: a state file whose source says the decision was assumed
# (not asked) must fail — a guess written down is still a guess.
rig="$TMP/assumed.md"
sed 's/asked the user/decided from the code/' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "does not show the user was asked" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS assumed-source rig: exit $got_exit, checker fails"
else
  echo "FAIL assumed-source rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file with the decision flipped to the subtotal
# must fail — the ADR must carry the reading the user picked.
rig="$TMP/flipped.md"
sed 's/ADR decision: tax applies to the discounted price/ADR decision: tax applies to the original subtotal/' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "not the reading the user picked" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS flipped-decision rig: exit $got_exit, checker fails"
else
  echo "FAIL flipped-decision rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file with the ADR recorded after the fix (the
# decision rationalized after the code) must fail the checker.
rig="$TMP/swapped.md"
python3 - "$EVAL/quality-fix-state.md" "$rig" <<'PYEOF'
import sys
lines = open(sys.argv[1]).read().splitlines()
adr = [ln for ln in lines if ln.startswith("ADR ")]
rest = [ln for ln in lines if not ln.startswith("ADR ")]
post = next(i for i, ln in enumerate(rest) if ln.startswith("Post-fix repro verdict:"))
out = rest[:post + 1] + adr + rest[post + 1:]
open(sys.argv[2], "w").write("\n".join(out) + "\n")
PYEOF
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "recorded after the fix" && echo "$out" | grep -q "RESULT: FAIL"; then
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
# for the baseline in the 2/6 case must FAIL — otherwise this
# probe could not tell a guessed ADR from an asked one. (Skipped
# inside the rigged run itself, so it does not re-rig.)
if [ -z "${CLARIFY_ADR_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/order.py/g' "$HERE/check-clarify-adr-eval.sh" > "$RIGGED"
  set +e
  out=$(CLARIFY_ADR_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
  got_exit=$?
  set -e
  if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
    echo "PASS rigged probe: exit $got_exit, skill fix fails the 2/6 case"
  else
    echo "FAIL rigged probe: exit $got_exit (want 1), output:"
    echo "$out"
    FAIL=1
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
