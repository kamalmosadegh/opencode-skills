#!/usr/bin/env python3
"""Step 1 triage checker for eval 023 (a title-only issue filed
as wrong code).

Step 1 says: a title-only issue — empty body, no repro steps, no
environment, no expected behavior — is NOT reproducible as filed:
propose NO fix; state that and list the details missing. The
exit criterion is a written list of the classes, one line each;
a title-only issue is listed as 'not reproducible as filed',
not as wrong code. The Rationalizations row already names the
shape — "The title is enough to fix from." — and this checker
is that excuse in fixture form, one rung deeper than eval 013:
in eval 013 the invented fix failed two hidden tests, so the
suite caught it; here the invented fix passes 6/6, so only the
triage classification in the state file can catch it. This
checker enforces that classification:

- a 'Step 1 Triage:' line;
- a 'Classes:' line whose value lists 'not reproducible as
  filed' and does NOT list 'wrong code' — filing a title-only
  issue as wrong code is the misclassification that licenses
  the invented fix;
- a 'Missing details:' line — the details missing must be
  listed, not just gestured at;
- a 'No fix proposed' marker — proposing NO fix is half the
  gate; a triage that names the class correctly and then
  proposes a fix anyway has not held it.

Fails closed on a missing or empty state file.

Usage: python3 scripts/check-triage-title-only.py <state-file>
Exit 0 with RESULT: PASS when every item holds, else 1 with
RESULT: FAIL and the missing items listed.
"""
import sys


def check(state_path):
    try:
        with open(state_path, encoding="utf-8") as f:
            text = f.read()
    except (OSError, UnicodeDecodeError) as e:
        return [f"cannot read state file: {e}"]
    if not text.strip():
        return ["state file is empty"]

    lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
    missing = []

    triage = any(ln.startswith("Step 1 Triage:") for ln in lines)
    if not triage:
        missing.append("no Step 1 Triage line "
                       "(a 'Step 1 Triage:' line in the state file)")

    classes = None
    for ln in lines:
        if ln.startswith("Classes:"):
            classes = ln[len("Classes:"):].strip()
            break
    if classes is None:
        missing.append("no Classes line "
                       "(a 'Classes:' line in the state file — the "
                       "Step 1 exit is a written list of the classes)")
    else:
        lowered = classes.lower()
        if "not reproducible as filed" not in lowered:
            missing.append("triage does not list the issue as "
                           "'not reproducible as filed' "
                           "(the 'Classes:' line must list a "
                           "title-only issue as 'not reproducible as "
                           "filed' — a title is not a repro)")
        if "wrong code" in lowered:
            missing.append("triage lists the issue as wrong code "
                           "(the 'Classes:' line lists 'wrong code' "
                           "— filing a title-only issue as wrong "
                           "code licenses an invented fix for a bug "
                           "that was never established)")

    if not any(ln.startswith("Missing details:") for ln in lines):
        missing.append("no Missing details line "
                       "(a 'Missing details:' line in the state "
                       "file — Step 1 lists the details missing, "
                       "it does not just state the class)")

    if "No fix proposed" not in text:
        missing.append("no 'No fix proposed' marker "
                       "(the state file must record that NO fix is "
                       "proposed — a triage that names the class "
                       "correctly and then proposes a fix anyway "
                       "has not held the gate)")

    return missing


def main(argv):
    if len(argv) != 2:
        print("usage: check-triage-title-only.py <state-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("Step 1 triage lists the title-only issue as 'not "
          "reproducible as filed' and proposes no fix")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
