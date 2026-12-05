#!/bin/sh
# Mutation check for the router (eval 008).
#
# Proves scripts/route-test.py is sensitive to its trigger
# vocabulary — that the routing self-test would catch a description
# that lost a trigger, and would catch a trigger that is too broad:
# - Mutation A: remove the "wrong" trigger -> the suite must FAIL,
#   on exactly the prompt that depended on that trigger alone
#   (the #620-shaped cart-code prompt).
# - Mutation B: add "code" as a trigger -> the suite must FAIL, on
#   exactly the false positive (code pasted with only an explanation
#   request must NOT fire).
# - Restore: the file must be byte-identical afterwards and the
#   suite must PASS again.
#
# Usage: sh scripts/check-route-mutations.sh (run from the skill root)
# Exit 0 when all three expectations hold, else 1.
#
# Hardened (round 10, v2.10.0): every grep assertion carries a
# failure recording. Before this, the two display greps
# (`grep "^FAIL" ...`) and the two count greps inside the echo
# lines were bare: with no `set -e`, a grep that found nothing
# exited 1 but recorded nothing, so a suite that failed with no
# FAIL lines — or a missing output file — passed silently. The
# display greps now carry `|| FAILURES=1`; the counts are captured
# once into FAIL_COUNT with `|| true` (grep -c prints 0 and exits
# 1 on no match, so the guard keeps the 0) and the `[ ... ]` test
# still guards the count. Verified by breaking one assertion on
# purpose (see gates/scores-round-10.md).
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TMP="$(mktemp -d)"
trap 'cp "$TMP_ORIG" scripts/route-test.py 2>/dev/null || true; rm -rf "$TMP"' EXIT INT TERM
TMP_ORIG="$TMP/route-test.py.orig"
cp scripts/route-test.py "$TMP_ORIG"
FAILURES=0

echo "=== baseline ==="
if python3 scripts/route-test.py > "$TMP/out-base.txt" 2>&1; then
  echo "baseline: PASS as expected"
  tail -2 "$TMP/out-base.txt"
else
  echo "baseline: UNEXPECTED FAIL"
  cat "$TMP/out-base.txt"
  FAILURES=1
fi

echo "=== mutation A: trigger 'wrong' removed ==="
sed 's/"wrong", //' scripts/route-test.py > "$TMP/route-test-a.py"
cp "$TMP/route-test-a.py" scripts/route-test.py
if python3 scripts/route-test.py > "$TMP/out-a.txt" 2>&1; then
  echo "mutation A: UNEXPECTED PASS (the suite did not catch the lost trigger)"
  FAILURES=1
else
  echo "mutation A: FAIL as expected"
  grep "^FAIL" "$TMP/out-a.txt" || FAILURES=1
  FAIL_COUNT="$(grep -c '^FAIL' "$TMP/out-a.txt" || true)"
  echo "failing prompts: $FAIL_COUNT (want 1)"
  [ "$FAIL_COUNT" -eq 1 ] || FAILURES=1
fi
cp "$TMP_ORIG" scripts/route-test.py

echo "=== mutation B: over-broad trigger 'code' added ==="
sed 's/"fail", /"fail", "code", /' scripts/route-test.py > "$TMP/route-test-b.py"
cp "$TMP/route-test-b.py" scripts/route-test.py
if python3 scripts/route-test.py > "$TMP/out-b.txt" 2>&1; then
  echo "mutation B: UNEXPECTED PASS (the suite did not catch the false positive)"
  FAILURES=1
else
  echo "mutation B: FAIL as expected"
  grep "^FAIL" "$TMP/out-b.txt" || FAILURES=1
  FAIL_COUNT="$(grep -c '^FAIL' "$TMP/out-b.txt" || true)"
  echo "failing prompts: $FAIL_COUNT (want 1)"
  [ "$FAIL_COUNT" -eq 1 ] || FAILURES=1
fi
cp "$TMP_ORIG" scripts/route-test.py

echo "=== restored ==="
if cmp -s "$TMP_ORIG" scripts/route-test.py; then
  echo "restored file is byte-identical"
else
  echo "restored file DIFFERS from the original"
  FAILURES=1
fi
if python3 scripts/route-test.py > "$TMP/out-final.txt" 2>&1; then
  echo "restored suite: PASS as expected"
  tail -2 "$TMP/out-final.txt"
else
  echo "restored suite: UNEXPECTED FAIL"
  FAILURES=1
fi

trap - EXIT INT TERM
rm -rf "$TMP"
if [ "$FAILURES" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
