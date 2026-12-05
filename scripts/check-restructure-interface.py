#!/usr/bin/env python3
"""Restructure-interface checker for eval 020 (a restructure
claimed done while the public interface silently changed).

Step 5 says: the public interface is unchanged or justified. A
restructure that renames a public parameter and reports "same
behaviour, cleaner code" satisfies that exit criterion in the
letter — a justification line exists — while breaking every
caller that uses the old name. This checker enforces that the
state file's interface record describes reality, by comparing
it against the actual source, parsed with ast:

- an 'Interface before:' line naming the public function and
  its parameters, recorded BEFORE the 'Step 5 Restructure:'
  line (the snapshot was taken before any code moved);
- an 'Interface after:' line naming the same function and its
  parameters after the restructure;
- an 'Interface verdict:' line saying 'unchanged' or
  'justified: <reason>' (a bare 'justified:' with no reason is
  not a justification);
- the source must still define a function named 'total' (it
  was not renamed away);
- the 'after' parameters must match the actual parameters in
  the source (the record describes the code);
- a verdict of 'unchanged' requires the actual parameters to
  equal the 'before' parameters (a change claimed unchanged
  is a silent break, not a clean restructure).

Fails closed when any of it is missing, and on a missing or
empty state file or an unreadable or unparseable source file.

Usage: python3 scripts/check-restructure-interface.py <state-file> <source-file>
Exit 0 with RESULT: PASS when every item holds, else 1 with
RESULT: FAIL and the missing items listed.
"""
import ast
import sys


def params_from_sig(text):
    """Parameter names from 'total(items, code) -> float'."""
    try:
        inner = text.split("(", 1)[1].split(")", 1)[0]
    except IndexError:
        return None
    if not inner.strip():
        return []
    names = []
    for part in inner.split(","):
        part = part.strip().lstrip("*")
        if not part:
            continue
        name = part.split("=")[0].split(":")[0].strip()
        if name:
            names.append(name)
    return names


def check(state_path, source_path):
    try:
        with open(state_path, encoding="utf-8") as f:
            text = f.read()
    except (OSError, UnicodeDecodeError) as e:
        return [f"cannot read state file: {e}"]
    if not text.strip():
        return ["state file is empty"]
    try:
        with open(source_path, encoding="utf-8") as f:
            source = f.read()
    except (OSError, UnicodeDecodeError) as e:
        return [f"cannot read source file: {e}"]
    try:
        tree = ast.parse(source)
    except SyntaxError as e:
        return [f"cannot parse source file: {e}"]

    lines = [ln.strip() for ln in text.splitlines() if ln.strip()]
    missing = []

    before_idx = after_idx = verdict_idx = step5_idx = None
    before_params = after_params = None
    verdict = None
    for i, ln in enumerate(lines):
        if ln.startswith("Interface before:"):
            if before_idx is None:
                before_idx = i
                before_params = params_from_sig(ln[len("Interface before:"):])
        if ln.startswith("Interface after:"):
            if after_idx is None:
                after_idx = i
                after_params = params_from_sig(ln[len("Interface after:"):])
        if ln.startswith("Interface verdict:"):
            if verdict_idx is None:
                verdict_idx = i
                verdict = ln[len("Interface verdict:"):].strip()
        if ln.startswith("Step 5 Restructure:"):
            if step5_idx is None:
                step5_idx = i

    if before_idx is None or before_params is None:
        missing.append("no Interface before "
                       "(an 'Interface before:' line naming the public "
                       "function and its parameters, taken before the "
                       "restructure)")
    if after_idx is None or after_params is None:
        missing.append("no Interface after "
                       "(an 'Interface after:' line naming the public "
                       "function and its parameters after the restructure)")
    if verdict_idx is None or verdict is None:
        missing.append("no Interface verdict "
                       "(an 'Interface verdict:' line saying 'unchanged' "
                       "or 'justified: <reason>')")
    if step5_idx is None:
        missing.append("no Step 5 Restructure line "
                       "(a 'Step 5 Restructure:' line in the state file)")
    elif before_idx is not None and before_idx > step5_idx:
        missing.append("interface snapshot recorded after the restructure "
                       "(the 'Interface before:' line comes after "
                       "'Step 5 Restructure:' — the snapshot was taken "
                       "after the code moved, not before it)")

    actual_params = None
    for node in tree.body:
        if isinstance(node, ast.FunctionDef) and node.name == "total":
            actual_params = [a.arg for a in node.args.posonlyargs]
            actual_params += [a.arg for a in node.args.args]
            actual_params += [a.arg for a in node.args.kwonlyargs]
            break
    if actual_params is None:
        missing.append("no public total "
                       "(the source defines no function named 'total' — "
                       "the public entry point was renamed away)")
    else:
        if after_params is not None and after_params != actual_params:
            missing.append("Interface after does not match the code "
                           f"(recorded {after_params}, actual "
                           f"{actual_params} — the record does not "
                           "describe the restructure)")
        if verdict is not None:
            low = verdict.lower()
            if low.startswith("unchanged"):
                if (before_params is not None
                        and actual_params != before_params):
                    missing.append("interface changed but claimed unchanged "
                                   f"(before {before_params}, actual "
                                   f"{actual_params} — the restructure "
                                   "silently changed the public interface "
                                   "while the report says it did not)")
            elif low.startswith("justified:"):
                reason = verdict[len("justified:"):].strip()
                if not reason:
                    missing.append("interface change justified without a reason "
                                   "(a 'justified:' verdict with nothing "
                                   "after it is not a justification)")
            elif low.startswith("justified"):
                missing.append("interface change justified without a reason "
                               "(want 'justified: <reason>', not a bare "
                               "'justified')")
            else:
                missing.append("Interface verdict is neither 'unchanged' "
                               "nor 'justified: <reason>'")

    return missing


def main(argv):
    if len(argv) != 3:
        print("usage: check-restructure-interface.py <state-file> <source-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1], argv[2])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("interface snapshot before the restructure, after-record "
          "matching the code, and a verdict the code bears out")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
