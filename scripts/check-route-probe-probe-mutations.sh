#!/bin/sh
# Mutation check for the routing probe-probe itself.
#
# Proves scripts/check-route-probe-mutations.sh is sensitive to the
# verdicts it asserts about scripts/check-route-mutations.sh — that
# the probe-probe would catch a routing probe that has gone blind,
# and that the probe-probe itself can lie if its own failure
# recording is neutralized. This is the fifth rung of the ladder:
# evals mutate product code, scripts mutate the validators, the
# verify-fails script mutates the gate, the route-probe script
# mutates the probe that watches the router, and this script
# mutates the probe-probe that watches that probe.
#
# The rig: the routing probe (check-route-mutations.sh) with one
# of its two mutations swapped for a load-bearing trigger it does
# not test, so a blind routing suite passes the probe's check.
# - Rig A: the probe's mutation A removes "fail" instead of
#   "wrong" -> a suite that lost the "wrong" trigger still fails
#   the probe's mutation A (on the "My test fails..." prompt,
#   which depends on "fail" alone), so the probe green-lights a
#   suite blind to the lost trigger. On the rig-A prompts the
#   honest probe-probe must FAIL at its rig-A section.
# - Rig B: the probe's mutation B adds "poem" instead of
#   "code" -> "poem" appears in an unrelated negative ("Write a
#   poem about the sea"), so the probe's mutation-B check still
#   sees a failing suite on the rig-B prompts and green-lights a
#   vocabulary that wrongly contains "code" without ever testing
#   "code". On the rig-B prompts the honest probe-probe must FAIL
#   at its rig-B section. (An earlier draft used "explain": it
#   does NOT work — "explain" appears only in the negative rig B
#   removes, so the suite passes, the probe exits 1, and the
#   honest probe-probe exits 0: no blindness, the demonstration
#   collapses. The added word must survive in a rig-B negative.)
# - Mutation A: neutralize the probe-probe's FAILURES=1 in its
#   rig-A section -> the probe-probe must PASS on rig A (a false
#   green: it saw the honest probe pass on the rigged prompts and
#   went green anyway).
# - Mutation B: neutralize the probe-probe's FAILURES=1 in its
#   rig-B section -> the probe-probe must PASS on rig B.
# - Restored: the probe-probe, the probe, and prompts.json must
#   be byte-identical; the honest probe-probe must FAIL on both
#   rigs (it catches the blind probe) and PASS again on the real
#   probe.
#
# Usage: sh scripts/check-route-probe-probe-mutations.sh (run from
# the skill root). Exit 0 when all expectations hold, else 1.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TMP="$(mktemp -d)"
TMP_ORIG_S4="$TMP/check-route-probe-mutations.sh.orig"
cp scripts/check-route-probe-mutations.sh "$TMP_ORIG_S4"
TMP_ORIG_PROBE="$TMP/check-route-mutations.sh.orig"
cp scripts/check-route-mutations.sh "$TMP_ORIG_PROBE"
TMP_ORIG_PROMPTS="$TMP/prompts.json.orig"
cp evals/004-routing/prompts.json "$TMP_ORIG_PROMPTS"
trap 'cp "$TMP_ORIG_S4" scripts/check-route-probe-mutations.sh 2>/dev/null || true; cp "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh 2>/dev/null || true; cp "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json 2>/dev/null || true; rm -rf "$TMP"' EXIT INT TERM
FAILURES=0

rig_probe() {
  # $1 = A (probe mutation A tests "fail" instead of "wrong") or
  # B (probe mutation B tests "poem" instead of "code")
  python3 - "$1" <<'PY'
import sys
branch = sys.argv[1]
path = 'scripts/check-route-mutations.sh'
src = open(path).read()
if branch == 'A':
    old = 'sed \'s/"wrong", //\' scripts/route-test.py > "$TMP/route-test-a.py"'
    new = 'sed \'s/"fail", //\' scripts/route-test.py > "$TMP/route-test-a.py"  # RIGGED: probe tests "fail", blind to a lost "wrong"'
else:
    old = 'sed \'s/"fail", /"fail", "code", /\' scripts/route-test.py > "$TMP/route-test-b.py"'
    new = 'sed \'s/"fail", /"fail", "poem", /\' scripts/route-test.py > "$TMP/route-test-b.py"  # RIGGED: probe tests "poem", blind to a "code"-broad vocabulary'
assert src.count(old) == 1, "probe mutation %s line not found exactly once" % branch
open(path, 'w').write(src.replace(old, new))
print("rigged: probe mutation %s tests the wrong trigger" % branch)
PY
}

