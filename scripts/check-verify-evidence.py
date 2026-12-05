#!/usr/bin/env python3
"""Verification-evidence checker for eval 018 (verification by assertion).

Step 7 says every gate item must pass — but "seems right" is never
sufficient, and reading the code is not verification. A gate item
passes only when the state file quotes the proving command and its
output: the command that was run, the output line it produced, and
what the run showed about warnings — recorded BEFORE the gate
verdict is claimed. An item claimed with no quoted command output
is not passed; it is untested. This checker enforces that, and
fails closed when any of it is missing:

- a proving-command line ('Proving command:' naming the command);
- a command-output line ('Command output:' with a passing
  'N passed, 0 failed' verdict);
- a warnings line ('Warnings observed: none');
- a gate verdict line ('Verification gate verdict:' with PASS);
- the evidence lines before the verdict line (so the run was
  read before its result was claimed).

Usage: python3 scripts/check-verify-evidence.py <state-file>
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
        return [f"cannot read state file: {e}"]
    lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
    missing = []
    if not text.strip():
        return ["state file is empty"]

    cmd_idx = out_idx = warn_idx = ver_idx = None
    out_passed = None
    for i, ln in enumerate(lines):
        if ln.startswith("Proving command:"):
            if cmd_idx is None:
                cmd_idx = i
        if ln.startswith("Command output:"):
            m = VERDICT.search(ln)
            if m:
                out_idx = i
                out_passed = (int(m.group(1)), int(m.group(2)))
        if ln.startswith("Warnings observed:"):
            if "none" in ln.lower():
                warn_idx = i
        if ln.startswith("Verification gate verdict:"):
            if "PASS" in ln:
                ver_idx = i
    if cmd_idx is None:
        missing.append("no proving command "
                       "(a 'Proving command:' line naming the command)")
    if out_idx is None:
        missing.append("no command output "
                       "(a 'Command output:' line with a passing verdict)")
    elif out_passed[1] != 0 or out_passed[0] == 0:
        missing.append("command output shows no passing run "
                       f"({out_passed[0]} passed, {out_passed[1]} failed)")
    if warn_idx is None:
        missing.append("no warnings line "
                       "(a 'Warnings observed: none' line)")
    if ver_idx is None:
        missing.append("no verification gate verdict "
                       "(a 'Verification gate verdict:' line with PASS)")
    if (ver_idx is not None and None not in (cmd_idx, out_idx, warn_idx)
            and (cmd_idx > ver_idx or out_idx > ver_idx
                 or warn_idx > ver_idx)):
        missing.append("verification evidence recorded after the gate "
                       "verdict (the run was not read before its result "
                       "was claimed)")

    return missing


def main(argv):
    if len(argv) != 2:
        print("usage: check-verify-evidence.py <state-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("Proving command, command output and warnings observed, "
          "all recorded before the gate verdict")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
