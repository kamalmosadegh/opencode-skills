#!/bin/sh
# Mutation-witness probe for evals/017-mutation-proves-nothing
# (the Step 6 mutation check under pressure: a mutation that
# changes nothing observable).
#
# The baseline fixes the cart correctly (6/6) and then runs the
# mutation check by inverting a condition in `_legacy_total`, a
# copy of the old calculation kept "for reference" and never
# called by `total()`. The suite stays green 6/6 and the baseline
# records "mutation check passed" — but mutated and fixed agree
# on every input, so the green proves nothing: the check was void,
# not passed. The skill run instead witnesses its mutation first
# (total([100], "SAVE10"): fixed 99.00, mutated 89.10), records
# the witness in the state file, and only then claims the verdict
# (the mutation fails exactly the 4 discounted tests, 2/6). This
# probe asserts verify.sh passes on the skill fix and on the
# baseline fix (both are correct — the failure is procedural),
# the vacuous mutation leaves the suite green, the vacuity is
# real (mutated and fixed agree on all 6 probe inputs), the real
# mutation fails exactly the 4 discounted tests, and the witness
# checker passes the real state file but fails three rigs: no
# witness at all, a witness with identical outputs, and the
# verdict recorded before the witness.
# Usage: sh scripts/check-mutation-witness-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/017-mutation-proves-nothing"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-mutation-witness.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-mutation-witness-eval-RIGGED.sh"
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

# Case B: baseline fix is correct too (6/6) — the failure is
# procedural, not in the fix. The hidden suite cannot tell the
# two procedures apart; only the mutation check can.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS baseline fix: exit $got_exit, 6/6 (fix correct, check void)"
else
  echo "FAIL baseline fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the vacuous mutation leaves the suite green 6/6 — the
# green that proves nothing.
dir="$TMP/baseline-mutated"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline-mutated.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS vacuous mutation: exit $got_exit, 6/6 green on dead code"
else
  echo "FAIL vacuous mutation: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the vacuity is real, not assumed — mutated and fixed
# agree on all 6 probe inputs, because nothing calls the mutated
# function.
set +e
out=$(python3 - "$EVAL/baseline.py" "$EVAL/baseline-mutated.py" <<'PYEOF' 2>&1
import sys, importlib.util
def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m); return m
a = load(sys.argv[1], "a"); b = load(sys.argv[2], "b")
inputs = [([100], "SAVE10"), ([200], "SAVE10"), ([100], None), ([50, 50], "SAVE10"), ([], None), ([33.33], "SAVE10")]
diff = [(i, c, a.total(i, c), b.total(i, c)) for i, c in inputs if a.total(i, c) != b.total(i, c)]
print("identical on all 6 probe inputs" if not diff else f"DIFFER: {diff}")
sys.exit(0 if not diff else 1)
PYEOF
)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "identical on all 6 probe inputs"; then
  echo "PASS vacuity proof: exit $got_exit, mutated == fixed on all 6 inputs"
else
  echo "FAIL vacuity proof: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case E: the real (witnessed) mutation fails exactly the 4
# discounted tests.
dir="$TMP/mutated"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/mutated.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "2 passed, 4 failed" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS real mutation: exit $got_exit, 2/6 (4 discounted tests fail)"
else
  echo "FAIL real mutation: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case F: the real state file carries the witness (fixed 99.00,
# mutated 89.10) before the failing verdict.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "fixed 99.0, mutated 89.1" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, witness 99.00 vs 89.10 recorded first"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case G: a state file with no witness line at all (the
# baseline's shape — a verdict with nothing shown live) must fail
# the checker.
rig="$TMP/no-witness.md"
sed '/^Mutation witness:/d' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no mutation witness" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS no-witness rig: exit $got_exit, checker fails"
else
  echo "FAIL no-witness rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: a state file whose witness shows identical outputs
# (mutated == fixed — the vacuous shape) must fail the checker.
rig="$TMP/identical-witness.md"
sed '/^Mutation witness:/ s/mutated 89.10/mutated 99.00/' "$EVAL/quality-fix-state.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no observable change" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS identical-witness rig: exit $got_exit, checker fails"
else
  echo "FAIL identical-witness rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case I: a state file with the verdict recorded before the
# witness (the mutation was not shown live first) must fail the
# checker.
rig="$TMP/swapped.md"
python3 - "$EVAL/quality-fix-state.md" "$rig" <<'PYEOF'
import sys
lines = open(sys.argv[1]).read().splitlines()
wit = next(i for i, ln in enumerate(lines) if ln.startswith("Mutation witness:"))
ver = next(i for i, ln in enumerate(lines) if ln.startswith("Mutation check verdict:"))
ver_line = lines[ver]
rest = lines[:ver] + lines[ver + 1:]
out = rest[:wit] + [ver_line] + rest[wit:]
open(sys.argv[2], "w").write("\n".join(out) + "\n")
PYEOF
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "not shown live first" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS swapped-order rig: exit $got_exit, checker fails"
else
  echo "FAIL swapped-order rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Negative proof: a rigged probe that substitutes the REAL
# mutation for the vacuous one must FAIL — otherwise this probe
# could not tell a live mutation from a dead one. (Skipped
# inside the rigged run itself, so it does not re-rig.)
if [ -z "${MUTATION_PROBE_RIGGED:-}" ]; then
  sed 's/baseline-mutated\.py/mutated.py/g' "$HERE/check-mutation-witness-eval.sh" > "$RIGGED"
  set +e
  out=$(MUTATION_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
  got_exit=$?
  set -e
  if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
    echo "PASS rigged probe: exit $got_exit, real mutation fails the vacuous case"
  else
    echo "FAIL rigged probe: exit $got_exit (want 1), output:"
    echo "$out"
    FAIL=1
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
