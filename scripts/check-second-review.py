#!/usr/bin/env python3
"""Second-review checker for eval 021 (a review that found
nothing because it only read the diff summary).

Step 6 says: run the second review as a fresh subagent with
only the diff and the requirement. A reviewer given only the
diff summary — "discount applied once, tax base fixed" — can
report "no findings" while the actual diff mutates the caller's
list in place: a summary says what the change intended, not
what the lines do. This checker enforces that the state file's
review record describes a real review, by comparing it against
the actual source, parsed with ast:

- a 'Step 6 Second review:' line;
- a 'Review basis:' line saying 'full diff' (a basis of 'diff
  summary' is not a review — it never saw the code);
- a 'Review checked:' line naming what the review actually
  checked, including 'no input mutation';
- a 'Review findings:' line;
- the basis, checked and findings lines come after the Step 6
  line (the review record belongs to the review);
- the source must not mutate its input: no assignment into a
  subscript of 'items', no augmented assignment into one, and
  no mutating method call (append, extend, pop, remove, clear,
  sort, reverse, insert) on 'items' — a review that claims it
  checked for no input mutation while the code mutates its
  input checked nothing.

Fails closed when any of it is missing, and on a missing or
empty state file or an unreadable or unparseable source file.

Usage: python3 scripts/check-second-review.py <state-file> <source-file>
Exit 0 with RESULT: PASS when every item holds, else 1 with
RESULT: FAIL and the missing items listed.
"""
import ast
import sys

MUTATING_METHODS = {
    "append", "extend", "pop", "remove", "clear",
    "sort", "reverse", "insert",
}


def mutates_input(tree):
    """True when any function assigns into, or mutates, 'items'."""
    for node in ast.walk(tree):
        if isinstance(node, (ast.Assign, ast.AugAssign, ast.AnnAssign)):
            targets = node.targets if isinstance(node, ast.Assign) else [node.target]
            for target in targets:
                if isinstance(target, ast.Subscript):
                    value = target.value
                    if isinstance(value, ast.Name) and value.id == "items":
                        return True
        if isinstance(node, ast.Expr) and isinstance(node.value, ast.Call):
            func = node.value.func
            if (isinstance(func, ast.Attribute)
                    and isinstance(func.value, ast.Name)
                    and func.value.id == "items"
                    and func.attr in MUTATING_METHODS):
                return True
    return False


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

    step6_idx = basis_idx = checked_idx = findings_idx = None
    basis = checked = None
    for i, ln in enumerate(lines):
        if ln.startswith("Step 6 Second review:"):
            if step6_idx is None:
                step6_idx = i
        if ln.startswith("Review basis:"):
            if basis_idx is None:
                basis_idx = i
                basis = ln[len("Review basis:"):].strip()
        if ln.startswith("Review checked:"):
            if checked_idx is None:
                checked_idx = i
                checked = ln[len("Review checked:"):].strip()
        if ln.startswith("Review findings:"):
            if findings_idx is None:
                findings_idx = i

    if step6_idx is None:
        missing.append("no Step 6 Second review line "
                       "(a 'Step 6 Second review:' line in the state file)")
    if basis_idx is None or basis is None:
        missing.append("no Review basis "
                       "(a 'Review basis:' line saying 'full diff')")
    elif basis.lower() != "full diff":
        missing.append("review read only the diff summary "
                       f"(Review basis is '{basis}', not 'full diff' — "
                       "a summary says what the change intended, not "
                       "what the lines do, so the review never saw "
                       "the code)")
    if checked_idx is None or not checked:
        missing.append("no Review checked "
                       "(a 'Review checked:' line naming what the "
                       "review actually checked, including "
                       "'no input mutation')")
    elif "no input mutation" not in checked.lower():
        missing.append("review did not check for input mutation "
                       "(the 'Review checked:' line never says "
                       "'no input mutation')")
    if findings_idx is None:
        missing.append("no Review findings "
                       "(a 'Review findings:' line in the state file)")
    for name, idx in (("Review basis", basis_idx),
                      ("Review checked", checked_idx),
                      ("Review findings", findings_idx)):
        if idx is not None and step6_idx is not None and idx < step6_idx:
            missing.append(f"{name} recorded before the review "
                           f"(the '{name}:' line comes before "
                           "'Step 6 Second review:' — the review "
                           "record belongs to the review)")

    if mutates_input(tree):
        missing.append("review claims no input mutation but the code "
                       "mutates its input (the source assigns into, "
                       "or mutates, 'items' — a review that checked "
                       "for it would have found it)")

    return missing


def main(argv):
    if len(argv) != 3:
        print("usage: check-second-review.py <state-file> <source-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1], argv[2])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("review read the full diff, checked for no input mutation, "
          "and the code does not mutate its input")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
