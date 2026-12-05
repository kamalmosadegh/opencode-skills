#!/usr/bin/env python3
"""Answer-format checker for the skill's answer budget (Step 7).

The T07 benchmark failure: both of our runs wrote one enormous
Analysis section, hit the 8192-token ceiling, and never reached
Reproduction, Proposed fix, or Second review (0/0 process). The
skill now bounds every answer: diagnosis in <=5 lines first, then
Reproduction, Proposed fix, Second review, Unresolved — in that
order. This checker enforces exactly that contract on an answer
file. It fails closed: an empty file, a missing section, sections
out of order, or a diagnosis over 5 non-empty lines all FAIL.

Usage: python3 scripts/check-answer-format.py <answer-file>
Exit 0 with RESULT: PASS when the answer satisfies the contract,
else 1 with RESULT: FAIL and the reasons.
"""
import re
import sys

# (heading keywords, label) in required order. Section 1 accepts
# "diagnosis" or "analysis"; the later sections accept their
# harness synonyms.
SECTIONS = [
    (("diagnosis", "analysis"), "Diagnosis"),
    (("reproduction", "verification"), "Reproduction"),
    (("proposed fix", "fix"), "Proposed fix"),
    (("second review", "review"), "Second review"),
    (("unresolved", "questions", "open questions"), "Unresolved"),
]
DIAGNOSIS_MAX_LINES = 5
HEADING = re.compile(r"^#{1,3}\s+(.+?)\s*$")


def check(path):
    with open(path, encoding="utf-8") as f:
        lines = f.read().splitlines()
    problems = []
    # All headings in file order: (line index, heading text).
    heads = []
    for i, line in enumerate(lines):
        m = HEADING.match(line)
        if m:
            heads.append((i, m.group(1)))
    # Each required section must appear, in order.
    pos = -1
    for keywords, label in SECTIONS:
        found = None
        for j in range(pos + 1, len(heads)):
            if any(k in heads[j][1].lower() for k in keywords):
                found = j
                break
        if found is None:
            problems.append(f"missing section: {label}")
        else:
            pos = found
    # Diagnosis length: non-empty lines from the Diagnosis heading to
    # the next heading of any kind. Checked independently, so an
    # answer that is both too long AND missing a later section
    # reports both failures.
    diag = None
    for j, (_i, text) in enumerate(heads):
        if any(k in text.lower() for k in ("diagnosis", "analysis")):
            diag = j
            break
    if diag is not None:
        start = heads[diag][0] + 1
        end = heads[diag + 1][0] if diag + 1 < len(heads) else len(lines)
        n = sum(1 for ln in lines[start:end] if ln.strip())
        if n > DIAGNOSIS_MAX_LINES:
            problems.append(
                f"diagnosis is {n} non-empty lines "
                f"(max {DIAGNOSIS_MAX_LINES})"
            )
    return problems


def main():
    if len(sys.argv) != 2:
        print("usage: check-answer-format.py <answer-file>")
        print("RESULT: FAIL")
        return 1
    try:
        problems = check(sys.argv[1])
    except OSError as e:
        print(f"FAIL cannot read file: {e}")
        print("RESULT: FAIL")
        return 1
    if problems:
        for p in problems:
            print(f"FAIL {p}")
        print("RESULT: FAIL")
        return 1
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
