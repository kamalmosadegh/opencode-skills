#!/bin/sh
# False-green probe for scripts/verify.sh.
#
# mattpocock #1472: diagnosing-bugs probes that hide a command's
# failure report a false green. Our verification gate must never
# do that: when the suite fails, or the test command itself
# crashes, verify.sh must print RESULT: FAIL and exit non-zero.
#
# Builds three throwaway projects in a temp dir (a passing suite,
# a failing suite, a suite whose test file crashes on import) and
# asserts verify.sh's verdict and exit code for each.
# Usage: sh scripts/check-verify-fails.sh
# Exit 0 when all three verdicts are correct, else 1.
set -eu
HERE=$(dirname "$0")
VERIFY="$HERE/verify.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM
FAIL=0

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

mkdir -p "$TMP/pass" "$TMP/fail" "$TMP/crash"
cat > "$TMP/pass/test_ok.py" <<'EOF'
def test_ok():
    assert 1 + 1 == 2
if __name__ == "__main__":
    test_ok()
    print("pass")
EOF
cat > "$TMP/fail/test_bad.py" <<'EOF'
def test_bad():
    assert 1 + 1 == 3
if __name__ == "__main__":
    test_bad()
EOF
cat > "$TMP/crash/test_crash.py" <<'EOF'
raise RuntimeError("boom on import")
EOF

check "passing suite" 0 "PASS" "$TMP/pass"
check "failing suite" 1 "FAIL" "$TMP/fail"
check "crashing test file" 1 "FAIL" "$TMP/crash"

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
