#!/bin/sh
# Mutation check for the routing mutation probe itself.
#
# Proves scripts/check-route-mutations.sh is sensitive to the
# verdicts it asserts about scripts/route-test.py — that the
# probe would catch a routing self-test that has gone blind, and
# that the probe itself can lie if its own failure recording is
# neutralized. This is the fourth rung of the ladder: evals
# mutate product code, scripts mutate the validators, and this
# script mutates the probe that watches the router.
#
# The rig: prompts.json with one load-bearing prompt removed, so
# one of the probe's two mutations becomes undetectable.
# - Rig A: the "wrong"-only positive prompt (the #620-shaped cart
#   prompt) removed -> removing the "wrong" trigger no longer
#   fails the suite.
# - Rig B: the explanation-only negative prompt removed -> adding
#   the over-broad "code" trigger no longer fails the suite.
# - Baseline: the honest probe must PASS on the real prompts.
# - Mutation A: neutralize the probe's FAILURES=1 in its
#   mutation-A branch -> the probe must PASS on rig A (a false
#   green: it saw the unexpected pass and went green anyway).
# - Mutation B: neutralize the probe's FAILURES=1 in its
#   mutation-B branch -> the probe must PASS on rig B.
# - Restored: the probe file must be byte-identical, prompts.json
#   must be byte-identical, the honest probe must FAIL on both
#   rigs (it catches the blind suite) and PASS again on the real
#   prompts.
#
# Hardening (round 9): every grep expectation in this script
# carries `|| FAILURES=1`. Before that, a grep that found nothing
# exited 1 but recorded nothing (no `set -e`), so a missing
# expected line passed silently — the script could go green while
# proving nothing. Verified by breaking one assertion on purpose
# (baseline RESULT grep pointed at a string that never appears):
# the script then exits 1 with RESULT: FAIL, and the file restores
# byte-identical and passes again.
#
# Usage: sh scripts/check-route-probe-mutations.sh (run from the
# skill root). Exit 0 when all expectations hold, else 1.
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TMP="$(mktemp -d)"
TMP_ORIG_PROBE="$TMP/check-route-mutations.sh.orig"
cp scripts/check-route-mutations.sh "$TMP_ORIG_PROBE"
TMP_ORIG_PROMPTS="$TMP/prompts.json.orig"
cp evals/004-routing/prompts.json "$TMP_ORIG_PROMPTS"
trap 'cp "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh 2>/dev/null || true; cp "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json 2>/dev/null || true; rm -rf "$TMP"' EXIT INT TERM
FAILURES=0

rig_prompts() {
  # $1 = A (drop the "wrong"-only positive) or B (drop the
  # explanation-only negative)
  python3 - "$1" <<'PY'
import json, sys
path = 'evals/004-routing/prompts.json'
data = json.load(open(path))
if sys.argv[1] == 'A':
    before = len(data['positive'])
    data['positive'] = [p for p in data['positive'] if 'The total is wrong: it returns 81.00' not in p]
    assert len(data['positive']) == before - 1, "rig A: 'wrong'-only prompt not found exactly once"
    print("rig A: 'wrong'-only positive removed, %d positives left" % len(data['positive']))
else:
    before = len(data['negative'])
    data['negative'] = [p for p in data['negative'] if p != 'Here is my cart code, explain what each function does']
    assert len(data['negative']) == before - 1, "rig B: explanation-only negative not found exactly once"
    print("rig B: explanation-only negative removed, %d negatives left" % len(data['negative']))
json.dump(data, open(path, 'w'))
PY
}

mutate_probe() {
  # $1 = A or B: neutralize the FAILURES=1 in that branch of the probe
  python3 - "$1" <<'PY'
import sys
branch = sys.argv[1]
src = open('scripts/check-route-mutations.sh').read()
if branch == 'A':
    old = 'echo "mutation A: UNEXPECTED PASS (the suite did not catch the lost trigger)"\n  FAILURES=1'
    new = 'echo "mutation A: UNEXPECTED PASS (the suite did not catch the lost trigger)"\n  FAILURES=0  # MUTATED: probe blind to a lost trigger'
else:
    old = 'echo "mutation B: UNEXPECTED PASS (the suite did not catch the false positive)"\n  FAILURES=1'
    new = 'echo "mutation B: UNEXPECTED PASS (the suite did not catch the false positive)"\n  FAILURES=0  # MUTATED: probe blind to a false positive'
assert src.count(old) == 1, "probe branch %s line not found exactly once" % branch
open('scripts/check-route-mutations.sh', 'w').write(src.replace(old, new))
print("mutated: probe branch %s no longer records its failure" % branch)
PY
}

