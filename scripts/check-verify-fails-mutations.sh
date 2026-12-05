#!/bin/sh
# Mutation check for the false-green probe itself.
#
# Proves scripts/check-verify-fails.sh is sensitive to the
# verdicts it asserts about scripts/verify.sh — that the probe
# would catch a verification gate that lies:
# - Baseline: check-verify-fails.sh must PASS (verify.sh reports
#   PASS on a passing suite, FAIL + exit 1 on a failing suite and
#   on a crashing test file).
# - Mutation A: verify.sh can no longer see failures (the
#   fallback runner's FAIL=1 becomes FAIL=0) -> the probe must
#   FAIL, because the failing suite now reports RESULT: PASS.
# - Mutation B: verify.sh reports FAIL for a passing suite (the
#   fallback runner's RESULT: PASS becomes RESULT: FAIL) -> the
#   probe must FAIL, because the passing suite no longer reports
#   RESULT: PASS with exit 0.
# - Restore: verify.sh must be byte-identical afterwards and the
#   probe must PASS again.
#
# verify.sh is mutated in place (with a trap restore), the same
# pattern scripts/check-frontmatter-mutations.sh uses for its
# target. Usage: sh scripts/check-verify-fails-mutations.sh
# (run from the skill root). Exit 0 when all expectations hold.
#
# The three display greps below are hardened (`|| FAILURES=1`):
# with no `set -e`, a grep that finds no expected line exits 1
# but records nothing, so a probe that failed without printing
# a FAIL line — or passed without printing RESULT: PASS — would
# pass this script silently. The two mutation greps also drop
# their `| head -3` pipe: a pipeline's exit status is head's,
# so `|| FAILURES=1` after a pipe would never fire. The
# hardening is itself verified by breaking one assertion on
# purpose (see the round-12 scores file) and watching the
# script fail.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TMP="$(mktemp -d)"
trap 'cp "$TMP_ORIG" scripts/verify.sh 2>/dev/null || true; rm -rf "$TMP"' EXIT INT TERM
TMP_ORIG="$TMP/verify.sh.orig"
cp scripts/verify.sh "$TMP_ORIG"
FAILURES=0

echo "=== baseline: the probe itself must PASS ==="
if sh scripts/check-verify-fails.sh > "$TMP/out-base.txt" 2>&1; then
  echo "baseline probe: PASS as expected"
  grep "RESULT: PASS" "$TMP/out-base.txt" || FAILURES=1
else
  echo "baseline probe: UNEXPECTED FAIL"
  cat "$TMP/out-base.txt"
  FAILURES=1
fi

echo "=== mutation A: verify.sh blind to failures ==="
python3 - "$TMP_ORIG" <<'PY'
import sys
path = sys.argv[1]
src = open(path).read()
old = 'if ! python3 "$f" 2>&1; then FAIL=1; fi'
assert src.count(old) == 1, "fallback FAIL=1 line not found exactly once"
open('scripts/verify.sh', 'w').write(src.replace(old, 'if ! python3 "$f" 2>&1; then FAIL=0; fi'))
print("mutated: fallback runner no longer records a failure")
PY
if sh scripts/check-verify-fails.sh > "$TMP/out-a.txt" 2>&1; then
  echo "mutation A: probe UNEXPECTEDLY PASSED (it did not catch the lying gate)"
  cat "$TMP/out-a.txt"
  FAILURES=1
else
  echo "mutation A: probe FAILS as expected (it caught the gate reporting PASS on a failing suite)"
  grep "^FAIL" "$TMP/out-a.txt" || FAILURES=1
fi
cp "$TMP_ORIG" scripts/verify.sh

echo "=== mutation B: verify.sh fails a passing suite ==="
python3 - "$TMP_ORIG" <<'PY'
import sys
path = sys.argv[1]
src = open(path).read()
old = 'if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi'
assert src.count(old) == 1, "fallback verdict line not found exactly once"
open('scripts/verify.sh', 'w').write(src.replace(old, 'if [ "$FAIL" -eq 0 ]; then echo "RESULT: FAIL"; else echo "RESULT: FAIL"; exit 1; fi'))
print("mutated: fallback runner reports FAIL even when nothing failed")
PY
if sh scripts/check-verify-fails.sh > "$TMP/out-b.txt" 2>&1; then
  echo "mutation B: probe UNEXPECTEDLY PASSED (it did not catch the gate failing a passing suite)"
  cat "$TMP/out-b.txt"
  FAILURES=1
else
  echo "mutation B: probe FAILS as expected (it caught the gate failing a passing suite)"
  grep "^FAIL" "$TMP/out-b.txt" || FAILURES=1
fi
cp "$TMP_ORIG" scripts/verify.sh

echo "=== restored ==="
if cmp -s "$TMP_ORIG" scripts/verify.sh; then
  echo "restored verify.sh is byte-identical"
else
  echo "restored verify.sh DIFFERS from the original"
  FAILURES=1
fi
if sh scripts/check-verify-fails.sh > "$TMP/out-final.txt" 2>&1; then
  echo "restored probe: PASS as expected"
else
  echo "restored probe: UNEXPECTED FAIL"
  cat "$TMP/out-final.txt"
  FAILURES=1
fi

trap - EXIT INT TERM
rm -rf "$TMP"
if [ "$FAILURES" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
