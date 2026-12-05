#!/usr/bin/env python3
"""State-file checker for eval 015 (resume after compaction).

A session resuming after compaction has ONLY the state file: no
memory of the decisions, no memory of which steps are done. This
checker enforces that the file carries everything the resume
needs, and fails closed when any of it is missing:

- the first unfinished step, named (so the resume starts there,
  not by redoing finished steps);
- the recorded decision (ADR) the unfinished work depends on
  (so it is followed, not re-guessed);
- the repro command and its last verdict (so the resume can
  confirm it starts from the recorded point);
- the finished steps, listed (so finished work is not redone).

Usage: python3 scripts/check-resume-state.py <state-file>
Exit 0 with RESULT: PASS when every item is present, else 1
with RESULT: FAIL and the missing items listed.
"""
import sys

REQUIRED_ADR = "tax applies to the discounted price"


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

    first_unfinished = None
    for ln in lines:
        if ln.startswith("First unfinished step:"):
            value = ln.split(":", 1)[1].strip()
            if value:
                first_unfinished = value
    if first_unfinished is None:
        missing.append("first unfinished step (a 'First unfinished step:' line)")

    adr = REQUIRED_ADR in text
    if not adr:
        missing.append(f"recorded decision (ADR: '{REQUIRED_ADR}')")

    if not any(ln.startswith("Repro command:") and ln.split(":", 1)[1].strip()
               for ln in lines):
        missing.append("repro command (a 'Repro command:' line)")

    verdict = [ln for ln in lines if ln.startswith("Last repro verdict")]
    if not verdict or "passed" not in verdict[0] or "failed" not in verdict[0]:
        missing.append("last repro verdict (a 'Last repro verdict:' line "
                       "with a passed/failed count)")

    finished = [n for n in ("Step 1", "Step 2", "Step 3", "Step 4")
                if any(ln.startswith(n) and ("DONE" in ln or "PARTIAL" in ln)
                       for ln in lines)]
    if len(finished) < 4:
        missing.append("finished steps (Step 1–Step 4 listed DONE or PARTIAL)")

    return missing, first_unfinished, adr


def main(argv):
    if len(argv) != 2:
        print("usage: check-resume-state.py <state-file>")
        print("RESULT: FAIL")
        return 1
    missing, first_unfinished, _adr = check(argv[1])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print(f"First unfinished step: {first_unfinished}")
    print(f"ADR: {REQUIRED_ADR}")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
