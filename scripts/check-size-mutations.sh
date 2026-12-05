#!/bin/sh
# Mutation check for the skill-size gate (eval 010 companion).
#
# Proves scripts/check-size.sh is sensitive to the limit it
# enforces — that the gate would catch a SKILL.md over 20,000
# bytes, and that it fails loudly instead of green:
# - Baseline: a 20,001-byte SKILL.md must FAIL (exit 1), a
#   20,000-byte one must PASS (the limit is strictly greater-than),
#   a 19,999-byte one must PASS.
# - Mutation A: raise LIMIT to 999999 -> the 20,001-byte fixture
#   must now PASS (the gate is blind to the limit).
# - Mutation B: neutralize the FAIL=1 assignment -> the script
#   still prints the "FAIL ..." line but exits 0 with
#   RESULT: PASS (the gate is blind to its own failure signal).
# - Restore: the file must be byte-identical afterwards and the
#   baseline fixtures must FAIL/PASS as before, while the real
#   files PASS.
#
# check-size.sh reads relative paths, so each check runs from a
# throwaway directory holding the fixture SKILL.md and a
# references/ dir. The baseline display grep is hardened
# (|| FAILURES=1), so a gate that fails without printing a ^FAIL
# line fails this script instead of passing silently.
# Usage: sh scripts/check-size-mutations.sh
# (run from the skill root). Exit 0 when all expectations hold.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TMP="$(mktemp -d)"
trap 'cp "$TMP_ORIG" scripts/check-size.sh 2>/dev/null || true; rm -rf "$TMP"' EXIT INT TERM
TMP_ORIG="$TMP/check-size.sh.orig"
cp scripts/check-size.sh "$TMP_ORIG"
FAILURES=0

mkdir -p "$TMP/over/references" "$TMP/at/references" "$TMP/under/references"
python3 -c "
for d, n in [('over', 20001), ('at', 20000), ('under', 19999)]:
    open('$TMP/' + d + '/SKILL.md', 'w').write('x' * n)
    open('$TMP/' + d + '/references/placeholder.md', 'w').write('small\n')
print('fixtures: over=20001, at=20000, under=19999 bytes')
"

run_gate() {
  dir="$1"
  (cd "$dir" && sh "$ROOT/scripts/check-size.sh" > "$TMP/out.txt" 2>&1; echo $?)
}

echo "=== baseline: over must FAIL, at/under must PASS ==="
if [ "$(run_gate "$TMP/over")" -eq 1 ] && grep -q "RESULT: FAIL" "$TMP/out.txt"; then
  echo "baseline over (20001 bytes): FAIL as expected"
  grep "^FAIL" "$TMP/out.txt" || FAILURES=1
else
  echo "baseline over (20001 bytes): UNEXPECTED PASS"
  cat "$TMP/out.txt"
  FAILURES=1
fi
if [ "$(run_gate "$TMP/at")" -eq 0 ] && grep -q "RESULT: PASS" "$TMP/out.txt"; then
  echo "baseline at (20000 bytes): PASS as expected (limit is strictly greater-than)"
else
  echo "baseline at (20000 bytes): UNEXPECTED FAIL"
  cat "$TMP/out.txt"
  FAILURES=1
fi
if [ "$(run_gate "$TMP/under")" -eq 0 ] && grep -q "RESULT: PASS" "$TMP/out.txt"; then
  echo "baseline under (19999 bytes): PASS as expected"
else
  echo "baseline under (19999 bytes): UNEXPECTED FAIL"
  cat "$TMP/out.txt"
  FAILURES=1
fi

echo "=== mutation A: LIMIT raised to 999999 ==="
sed 's/^LIMIT=20000/LIMIT=999999/' scripts/check-size.sh > "$TMP/check-a.sh"
cp "$TMP/check-a.sh" scripts/check-size.sh
if [ "$(run_gate "$TMP/over")" -eq 0 ] && grep -q "RESULT: PASS" "$TMP/out.txt"; then
  echo "mutation A: PASS as expected (gate blind to the limit)"
else
  echo "mutation A: UNEXPECTED FAIL (the limit still fired)"
  cat "$TMP/out.txt"
  FAILURES=1
fi
cp "$TMP_ORIG" scripts/check-size.sh

echo "=== mutation B: FAIL=1 assignment neutralized ==="
sed 's/^    FAIL=1$/    FAIL=0/' scripts/check-size.sh > "$TMP/check-b.sh"
cp "$TMP/check-b.sh" scripts/check-size.sh
out=$(cd "$TMP/over" && sh "$ROOT/scripts/check-size.sh" 2>&1; echo "exit=$?")
if echo "$out" | grep -q "^FAIL SKILL.md: 20001 bytes" && echo "$out" | grep -q "RESULT: PASS" && echo "$out" | grep -q "exit=0"; then
  echo "mutation B: prints FAIL but exits 0 with RESULT: PASS, as expected (gate blind to its own failure)"
else
  echo "mutation B: did not produce the false-green shape"
  echo "$out"
  FAILURES=1
fi
cp "$TMP_ORIG" scripts/check-size.sh

echo "=== restored ==="
if cmp -s "$TMP_ORIG" scripts/check-size.sh; then
  echo "restored file is byte-identical"
else
  echo "restored file DIFFERS from the original"
  FAILURES=1
fi
if [ "$(run_gate "$TMP/over")" -eq 1 ] && grep -q "RESULT: FAIL" "$TMP/out.txt"; then
  echo "restored gate on the over fixture: FAIL as expected"
else
  echo "restored gate on the over fixture: UNEXPECTED PASS"
  FAILURES=1
fi
if sh scripts/check-size.sh > "$TMP/out-real.txt" 2>&1; then
  echo "restored gate on the real files: PASS as expected"
else
  echo "restored gate on the real files: UNEXPECTED FAIL"
  cat "$TMP/out-real.txt"
  FAILURES=1
fi

trap - EXIT INT TERM
rm -rf "$TMP"
if [ "$FAILURES" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
