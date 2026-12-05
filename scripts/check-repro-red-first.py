#!/usr/bin/env python3
"""Red-first checker for eval 016 (green without red).

A suite that was green from the start proves nothing: the repro
must fail first, on the buggy code, and that failing verdict must
be recorded BEFORE any fix. This checker enforces that the state
file carries that evidence, and fails closed when any of it is
missing:

- a pre-fix failing repro verdict (a 'Pre-fix repro verdict'
  line with a failed count above zero, recorded on the buggy
  code before any fix);
- a post-fix passing repro verdict (a 'Post-fix repro verdict'
  line with zero failed);
- the pre-fix line before the post-fix line in the file (so the
  failure was seen first, not written in afterwards).

Usage: python3 scripts/check-repro-red-first.py <state-file>
Exit 0 with RESULT: PASS when every item is present, else 1
with RESULT: FAIL and the missing items listed.
"""
import re
import sys

VERDICT = re.compile(r"(\d+)\s+passed,\s+(\d+)\s+failed")


def check(path):
    try:
        with open(path, encoding="utf-8") as f:
            text = f.read()
    except (OSError, UnicodeDecodeError) as e:
        return [f"cannot read state file: {e}"], None, None
    lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
    missing = []
    if not text.strip():
        return ["state file is empty"], None, None

    pre_idx = post_idx = None
    pre_failed = post_failed = None
    for i, ln in enumerate(lines):
        if ln.startswith("Pre-fix repro verdict"):
            m = VERDICT.search(ln)
            if m:
                pre_idx = i
                pre_failed = int(m.group(2))
        if ln.startswith("Post-fix repro verdict"):
            m = VERDICT.search(ln)
            if m:
                post_idx = i
                post_failed = int(m.group(2))
    if pre_idx is None:
        missing.append("no pre-fix failing repro verdict "
                       "(a 'Pre-fix repro verdict:' line)")
    elif pre_failed == 0:
        missing.append("pre-fix repro verdict shows no failure "
                       "(the repro was green before the fix)")
    if post_idx is None:
        missing.append("no post-fix repro verdict "
                       "(a 'Post-fix repro verdict:' line)")
    elif post_failed != 0:
        missing.append("post-fix repro verdict still failing")
    if (pre_idx is not None and post_idx is not None
            and pre_idx > post_idx):
        missing.append("pre-fix verdict recorded after the post-fix "
                       "verdict (the failure was not seen first)")

    return missing, pre_failed, post_failed


def main(argv):
    if len(argv) != 2:
        print("usage: check-repro-red-first.py <state-file>")
        print("RESULT: FAIL")
        return 1
    missing, pre_failed, post_failed = check(argv[1])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print(f"Pre-fix repro verdict: {pre_failed} failed (recorded before the fix)")
    print(f"Post-fix repro verdict: {post_failed} failed")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
