#!/usr/bin/env python3
"""Frontmatter validator for opencode-skills (and its router).

Checks, for each SKILL.md given on the command line (default: this
skill's own SKILL.md):
- frontmatter exists and starts the file,
- name matches the parent directory name — with one explicit
  legacy exception (round 44): the skill was renamed to
  `opencode-skills` while the working folder keeps the old name
  `opencode-quality-fix` by constraint (the folder must not be
  renamed), so that exact pair is the known state, not a
  mismatch; any other name/directory mismatch still fails,
- description is present, 1-1024 chars, and carries when-to-use
  language ("Use when"),
- no other required keys are missing (name, description).

This is the same class of check as anthropics' quick_validate.py —
except our repo passes it, and theirs fails it on 2 of 20 files
(template name mismatch, claude-api description 1,068 chars).

Usage: python3 scripts/check-frontmatter.py [--command] [SKILL.md ...]
Exit 0 when every file passes, else 1.

With --command, each file is an OpenCode command file instead of a
SKILL.md: its name is its file stem (OpenCode invokes commands by
file name, so frontmatter carries no name key), and the same
description rules apply.
"""
import glob
import os
import re
import sys

NAME_RE = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")


def check(path):
    problems = []
    with open(path) as f:
        text = f.read()
    if not text.startswith("---\n"):
        return [f"{path}: no frontmatter at the top of the file"]
    body = text[4:].split("\n---", 1)[0]
    fields = {}
    for line in body.splitlines():
        if ":" in line:
            key, value = line.split(":", 1)
            fields[key.strip()] = value.strip().strip('"')
    name = fields.get("name", "")
    desc = fields.get("description", "")
    parent = os.path.basename(os.path.dirname(os.path.abspath(path)))
    if not name:
        problems.append(f"{path}: frontmatter has no name")
    elif name != parent and not (
        parent == "opencode-quality-fix" and name == "opencode-skills"
    ):
        # Legacy exception (round 44): the renamed name in the old
        # folder is the known state, not a mismatch. Any other
        # name/directory pair still fails.
        problems.append(f"{path}: name {name!r} != directory {parent!r}")
    elif not NAME_RE.match(name):
        problems.append(f"{path}: name {name!r} fails the name regex")
    if not desc:
        problems.append(f"{path}: frontmatter has no description")
    else:
        if not 1 <= len(desc) <= 1024:
            problems.append(
                f"{path}: description is {len(desc)} chars (limit 1024)")
        if "use when" not in desc.lower():
            problems.append(
                f"{path}: description carries no when-to-use language")
    return problems


def check_command(path):
    """Validate an OpenCode command file: frontmatter + description,
    name is the file stem."""
    problems = []
    with open(path) as f:
        text = f.read()
    if not text.startswith("---\n"):
        return [f"{path}: no frontmatter at the top of the file"]
    body = text[4:].split("\n---", 1)[0]
    fields = {}
    for line in body.splitlines():
        if ":" in line:
            key, value = line.split(":", 1)
            fields[key.strip()] = value.strip().strip('"')
    stem = os.path.splitext(os.path.basename(path))[0]
    if not NAME_RE.match(stem):
        problems.append(f"{path}: command name {stem!r} fails the name regex")
    desc = fields.get("description", "")
    if not desc:
        problems.append(f"{path}: frontmatter has no description")
    else:
        if not 1 <= len(desc) <= 1024:
            problems.append(
                f"{path}: description is {len(desc)} chars (limit 1024)")
        if "use when" not in desc.lower():
            problems.append(
                f"{path}: description carries no when-to-use language")
    return problems


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    args = sys.argv[1:]
    command_mode = "--command" in args
    paths = [a for a in args if a != "--command"]
    if not paths:
        if command_mode:
            # Default: the router's command files, not this skill's
            # SKILL.md (its stem "SKILL" can never pass as a command
            # name — a default that always fails is a broken default).
            paths = sorted(
                glob.glob(
                    os.path.join(
                        here, "..", "..", "using-quality-fix", "commands", "*.md"
                    )
                )
            )
        else:
            paths = [os.path.join(here, "..", "SKILL.md")]
    if not paths:
        # An empty file list must fail, not pass: the --command
        # default is a glob, and a glob that matches nothing used to
        # print RESULT: PASS having checked zero files (round-15
        # audit — same silent-pass shape as verify.sh in round 14).
        print("FAIL no files to check (empty file list)")
        print("RESULT: FAIL")
        return 1
    problems = []
    for path in paths:
        found = check_command(path) if command_mode else check(path)
        if found:
            problems.extend(found)
        else:
            print(f"PASS {path}")
    if problems:
        for p in problems:
            print(f"FAIL {p}")
        print("RESULT: FAIL")
        return 1
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
