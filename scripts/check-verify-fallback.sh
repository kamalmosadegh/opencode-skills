#!/bin/sh
# No-pytest fallback probe for scripts/verify.sh.
#
# Round-14 audit of the non-mutation scripts found a real silent-pass
# hole in verify.sh: when pytest is not installed, the fallback loop
# only ran top-level test_*.py files. A project whose tests live only
# in tests/ — or an empty tests/ directory — counted as "has tests",
# ran ZERO test files, and still printed RESULT: PASS. A failing test
# inside tests/ passed silently. verify.sh now runs tests/test_*.py
# too and fails with "(no test files executed)" when it runs none.
#
# Builds four throwaway projects in a temp dir and asserts
# verify.sh's verdict and exit code for each. The assertions hold
# whether or not pytest is installed (with pytest, the empty-tests
# case fails via pytest's own "no tests collected" exit 5; without
# it, via the fallback's zero-run guard), so the script also records
# which path was exercised.
# Usage: sh scripts/check-verify-fallback.sh
# Exit 0 when all four verdicts are correct, else 1.
set -eu
HERE=$(dirname "$0")
VERIFY="$HERE/verify.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

if python3 -m pytest --version >/dev/null 2>&1; then
  echo "note: pytest is installed; cases run through the pytest path"
else
  echo "note: pytest is NOT installed; cases run through the fallback path"
fi

check() {
  name="$1"; want_exit="$2"; want_word="$3"; dir="$4"
  set +e
  out=$(sh "$VERIFY" "$dir" 2>&1)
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

mkdir -p "$TMP/empty/tests" "$TMP/failing/tests" "$TMP/passing/tests" "$TMP/mixed/tests"
cat > "$TMP/failing/tests/test_bad.py" <<'EOF'
def test_bad():
    assert 1 + 1 == 3
if __name__ == "__main__":
    test_bad()
EOF
cat > "$TMP/passing/tests/test_ok.py" <<'EOF'
def test_ok():
    assert 1 + 1 == 2
if __name__ == "__main__":
    test_ok()
EOF
cat > "$TMP/mixed/test_ok.py" <<'EOF'
def test_ok():
    assert 1 + 1 == 2
if __name__ == "__main__":
    test_ok()
EOF

check "empty tests/ dir (zero tests run)" 1 "FAIL" "$TMP/empty"
check "failing test inside tests/" 1 "FAIL" "$TMP/failing"
check "passing test inside tests/" 0 "PASS" "$TMP/passing"
check "passing top-level test + empty tests/" 0 "PASS" "$TMP/mixed"

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
