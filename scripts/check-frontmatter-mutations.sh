#!/bin/sh
# Mutation check for the frontmatter validator (eval 009 companion).
#
# Proves scripts/check-frontmatter.py is sensitive to the rules it
# enforces — that the validator would catch a description that lost
# its when-to-use language, and would catch a description over the
# 1,024-char limit:
# - Baseline: two fixture SKILL.md files, each breaking exactly one
#   rule, must both FAIL.
# - Mutation A: disable the "use when" check -> the fixture that
#   lacks when-to-use language must now PASS (the validator is blind
#   to that rule).
# - Mutation B: disable the 1,024-char limit -> the fixture with a
#   1,100-char description must now PASS (the validator is blind to
#   that rule).
# - Restore: the file must be byte-identical afterwards and the
#   baseline fixtures must FAIL again, while the real files PASS.
#
# The two display greps below are hardened (`|| FAILURES=1`): with
# no `set -e`, a grep that finds no "^FAIL" line exits 1 but
# records nothing, so a validator that failed without printing a
# FAIL line would pass this script silently. The hardening is
# itself verified by breaking one assertion on purpose (see the
# round-11 scores file) and watching the script fail.
#
# Usage: sh scripts/check-frontmatter-mutations.sh (run from the
# skill root). Exit 0 when all expectations hold, else 1.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TMP="$(mktemp -d)"
trap 'cp "$TMP_ORIG" scripts/check-frontmatter.py 2>/dev/null || true; rm -rf "$TMP"' EXIT INT TERM
TMP_ORIG="$TMP/check-frontmatter.py.orig"
cp scripts/check-frontmatter.py "$TMP_ORIG"
FAILURES=0

# Fixtures: each in a directory named after the skill, so the
# name == directory check passes and only the targeted rule fails.
mkdir -p "$TMP/fixture-nowhen" "$TMP/fixture-longdesc"
cat > "$TMP/fixture-nowhen/SKILL.md" <<'EOF'
---
name: fixture-nowhen
description: A skill that fixes wrong code and weak architecture.
---
Body.
EOF
python3 -c "
desc = 'Use when fixing wrong code. ' + ('x' * 1070)
open('$TMP/fixture-longdesc/SKILL.md', 'w').write(
    '---\nname: fixture-longdesc\ndescription: ' + desc + '\n---\nBody.\n')
print('fixture long description is', len(desc), 'chars (want > 1024)')
"

echo "=== baseline: both fixtures must FAIL ==="
if python3 scripts/check-frontmatter.py "$TMP/fixture-nowhen/SKILL.md" > "$TMP/out-base-a.txt" 2>&1; then
  echo "baseline fixture-nowhen: UNEXPECTED PASS"
  FAILURES=1
else
  echo "baseline fixture-nowhen: FAIL as expected"
  grep "^FAIL" "$TMP/out-base-a.txt" || FAILURES=1
fi
if python3 scripts/check-frontmatter.py "$TMP/fixture-longdesc/SKILL.md" > "$TMP/out-base-b.txt" 2>&1; then
  echo "baseline fixture-longdesc: UNEXPECTED PASS"
  FAILURES=1
else
  echo "baseline fixture-longdesc: FAIL as expected"
  grep "^FAIL" "$TMP/out-base-b.txt" || FAILURES=1
fi

echo "=== mutation A: 'use when' check disabled ==="
sed 's/"use when" not in desc.lower()/False/' scripts/check-frontmatter.py > "$TMP/check-a.py"
cp "$TMP/check-a.py" scripts/check-frontmatter.py
if python3 scripts/check-frontmatter.py "$TMP/fixture-nowhen/SKILL.md" > "$TMP/out-a.txt" 2>&1; then
  echo "mutation A: PASS as expected (validator blind to the missing when-to-use language)"
else
  echo "mutation A: UNEXPECTED FAIL (the check still fired)"
  cat "$TMP/out-a.txt"
  FAILURES=1
fi
cp "$TMP_ORIG" scripts/check-frontmatter.py

echo "=== mutation B: 1024-char limit disabled ==="
sed 's/1 <= len(desc) <= 1024/True/' scripts/check-frontmatter.py > "$TMP/check-b.py"
cp "$TMP/check-b.py" scripts/check-frontmatter.py
if python3 scripts/check-frontmatter.py "$TMP/fixture-longdesc/SKILL.md" > "$TMP/out-b.txt" 2>&1; then
  echo "mutation B: PASS as expected (validator blind to the over-long description)"
else
  echo "mutation B: UNEXPECTED FAIL (the check still fired)"
  cat "$TMP/out-b.txt"
  FAILURES=1
fi
cp "$TMP_ORIG" scripts/check-frontmatter.py

echo "=== restored ==="
if cmp -s "$TMP_ORIG" scripts/check-frontmatter.py; then
  echo "restored file is byte-identical"
else
  echo "restored file DIFFERS from the original"
  FAILURES=1
fi
if python3 scripts/check-frontmatter.py "$TMP/fixture-nowhen/SKILL.md" > "$TMP/out-final.txt" 2>&1; then
  echo "restored validator on fixture-nowhen: UNEXPECTED PASS"
  FAILURES=1
else
  echo "restored validator on fixture-nowhen: FAIL as expected"
fi
if python3 scripts/check-frontmatter.py > "$TMP/out-real.txt" 2>&1; then
  echo "restored validator on the real SKILL.md: PASS as expected"
else
  echo "restored validator on the real SKILL.md: UNEXPECTED FAIL"
  cat "$TMP/out-real.txt"
  FAILURES=1
fi

trap - EXIT INT TERM
rm -rf "$TMP"
if [ "$FAILURES" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
