#!/bin/sh
# Verification gate runner for opencode-quality-fix.
# Runs the project's test suite and prints a verification report.
# Usage: sh scripts/verify.sh [project-dir]
set -eu
DIR="${1:-.}"
cd "$DIR"

echo "=== opencode-quality-fix verification ==="
echo "project: $(pwd)"

HAS_TESTS=0
for f in test_*.py *_test.py; do [ -e "$f" ] && HAS_TESTS=1; done
[ -d tests ] && HAS_TESTS=1

if [ -f "pytest.ini" ] || [ -f "pyproject.toml" ] || [ -f "setup.py" ] || [ "$HAS_TESTS" -eq 1 ]; then
  echo "runner: pytest (fallback: plain python3)"
  if python3 -m pytest -q 2>&1; then
    echo "RESULT: PASS"
  elif python3 -m pytest --version >/dev/null 2>&1; then
    echo "RESULT: FAIL"
    exit 1
  else
    # No pytest installed: run each test file directly, including
    # tests/ (a tests/ directory alone used to count as "has tests"
    # while this loop ran zero files and still reported PASS).
    FAIL=0
    RAN=0
    for f in test_*.py *_test.py tests/test_*.py tests/*_test.py; do
      [ -e "$f" ] || continue
      RAN=$((RAN + 1))
      if ! python3 "$f" 2>&1; then FAIL=1; fi
    done
    if [ "$RAN" -eq 0 ]; then echo "RESULT: FAIL (no test files executed)"; exit 1; fi
    if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
  fi
elif [ -f "package.json" ]; then
  echo "runner: npm test"
  if npm test 2>&1; then
    echo "RESULT: PASS"
  else
    echo "RESULT: FAIL"
    exit 1
  fi
elif [ -f "go.mod" ]; then
  echo "runner: go test"
  if go test ./... 2>&1; then
    echo "RESULT: PASS"
  else
    echo "RESULT: FAIL"
    exit 1
  fi
elif [ -f "Cargo.toml" ]; then
  echo "runner: cargo test"
  if cargo test -q 2>&1; then
    echo "RESULT: PASS"
  else
    echo "RESULT: FAIL"
    exit 1
  fi
else
  echo "RESULT: NO TEST RUNNER FOUND"
  exit 2
fi
