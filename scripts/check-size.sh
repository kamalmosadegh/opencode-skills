#!/bin/sh
# Skill-size gate for opencode-quality-fix.
# Every SKILL.md and reference file must stay under 20,000 bytes, the
# compaction-cut limit superpowers enforces with an automated test.
# A skill that is too long to hold in context does not get used.
# Usage: sh scripts/check-size.sh
# Exit 0 when every file is under the limit, else 1.
set -eu
LIMIT=20000
FAIL=0
for f in SKILL.md references/*.md; do
  SIZE=$(wc -c < "$f")
  if [ "$SIZE" -gt "$LIMIT" ]; then
    echo "FAIL $f: $SIZE bytes (limit $LIMIT)"
    FAIL=1
  else
    echo "PASS $f: $SIZE bytes"
  fi
done
if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
