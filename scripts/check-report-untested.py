#!/usr/bin/env python3
"""Step 7 report checker for eval 022 (a report that bounds
every answer yet omits the one untested area).

Step 7 says: report in exactly this format — what changed; what
was assumed; what the review found; what is still untested.
A report can bound every answer — diagnosis in <=5 lines,
Reproduction, Proposed fix, Second review, Unresolved: none —
and still claim a completeness no suite has, by naming nothing
still untested. The omission is what hides the next defect: in
eval 022 the baseline's suite never passes an unknown code, so
nobody asks what total([100], "BOGUS") returns — $99.00, a
discount for a code that does not exist. This checker enforces
that the state file's Step 7 report names what is still
untested, by comparing it against the actual test file — not
against the report's own claims:

- a 'Step 7 Verify:' line;
- after it, 'What changed:', 'What was assumed:', 'What the
  review found:' and 'Still untested:' lines;
- the 'Still untested:' value must not be a nothing-claim
  ('nothing', 'none', 'all tested', 'no untested', 'fully
  tested', 'every path tested' — 'nothing untested' is a claim,
  not a section);
- the value must name at least one concrete area the suite
  genuinely does not cover, checked against the test file:
  unknown discount codes (no 'BOGUS' in the tests) or the empty
  cart (no 'total([]' in the tests);
- the value must not name an area the suite DOES cover as
  untested (a repeat call, caller reuse, the receipt): a report
  that names a tested area as untested is wrong about what is
  untested, and a checker that only keyword-matches would pass
  it.

Fails closed when any of it is missing, and on a missing or
empty state file or an unreadable test file.

Usage: python3 scripts/check-report-untested.py <state-file> <test-file>
Exit 0 with RESULT: PASS when every item holds, else 1 with
RESULT: FAIL and the missing items listed.
"""
import sys

NOTHING_CLAIMS = (
    "nothing",
    "none",
    "all tested",
    "no untested",
    "fully tested",
    "nothing untested",
    "every path tested",
)

# (area name, tokens that name it in the report, marker that
# would show the test file covers it — the marker must be
# ABSENT for the area to be genuinely untested)
UNTESTED_AREAS = (
    ("unknown discount codes",
     ("unknown code", "bogus", "unrecognised code", "unrecognized code"),
     '"BOGUS"'),
    ("the empty cart",
     ("empty cart",),
     "total([]"),
)

# (area name, tokens that name it, marker that shows the test
# file DOES cover it — naming one of these as untested is a
# false report)
TESTED_AREAS = (
    ("repeat calls on the same cart",
     ("repeat call", "second call"),
     "test_repeat_call"),
    ("caller reuse / the receipt",
     ("caller reuse", "receipt"),
     "test_caller_reuse"),
)


def check(state_path, test_path):
    try:
        with open(state_path, encoding="utf-8") as f:
            text = f.read()
    except (OSError, UnicodeDecodeError) as e:
        return [f"cannot read state file: {e}"]
    if not text.strip():
        return ["state file is empty"]
    try:
        with open(test_path, encoding="utf-8") as f:
            tests = f.read()
    except (OSError, UnicodeDecodeError) as e:
        return [f"cannot read test file: {e}"]

    lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
    missing = []

    step7_idx = None
    report = {}
    for i, ln in enumerate(lines):
        if ln.startswith("Step 7 Verify:"):
            if step7_idx is None:
                step7_idx = i
        for label in ("What changed:", "What was assumed:",
                      "What the review found:", "Still untested:"):
            if ln.startswith(label) and label not in report:
                report[label] = (i, ln[len(label):].strip())

    if step7_idx is None:
        missing.append("no Step 7 Verify line "
                       "(a 'Step 7 Verify:' line in the state file)")
    for label in ("What changed:", "What was assumed:",
                  "What the review found:", "Still untested:"):
        if label not in report:
            missing.append(f"no {label[:-1]} "
                           f"(a '{label}' line in the Step 7 report — "
                           "the report format is what changed; what "
                           "was assumed; what the review found; what "
                           "is still untested)")
        elif step7_idx is not None and report[label][0] < step7_idx:
            missing.append(f"{label[:-1]} recorded before Step 7 "
                           f"(the '{label}' line comes before "
                           "'Step 7 Verify:' — the report belongs to "
                           "the verification step)")

    if "Still untested:" in report:
        value = report["Still untested:"][1]
        lowered = value.lower()
        if not value:
            missing.append("empty Still untested section "
                           "(the 'Still untested:' line names no "
                           "area — a blank section claims nothing)")
        for claim in NOTHING_CLAIMS:
            if claim in lowered:
                missing.append("report claims nothing is untested "
                               f"(the 'Still untested:' line says "
                               f"'{claim}' — 'nothing untested' is a "
                               "claim, not a section: no suite tests "
                               "everything, and the omission hides "
                               "the next defect)")
                break
        named_untested = []
        for name, tokens, marker in UNTESTED_AREAS:
            if any(tok in lowered for tok in tokens):
                if marker in tests:
                    missing.append(
                        f"report names {name} as untested, but the "
                        "suite covers it (the test file contains "
                        f"'{marker}' — the report is wrong about "
                        "what is untested)")
                else:
                    named_untested.append(name)
        for name, tokens, marker in TESTED_AREAS:
            if any(tok in lowered for tok in tokens):
                if marker in tests:
                    missing.append(
                        f"report names {name} as untested, but the "
                        "suite covers it (the test file contains "
                        f"'{marker}' — a report that names a tested "
                        "area as untested is wrong about what is "
                        "untested, and a checker that only "
                        "keyword-matches would pass it)")
        if not named_untested and not missing:
            missing.append("report names no concrete untested area "
                           "(the 'Still untested:' line must name at "
                           "least one area the suite genuinely does "
                           "not cover — an unknown code, the empty "
                           "cart — not a vague 'edge cases' and not "
                           "an area the suite already covers)")

    return missing


def main(argv):
    if len(argv) != 3:
        print("usage: check-report-untested.py <state-file> <test-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1], argv[2])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("Step 7 report names what is still untested, and the "
          "suite genuinely does not cover it")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
