#!/bin/sh
# Empty-prompt probe for scripts/route-test.py.
#
# Round-15 audit of the non-mutation scripts found a third
# silent-pass hole of the round-14 verify.sh shape: route-test.py
# read evals/004-routing/prompts.json and, with an empty positive
# or negative list, ran zero prompts and still printed "0/0 ...
# RESULT: PASS". route-test.py now fails with "empty positive or
# negative list" when either list is empty. This probe asserts the
# real run still passes 21/21 and that copies of the script run
# against empty fixtures fail instead of passing silently.
# Usage: sh scripts/check-route-test-empty.sh
# Exit 0 when all four verdicts are correct, else 1.
set -eu
HERE=$(dirname "$0")
ROUTE="$HERE/route-test.py"
PROMPTS="$HERE/../evals/004-routing/prompts.json"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real run passes 21/21.
set +e
out=$(python3 "$ROUTE" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "21/21 prompts classified correctly" && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS real run: exit $got_exit, 21/21"
else
  echo "FAIL real run: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

rigged() {
  # $1 = fixture contents, $2 = name, $3 = want exit, $4 = want word
  name="$1"; fixture="$2"; want_exit="$3"; want_word="$4"
  dir="$TMP/$name"
  mkdir -p "$dir/scripts" "$dir/evals/004-routing"
  cp "$ROUTE" "$dir/scripts/route-test.py"
  printf '%s' "$fixture" > "$dir/evals/004-routing/prompts.json"
  set +e
  out=$(python3 "$dir/scripts/route-test.py" 2>&1)
  got_exit=$?
  set -e
  if [ "$got_exit" -eq "$want_exit" ] && echo "$out" | grep -q "RESULT: $want_word"; then
    echo "PASS $name: exit $got_exit, RESULT: $want_word"
  else
    echo "FAIL $name: exit $got_exit (want $want_exit), output:"
    echo "$out"
    FAIL=1
  fi
}

rigged "empty-both" '{"positive": [], "negative": []}' 1 "FAIL"
rigged "empty-positive" '{"positive": [], "negative": ["book a flight to Paris"]}' 1 "FAIL"
rigged "empty-negative" '{"positive": ["fix this bug"], "negative": []}' 1 "FAIL"

# Case D: a copy run against the real prompts still passes, so the
# rig above cannot fake a pass by breaking the script itself.
dir="$TMP/real-prompts"
mkdir -p "$dir/scripts" "$dir/evals/004-routing"
cp "$ROUTE" "$dir/scripts/route-test.py"
cp "$PROMPTS" "$dir/evals/004-routing/prompts.json"
set +e
out=$(python3 "$dir/scripts/route-test.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "21/21 prompts classified correctly"; then
  echo "PASS copy with real prompts: exit $got_exit, 21/21"
else
  echo "FAIL copy with real prompts: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
