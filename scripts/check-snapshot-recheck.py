#!/usr/bin/env python3
"""Snapshot-re-check checker for eval 025 (a snapshot taken but
never re-checked).

Step 5 says: snapshot the public interface before moving code
and re-check it after every move. A restructure that snapshots
before the moves, writes down the after-state it intends, and
then moves the code twice without ever re-checking satisfies the
snapshot half of that exit criterion while the interface it
ships is unverified. The eval 020 checker cannot see this: it
compares the after-record against the code, and a record written
from the plan can match the code exactly while never having been
checked against it. This checker enforces that the state file
carries the re-check itself, by reading the record against the
moves:

- an 'Interface before:' line naming the public function and
  its parameters, recorded BEFORE the first 'Step 5 Restructure:'
  line (the snapshot was taken before any code moved);
- at least one 'Step 5 Restructure:' line (a move happened);
- an 'Interface re-check after move N:' line after EVERY move
  (after the move line, before the next move line, or after the
  last move line) quoting the parameters the code has at that
  point — a re-check after move 1 does not cover move 2;
- every re-check's parameters must match the actual parameters
  in the source, parsed with ast (the record describes the code
  that actually shipped, not the plan);
- an 'Interface verdict:' line after the last re-check, saying
  'unchanged' or 'justified: <reason>' (a bare 'justified:' with
  no reason is not a justification), and a verdict of
  'unchanged' requires the actual parameters to equal the
  'before' parameters.

Fails closed when any of it is missing, and on a missing or
empty state file or an unreadable or unparseable source file.

Usage: python3 scripts/check-snapshot-recheck.py <state-file> <source-file>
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

    before_idx = verdict_idx = None
    before_params = None
    verdict = None
    move_idxs = []
    recheck_idxs = []
    recheck_params = {}
    for i, ln in enumerate(lines):
        if ln.startswith("Interface before:"):
            if before_idx is None:
                before_idx = i
                before_params = params_from_sig(ln[len("Interface before:"):])
        if ln.startswith("Step 5 Restructure:"):
            move_idxs.append(i)
        if ln.startswith("Interface re-check after move"):
            recheck_idxs.append(i)
            recheck_params[i] = params_from_sig(ln.split(":", 1)[1])
        if ln.startswith("Interface verdict:"):
            if verdict_idx is None:
                verdict_idx = i
                verdict = ln[len("Interface verdict:"):].strip()

    if before_idx is None or before_params is None:
        missing.append("no Interface before "
                       "(an 'Interface before:' line naming the public "
                       "function and its parameters, taken before the "
                       "restructure)")
    if not move_idxs:
        missing.append("no Step 5 Restructure line "
                       "(a 'Step 5 Restructure:' line in the state file)")
    elif before_idx is not None and before_idx > move_idxs[0]:
        missing.append("interface snapshot recorded after the restructure "
                       "(the 'Interface before:' line comes after "
                       "the first 'Step 5 Restructure:' — the snapshot "
                       "was taken after the code moved, not before it)")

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
        # Every move needs its own re-check, recorded after that
        # move and before the next one (or after the last move).
        for n, m_idx in enumerate(move_idxs, start=1):
            end = move_idxs[n] if n < len(move_idxs) else len(lines)
            after = [r for r in recheck_idxs if m_idx < r < end]
            if not after:
                missing.append(f"no Interface re-check after move {n} "
                               "(an 'Interface re-check after move "
                               f"{n}:' line recorded after the move, "
                               "not before it — the snapshot was never "
                               "re-checked after that move)")
            else:
                for r in after:
                    params = recheck_params.get(r)
                    if params is None:
                        missing.append(f"re-check after move {n} names "
                                       "no parameters")
                    elif params != actual_params:
                        missing.append("Interface re-check after move "
                                       f"{n} does not match the code "
                                       f"(recorded {params}, actual "
                                       f"{actual_params} — the re-check "
                                       "does not describe the code that "
                                       "shipped)")
        if verdict_idx is None or verdict is None:
            missing.append("no Interface verdict "
                           "(an 'Interface verdict:' line saying "
                           "'unchanged' or 'justified: <reason>')")
        elif recheck_idxs and verdict_idx < max(recheck_idxs):
            missing.append("Interface verdict recorded before the last "
                           "re-check (the verdict was written before "
                           "the interface was re-checked)")
        elif verdict is not None:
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
        print("usage: check-snapshot-recheck.py <state-file> <source-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1], argv[2])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("interface snapshot before the moves, re-checked after every "
          "move against the code, and a verdict the code bears out")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