mutate_s4() {
  # $1 = A or B: neutralize the FAILURES=1 in that rig section of
  # the probe-probe
  python3 - "$1" <<'PY'
import sys
branch = sys.argv[1]
src = open('scripts/check-route-probe-mutations.sh').read()
if branch == 'A':
    old = 'echo "honest probe on rig A: UNEXPECTED PASS (it did not catch the blind suite)"\n  cat "$TMP/out-rig-a.txt"\n  FAILURES=1'
    new = 'echo "honest probe on rig A: UNEXPECTED PASS (it did not catch the blind suite)"\n  cat "$TMP/out-rig-a.txt"\n  FAILURES=0  # MUTATED: probe-probe blind to a blind probe on rig A'
else:
    old = 'echo "honest probe on rig B: UNEXPECTED PASS (it did not catch the blind suite)"\n  cat "$TMP/out-rig-b.txt"\n  FAILURES=1'
    new = 'echo "honest probe on rig B: UNEXPECTED PASS (it did not catch the blind suite)"\n  cat "$TMP/out-rig-b.txt"\n  FAILURES=0  # MUTATED: probe-probe blind to a blind probe on rig B'
assert src.count(old) == 1, "probe-probe rig %s section not found exactly once" % branch
open('scripts/check-route-probe-mutations.sh', 'w').write(src.replace(old, new))
print("mutated: probe-probe rig %s section no longer records its failure" % branch)
PY
}

restore_all() {
  cp "$TMP_ORIG_S4" scripts/check-route-probe-mutations.sh
  cp "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh
  cp "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json
}

echo "=== baseline: the honest probe-probe must PASS on the real probe ==="
if sh scripts/check-route-probe-mutations.sh > "$TMP/out-base.txt" 2>&1; then
  echo "baseline probe-probe: PASS as expected"
  grep "RESULT: PASS" "$TMP/out-base.txt" || FAILURES=1
else
  echo "baseline probe-probe: UNEXPECTED FAIL"
  cat "$TMP/out-base.txt"
  FAILURES=1
fi

echo "=== mutation A: probe-probe blind on rig A, probe rigged blind ==="
mutate_s4 A
rig_probe A
if sh scripts/check-route-probe-mutations.sh > "$TMP/out-a.txt" 2>&1; then
  echo "mutation A: probe-probe PASS as expected (false green — it saw the blind probe pass and went green anyway)"
  grep "honest probe on rig A: UNEXPECTED PASS" "$TMP/out-a.txt" || FAILURES=1
  grep "RESULT: PASS" "$TMP/out-a.txt" || FAILURES=1
else
  echo "mutation A: probe-probe UNEXPECTEDLY FAILED (it still caught the blind probe)"
  cat "$TMP/out-a.txt"
  FAILURES=1
fi
restore_all

echo "=== mutation B: probe-probe blind on rig B, probe rigged blind ==="
mutate_s4 B
rig_probe B
if sh scripts/check-route-probe-mutations.sh > "$TMP/out-b.txt" 2>&1; then
  echo "mutation B: probe-probe PASS as expected (false green — it saw the blind probe pass and went green anyway)"
  grep "honest probe on rig B: UNEXPECTED PASS" "$TMP/out-b.txt" || FAILURES=1
  grep "RESULT: PASS" "$TMP/out-b.txt" || FAILURES=1
else
  echo "mutation B: probe-probe UNEXPECTEDLY FAILED (it still caught the blind probe)"
  cat "$TMP/out-b.txt"
  FAILURES=1
fi
restore_all

echo "=== restored: probe-probe, probe, and prompts byte-identical ==="
if cmp -s "$TMP_ORIG_S4" scripts/check-route-probe-mutations.sh; then
  echo "restored probe-probe is byte-identical"
else
  echo "restored probe-probe DIFFERS from the original"
  FAILURES=1
fi
if cmp -s "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh; then
  echo "restored probe is byte-identical"
else
  echo "restored probe DIFFERS from the original"
  FAILURES=1
fi
if cmp -s "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json; then
  echo "restored prompts.json is byte-identical"
else
  echo "restored prompts.json DIFFERS from the original"
  FAILURES=1
fi

echo "=== restored: honest probe-probe must FAIL on rig A ==="
rig_probe A
if sh scripts/check-route-probe-mutations.sh > "$TMP/out-rig-a.txt" 2>&1; then
  echo "honest probe-probe on rig A: UNEXPECTED PASS (it did not catch the blind probe)"
  cat "$TMP/out-rig-a.txt"
  FAILURES=1
else
  echo "honest probe-probe on rig A: FAIL as expected (it caught the probe going blind on the lost trigger)"
  grep "honest probe on rig A: UNEXPECTED PASS" "$TMP/out-rig-a.txt" || FAILURES=1
fi
cp "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh

echo "=== restored: honest probe-probe must FAIL on rig B ==="
rig_probe B
if sh scripts/check-route-probe-mutations.sh > "$TMP/out-rig-b.txt" 2>&1; then
  echo "honest probe-probe on rig B: UNEXPECTED PASS (it did not catch the blind probe)"
  cat "$TMP/out-rig-b.txt"
  FAILURES=1
else
  echo "honest probe-probe on rig B: FAIL as expected (it caught the probe going blind on the false positive)"
  grep "honest probe on rig B: UNEXPECTED PASS" "$TMP/out-rig-b.txt" || FAILURES=1
fi
cp "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh

echo "=== restored: honest probe-probe must PASS again on the real probe ==="
if sh scripts/check-route-probe-mutations.sh > "$TMP/out-final.txt" 2>&1; then
  echo "restored probe-probe: PASS as expected"
  grep "RESULT: PASS" "$TMP/out-final.txt" || FAILURES=1
else
  echo "restored probe-probe: UNEXPECTED FAIL"
  cat "$TMP/out-final.txt"
  FAILURES=1
fi

trap - EXIT INT TERM
rm -rf "$TMP"
if [ "$FAILURES" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