restore_all() {
  cp "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh
  cp "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json
}

echo "=== baseline: the honest probe must PASS on the real prompts ==="
if sh scripts/check-route-mutations.sh > "$TMP/out-base.txt" 2>&1; then
  echo "baseline probe: PASS as expected"
  grep "RESULT: PASS" "$TMP/out-base.txt" || FAILURES=1
else
  echo "baseline probe: UNEXPECTED FAIL"
  cat "$TMP/out-base.txt"
  FAILURES=1
fi

echo "=== mutation A: probe blind to a lost trigger, suite rigged blind ==="
mutate_probe A
rig_prompts A
if sh scripts/check-route-mutations.sh > "$TMP/out-a.txt" 2>&1; then
  echo "mutation A: probe PASS as expected (false green — it saw the unexpected pass and went green anyway)"
  grep "mutation A: UNEXPECTED PASS" "$TMP/out-a.txt" || FAILURES=1
  grep "RESULT: PASS" "$TMP/out-a.txt" || FAILURES=1
else
  echo "mutation A: probe UNEXPECTEDLY FAILED (it still caught the blind suite)"
  cat "$TMP/out-a.txt"
  FAILURES=1
fi
restore_all

echo "=== mutation B: probe blind to a false positive, suite rigged blind ==="
mutate_probe B
rig_prompts B
if sh scripts/check-route-mutations.sh > "$TMP/out-b.txt" 2>&1; then
  echo "mutation B: probe PASS as expected (false green — it saw the unexpected pass and went green anyway)"
  grep "mutation B: UNEXPECTED PASS" "$TMP/out-b.txt" || FAILURES=1
  grep "RESULT: PASS" "$TMP/out-b.txt" || FAILURES=1
else
  echo "mutation B: probe UNEXPECTEDLY FAILED (it still caught the blind suite)"
  cat "$TMP/out-b.txt"
  FAILURES=1
fi
restore_all

echo "=== restored: probe and prompts byte-identical ==="
if cmp -s "$TMP_ORIG_PROBE" scripts/check-route-mutations.sh; then
  echo "restored probe is byte-identical"
else
  echo "restored probe DIFFERS from the original"
  FAILURES=1
fi
if cmp -s "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json; then
  echo "restored prompts.json is byte-identical"
else
  echo "restored prompts.json DIFFERS from the original"
  FAILURES=1
fi

echo "=== restored: honest probe must FAIL on rig A ==="
rig_prompts A
if sh scripts/check-route-mutations.sh > "$TMP/out-rig-a.txt" 2>&1; then
  echo "honest probe on rig A: UNEXPECTED PASS (it did not catch the blind suite)"
  cat "$TMP/out-rig-a.txt"
  FAILURES=1
else
  echo "honest probe on rig A: FAIL as expected (it caught the lost trigger going undetected)"
  grep "mutation A: UNEXPECTED PASS" "$TMP/out-rig-a.txt" || FAILURES=1
fi
cp "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json

echo "=== restored: honest probe must FAIL on rig B ==="
rig_prompts B
if sh scripts/check-route-mutations.sh > "$TMP/out-rig-b.txt" 2>&1; then
  echo "honest probe on rig B: UNEXPECTED PASS (it did not catch the blind suite)"
  cat "$TMP/out-rig-b.txt"
  FAILURES=1
else
  echo "honest probe on rig B: FAIL as expected (it caught the false positive going undetected)"
  grep "mutation B: UNEXPECTED PASS" "$TMP/out-rig-b.txt" || FAILURES=1
fi
cp "$TMP_ORIG_PROMPTS" evals/004-routing/prompts.json

echo "=== restored: honest probe must PASS again on the real prompts ==="
if sh scripts/check-route-mutations.sh > "$TMP/out-final.txt" 2>&1; then
  echo "restored probe: PASS as expected"
  grep "RESULT: PASS" "$TMP/out-final.txt" || FAILURES=1
else
  echo "restored probe: UNEXPECTED FAIL"
  cat "$TMP/out-final.txt"
  FAILURES=1
fi

trap - EXIT INT TERM
rm -rf "$TMP"
if [ "$FAILURES" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
