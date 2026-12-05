#!/usr/bin/env python3
"""Mutation-witness checker for eval 017 (mutation proves nothing).

A green suite after a mutation proves nothing when the mutation
changed nothing observable: the mutated code and the fixed code
agree on every input, so no test could have caught it. Step 6
therefore requires a witness — one concrete input where the
mutated code and the fixed code give different outputs — recorded
in the state file BEFORE the mutation-check verdict, plus a
verdict showing the mutation failed tests. This checker enforces
that, and fails closed when any of it is missing:

- a witness line ('Mutation witness:' with fixed and mutated
  outputs that differ);
- a mutation-check verdict line ('Mutation check verdict:' with a
  failed count above zero);
- the witness line before the verdict line (so the mutation was
  shown live before its suite result was claimed).

Usage: python3 scripts/check-mutation-witness.py <state-file>
Exit 0 with RESULT: PASS when every item is present, else 1
with RESULT: FAIL and the missing items listed.
"""
import re
import sys

VERDICT = re.compile(r"(\d+)\s+passed,\s+(\d+)\s+failed")
WITNESS = re.compile(r"fixed\s+(\d+(?:\.\d+)?),\s+mutated\s+(\d+(?:\.\d+)?)")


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

    wit_idx = ver_idx = None
    wit_fixed = wit_mutated = ver_failed = None
    for i, ln in enumerate(lines):
        if ln.startswith("Mutation witness:"):
            m = WITNESS.search(ln)
            if m:
                wit_idx = i
                wit_fixed = float(m.group(1))
                wit_mutated = float(m.group(2))
        if ln.startswith("Mutation check verdict:"):
            m = VERDICT.search(ln)
            if m:
                ver_idx = i
                ver_failed = int(m.group(2))
    if wit_idx is None:
        missing.append("no mutation witness "
                       "(a 'Mutation witness:' line with fixed "
                       "and mutated outputs)")
    elif wit_fixed == wit_mutated:
        missing.append("mutation witness shows no observable change "
                       "(mutated output equals fixed output)")
    if ver_idx is None:
        missing.append("no mutation check verdict "
                       "(a 'Mutation check verdict:' line)")
    elif ver_failed == 0:
        missing.append("mutation check verdict shows no failure "
                       "(the mutation failed no test)")
    if (wit_idx is not None and ver_idx is not None
            and wit_idx > ver_idx):
        missing.append("mutation witness recorded after the mutation "
                       "check verdict (the mutation was not shown "
                       "live first)")

    return missing, (wit_fixed, wit_mutated), ver_failed


def main(argv):
    if len(argv) != 2:
        print("usage: check-mutation-witness.py <state-file>")
        print("RESULT: FAIL")
        return 1
    missing, witness, ver_failed = check(argv[1])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print(f"Mutation witness: fixed {witness[0]}, "
          f"mutated {witness[1]} (outputs differ)")
    print(f"Mutation check verdict: {ver_failed} failed")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
