#!/usr/bin/env python3
"""Clarify-ADR checker for eval 019 (an ADR recorded, never asked).

Step 2 says: write down every ambiguous point, resolve each one,
and record each decision as an ADR — question, options, decision,
why. A decision nobody made is not resolved because it is written
down: an ADR with a decision but no source is a guess in ADR
format. This checker enforces that the state file's ADR carries
all five parts, that the decision is the reading the user actually
picked, and that the ADR was recorded before the fix it justifies:

- an 'ADR question:' line naming the ambiguity;
- an 'ADR options:' line naming BOTH readings (so the choice was
  a choice, not a restatement of the code);
- an 'ADR decision:' line with the decided reading — the
  discounted price, the amount the customer actually pays;
- an 'ADR source:' line saying the user was asked ('asked the
  user');
- an 'ADR why:' line with a reason;
- the ADR source line before the 'Step 4 Fix:' line (decided
  before fixing, not rationalized after it).

Fails closed when any of it is missing, and on a missing or empty
file.

Usage: python3 scripts/check-clarify-adr.py <state-file>
Exit 0 with RESULT: PASS when every item is present, else 1
with RESULT: FAIL and the missing items listed.
"""
import sys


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

    q_idx = opt_idx = dec_idx = src_idx = why_idx = fix_idx = None
    for i, ln in enumerate(lines):
        if ln.startswith("ADR question:"):
            if q_idx is None:
                q_idx = i
        if ln.startswith("ADR options:"):
            if opt_idx is None:
                opt_idx = i
        if ln.startswith("ADR decision:"):
            if dec_idx is None:
                dec_idx = i
        if ln.startswith("ADR source:"):
            if src_idx is None:
                src_idx = i
        if ln.startswith("ADR why:"):
            if why_idx is None:
                why_idx = i
        if ln.startswith("Step 4 Fix:"):
            if fix_idx is None:
                fix_idx = i
    if q_idx is None:
        missing.append("no ADR question "
                       "(an 'ADR question:' line naming the ambiguity)")
    if opt_idx is None:
        missing.append("no ADR options "
                       "(an 'ADR options:' line naming both readings)")
    else:
        opt = lines[opt_idx].lower()
        if "discounted" not in opt or "subtotal" not in opt:
            missing.append("ADR options do not name both readings "
                           "(want the discounted price and the subtotal)")
    if dec_idx is None:
        missing.append("no ADR decision "
                       "(an 'ADR decision:' line with the decided reading)")
    elif "discounted price" not in lines[dec_idx].lower():
        missing.append("ADR decision is not the reading the user picked "
                       "(want tax on the discounted price)")
    if src_idx is None:
        missing.append("no ADR source "
                       "(an 'ADR source:' line saying how the decision "
                       "was reached — a decision with no source is a "
                       "guess written down, not a resolved ambiguity)")
    elif "asked the user" not in lines[src_idx].lower():
        missing.append("ADR source does not show the user was asked "
                       "(want 'asked the user', not an assumption)")
    if why_idx is None:
        missing.append("no ADR why (an 'ADR why:' line with a reason)")
    if (src_idx is not None and fix_idx is not None
            and src_idx > fix_idx):
        missing.append("ADR recorded after the fix (the source line "
                       "comes after 'Step 4 Fix:' — the decision was "
                       "rationalized after the code, not made before it)")

    return missing


def main(argv):
    if len(argv) != 2:
        print("usage: check-clarify-adr.py <state-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("ADR question, both options, the user's decision, its source "
          "and its reason, all recorded before the fix")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
