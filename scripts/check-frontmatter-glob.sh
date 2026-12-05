#!/bin/sh
# Frontmatter glob probe for scripts/check-frontmatter.py.
#
# Round-15 audit of the non-mutation scripts found a second
# silent-pass hole of the round-14 verify.sh shape: the --command
# default is a glob over the router's command files, and a glob
# that matched nothing left the file list empty — the loop ran zero
# times and still printed RESULT: PASS. check-frontmatter.py now
# fails with "no files to check (empty file list)" when the list
# is empty. This probe asserts the real runs pass (and actually
# check files) and that a copy of the script in an empty tree
# fails instead of passing silently.
# Usage: sh scripts/check-frontmatter-glob.sh
# Exit 0 when all three verdicts are correct, else 1.
set -eu
HERE=$(dirname "$0")
CHECK="$HERE/check-frontmatter.py"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Case A: real --command run passes and checks at least one file.
set +e
out=$(python3 "$CHECK" --command 2>&1)
got_exit=$?
set -e
count=$(printf '%s\n' "$out" | grep -c '^PASS ' || true)
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS" && [ "$count" -ge 1 ]; then
  echo "PASS real --command run: exit $got_exit, $count file(s) checked"
else
  echo "FAIL real --command run: exit $got_exit, $count PASS line(s), output:"
  echo "$out"
  FAIL=1
fi

# Case B: a copy of the script in a tree with no command files
# must FAIL, not print RESULT: PASS having checked nothing.
mkdir -p "$TMP/empty/scripts"
cp "$CHECK" "$TMP/empty/scripts/check-frontmatter.py"
set +e
out=$(python3 "$TMP/empty/scripts/check-frontmatter.py" --command 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS empty-tree copy: exit $got_exit, RESULT: FAIL"
else
  echo "FAIL empty-tree copy: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case C: real default run (this skill's own SKILL.md) still passes.
set +e
out=$(python3 "$CHECK" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS real default run: exit $got_exit, RESULT: PASS"
else
  echo "FAIL real default run: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
