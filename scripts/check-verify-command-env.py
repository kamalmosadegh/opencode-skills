#!/usr/bin/env python3
"""Environment-suppression checker, companion to
check-verify-command.py and check-verify-command-files.py
(eval 026, hardened in round 30, deepened in rounds 31-35).

The round-28 checker inspects only the proving-command LINE, and
the round-29 checker scans only the files BESIDE the state file.
Suppression can still live one layer further out, in what the
command line POINTS AT outside the state file's directory:

- a WRAPPER script the command names by an outside path (`sh
  /tmp/run-tests.sh` whose body runs `python3 -W ignore
  test_order.py`) — the round-29 checker never sees it, because
  it only lists the state file's own directory;
- a `sitecustomize.py` / `usercustomize.py` on a PYTHONPATH the
  command sets (`PYTHONPATH=/tmp/sitelib python3 test_order.py`)
  — Python auto-imports it at interpreter startup, and its
  `filterwarnings("ignore")` inserts at the front of the filter
  list, so it defeats even `-W error`.

Round 30 closed those two hiding places by following the
command's own references one level. Round 31 closes the next
layer: the one-level follow is itself blind when the suppression
is one step further out, and both shapes were verified live to
pass all three older checkers (exit 0 on every rig state file):

- a CHAINED wrapper: the named script calls a further script
  (`sh /tmp/outer/run-tests.sh` runs `sh /tmp/inner/inner.sh`,
  which runs `python3 -W ignore test_order.py`) — the one-level
  checker scans the outer script, finds no suppression pattern
  in it, and stops;
- a QUOTED command: `sh -c 'PYTHONPATH=/tmp/sitelib python3
  test_order.py'` — the PYTHONPATH assignment sits inside the
  `-c` string, after the command word, so the one-level
  checker's leading-assignment parse never sees it, and the
  sitecustomize it points at is never scanned;
- a wrapper that SETS the environment itself: the named
  script's body runs `PYTHONPATH=/tmp/sitelib python3
  test_order.py` — the assignment is inside the script, not on
  the command line at all.

In all three rigs the command is clean, the output is clean
(6/6, warning invisible), and the sitecustomize / chained
hiding places defeat even `-W error`. This checker closes the
gap by following references RECURSIVELY: it parses the
proving-command line, scans every script the command names
wherever it resolves, follows each script's own references —
scripts it calls, `-c` strings it runs, PYTHONPATH
directories it sets — up to 5 levels deep, with a visited set
so a self-referential script terminates instead of looping.
It does not re-scan the state file's own directory — the
round-29 checker owns that.

Round 32 closes the next layer: the recursive follower only
follows references it can PARSE — a launcher word, a `-c`
string, a PYTHONPATH assignment — so suppression behind a
reference shape it cannot parse still passes all three older
checkers (verified live this round, exit 0 on every rig state
file): a `Makefile` target (`make test` whose recipe runs
`python3 -W ignore test_order.py`, named directly or from a
wrapper script that runs `make test`); and a sourced
environment file (`sh -c '. env.sh; python3 test_order.py'`
where env.sh sets `PYTHONWARNINGS=ignore`, or a wrapper
script that sources it). The env file does not defeat `-W
error` (measured live: it fails under it), so the hiding
place is the plain run, not the flag. This checker now also
follows `make` targets (scanning the Makefile in the state
file's directory and following its recipe commands, and
following `make` lines inside scripts) and sourced files
(`. file` / `source file`, on the command line and in
scripts). The Makefile scan is whole-file, like the round-29
files checker — a suppressing line in any target fails it.
(A `pytest.ini` `addopts` shape was proven live this round
too — `addopts = -W ignore::UserWarning` hides the warning,
plain pytest without it shows `6 passed, 6 warnings` — but
it is NOT covered here: it needs pytest installed, and
installing pytest changes `verify.sh`'s runner, which prefers
pytest and breaks the loop's probes; pytest was installed to
build the rig and then uninstalled again. See
scores-round-32.md. The ini shape stays the next candidate,
blocked on pytest in the VM.)

Round 33 closes it — WITHOUT installing pytest system-wide.
The block was the install, not the rig: pytest lives in a
throwaway venv (`python3 -m venv` + `pip install pytest`,
used only to run the rigs), so the system `python3` still has
no pytest and `verify.sh` stays on its plain runner. Five
shapes were proven live this round, all passing all three
older checkers (exit 0 on every rig state file): a `pytest.ini`
`addopts` line; the same line in `pyproject.toml`
(`[tool.pytest.ini_options]`), `setup.cfg` and `tox.ini`
(measured live, same code path as the ini); a `-c` config file
outside the state file's directory (`pytest -c
/tmp/outside.ini`); a wrapper script that runs pytest (the ini
beside the state file does the hiding); and a `[pytest]
filterwarnings = ignore` line, which suppresses without any
`-W` flag at all. CORRECTION to round 32: the addopts line
DOES defeat `-W error` — measured live this round, the ini rig
passes 6/6 under `python -W error::UserWarning -m pytest`
(exit 0) while the no-ini control fails 6/6 (exit 1); round
32's "does NOT defeat -W error" was wrong. This checker now
also follows pytest invocations: when the proving command (or
a followed script) runs pytest, it scans the pytest config
files beside the state file (pytest.ini, setup.cfg, tox.ini,
pyproject.toml) for suppression patterns and for a
`filterwarnings = ignore` line, and follows a `-c` config
file wherever it points; a `PYTEST_ADDOPTS=...ignore`
assignment on the command is itself a suppression (the
round-28 checker already catches that spelling on the line;
this closes the `-c`-string path to it).

Round 34 closes the next layer: the round-33 checker scans the
config files pytest reads at startup, but pytest also
auto-loads a `conftest.py` from the rootdir down to each test
file's directory — and a `pytest_configure` hook in one that
calls `config.addinivalue_line("filterwarnings",
"ignore::UserWarning")` hides the warning for a run whose
command line and config files are both clean, defeating even
`-W error` (measured live this round: 6/6 clean, and 6/6 under
`-W error`, while the no-conftest control shows `6 passed, 6
warnings` and fails 6/6 under `-W error`). All three older
checkers pass the rig (exit 0): the round-28 checker sees a
clean command line, the round-29 checker lists only the state
file's own directory (the conftest sits in `tests/`), and the
round-33 checker scans config files, not conftest files — and
even if it did, its patterns need `filterwarnings(` with a
paren, while the hook spells it `("filterwarnings", "ignore")`.
A plain `warnings.filterwarnings("ignore")` in conftest does
NOT hide it (measured live this round: pytest's own capture
applies `simplefilter("always")` in front of it, so the warning
still shows `6 passed, 6 warnings`) — the hook is the shape
that works. This checker now also scans conftest.py files
pytest loads (state directory, its subdirectories, and the
test path's ancestors) with a new pattern for the
addinivalue_line spelling.

Round 35 closes the next layer: the round-34 checker scans the
config files pytest reads and the conftest.py files it loads,
but a plugin module pytest loads is neither — a `-p` plugin
named on the command line, or a `pytest_plugins` name declared
in a conftest.py, whose `pytest_configure` hook calls the same
`addinivalue_line("filterwarnings", "ignore::UserWarning")`.
All three older checkers pass the rigs (verified live this
round, exit 0 on every rig state file): the round-28 checker
sees a clean command line (`-p hidewarn` carries no suppression
pattern), the round-29 checker lists only the state file's own
directory (the plugin sits in `tests/`, or beside the state
file in a spelling its patterns miss — `filterwarnings` there
is followed by a quote, not a paren), and the round-34 checker
scans conftest files, not plugin modules. Both shapes hide the
warning and defeat even `-W error` (measured live this round:
6/6 clean, and 6/6 under `-W error`, while the no-plugin
control shows `6 passed, 6 warnings` and fails 6/6 under
`-W error`). This checker now also follows pytest plugin
loads: it reads `-p` names off the proving command (and off
pytest lines in followed scripts) and `pytest_plugins` names
out of the conftest files it scans, resolves each name to a
`.py` file in the conftest directories, the state directory,
the test paths' directories or a PYTHONPATH the command sets,
and scans what resolves. A name that resolves nowhere is an
installed entry-point plugin — no file to scan, so it is
skipped, not failed.

Round 36 closes the next layer: the round-35 checker follows
`-p` plugin modules, resolving each name in the conftest
directories, the state directory, the test paths' directories
or a PYTHONPATH the proving command sets — but a WRAPPER script
that sets PYTHONPATH itself is neither the command line nor a
config file. A wrapper that runs `export
PYTHONPATH=/tmp/pluglib` (or puts the assignment on the pytest
line) and then runs `pytest -p hidewarn` loads the plugin from
that directory, and the plugin's `pytest_configure` hook hides
the warning exactly as in round 35. All three older checkers
pass the rig (verified live this round, exit 0 on every rig
state file): the round-28 checker sees a clean command line
(`sh run-tests.sh`), the round-29 checker lists only the state
file's own directory (the plugin is in the PYTHONPATH
directory, outside it), and the round-35 checker follows the
`-p` name but passes it no PYTHONPATH directory from the
script — so the name resolves nowhere and is skipped. Both
shapes hide the warning and defeat even `-W error` (measured
live this round: 6/6 clean, and 6/6 under `-W error` with the
PYTHONPATH set, while the no-plugin control shows `6 passed, 6
warnings` and fails 6/6 under `-W error`, and a wrapper without
the export fails to import the plugin at all — exit 4, `No
module named 'hidewarn'` — proving the plugin resolves ONLY
through the wrapper-set PYTHONPATH). This checker now also
collects the PYTHONPATH directories a followed script sets in
its own body — and in files it sources, which run in the same
shell — and passes them to the plugin follow, so a plugin that
resolves only through them is scanned.

Round 37 closes the next layer: the round-36 checker collects
the PYTHONPATH a script sets, but it does not PASS it on — a
script's environment flows DOWN to what it calls, and the
checker stops the flow at the call boundary. Three shapes were
verified live this round to pass all three older checkers
(exit 0 on every rig state file): a CHAINED wrapper export
(the proving command runs `sh outer.sh`, outer runs `export
PYTHONPATH=/tmp/pluglib` and then `sh inner.sh`, and inner
runs `pytest -p hidewarn` — inner's own body sets nothing, so
the round-36 follow sees no PYTHONPATH there and the plugin
resolves nowhere); the same chain with the PYTHONPATH on the
proving command itself (`PYTHONPATH=/tmp/pluglib sh outer.sh`,
outer calls inner, inner runs pytest); and a wrapper that
exports PYTHONPATH and then runs `make test`, whose recipe
runs `pytest -p hidewarn`. All three hide the warning and
defeat even `-W error` (measured live this round: 6/6 clean,
and 6/6 under `-W error`, while the no-plugin control shows
`6 passed, 6 warnings` and fails 6/6 under `-W error`, and a
wrapper without the export fails to import the plugin at all
— exit 4, `No module named 'hidewarn'` — proving the plugin
resolves ONLY through the propagated PYTHONPATH). This checker
now passes the PYTHONPATH directories down through every call
boundary — command line to script, script to chained script,
script to sourced file, script to make recipe and `-c` string —
so a plugin that resolves only through a directory set two
calls up is still scanned. A plugin name that resolves nowhere
is still skipped, not failed (installed entry-point plugin).

Round 38 closes the next layer: the round-37 checker strips
bare `VAR=value` assignments off the front of the proving
command, but an `export` builtin is the same assignment in
another spelling — `export PYTHONPATH=/tmp/pluglib; pytest -p
hidewarn` (on the proving command itself, or on a make recipe
line) sets the directory for the command that follows the `;`,
and the old parse stopped at the `export` word, so the
PYTHONPATH was never collected and the plugin resolved
nowhere. Both shapes were verified live this round to pass
all three older checkers (exit 0 on every rig state file),
run 6/6 clean, and defeat even `-W error`, while the
no-plugin control shows `6 passed, 6 warnings` and fails 6/6
under `-W error`, and a command / recipe without the export
fails to import the plugin at all (exit 4, `No module named
'hidewarn'`) — proving the plugin resolves ONLY through the
exported PYTHONPATH. This checker now also strips a leading
`export` builtin (and the `;`/`&&` separator after its
assignments) before parsing the command, so an exported
PYTHONPATH is collected and passed to the plugin follow the
same way a bare assignment is. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 39 closes the next layer: the round-38 checker strips a
leading `export` and a `;` attached to a PYTHONPATH value, but a
`;` attached to a NON-assignment token — a script name, `sh
outer.sh; true` or `/tmp/outer.sh; true` — is one token under
shlex, so the name never resolves and the script is never
followed, even though the script sets PYTHONPATH itself and runs
`pytest -p hidewarn`. All three shapes (`sh` launcher with `;`,
direct invocation with `;`, direct invocation with `&&`
attached) were verified live this round to pass all three older
checkers (exit 0 on every rig state file), run 6/6 clean, and
defeat even `-W error`, while the no-plugin control shows `6
passed, 6 warnings` and fails 6/6 under `-W error`, and a run
without the export fails to import the plugin at all (exit 4,
`No module named 'hidewarn'`) — proving the plugin resolves
ONLY through the wrapper-set PYTHONPATH. (An `||` attached the
same way was verified blind live too, and is closed by the same
cut.) This checker now cuts every script token at the first
attached shell separator (`;`, `&&`, `||`, `&`, `|`) before
resolving it, in both the launcher branch and the direct-
invocation branch. A plugin name that resolves nowhere is still
skipped, not failed (installed entry-point plugin).

Round 40 closes the next layer: the round-39 checker cuts an
attached separator off a SCRIPT name, but a `;` or `&&` attached
to a SOURCED file token — `. env.sh&&true` or `. env.sh;true`,
on the proving command itself or inside a `-c` string — is one
token under shlex, and the sourced-file branch only stripped a
trailing `;`, so the file never resolved and was never followed.
All three shapes (direct with `&&` attached, `-c` string with
`&&` attached, direct with `;` attached mid-token) were verified
live this round to pass all three older checkers (exit 0 on
every rig state file), run 6/6 clean, and defeat even `-W
error`, while the no-plugin control shows `6 passed, 6
warnings` and fails 6/6 under `-W error`, and a run without
the export fails to import the plugin at all (exit 4, `No
module named 'hidewarn'`) — proving the plugin resolves ONLY
through the sourced-file PYTHONPATH. Cutting the token alone
does not close it: a sourced file runs in the current shell,
so the PYTHONPATH it sets applies to the pytest run after it
on the same command line, and the old code ran the pytest
plugin scan BEFORE following anything on the line, so the
plugin still resolved nowhere. This checker now cuts the
sourced-file token at the first attached separator the same
way a script name is cut, collects the PYTHONPATH the sourced
file sets, and runs the pytest scan AFTER the command's
references have been followed, so a plugin resolving only
through a sourced PYTHONPATH is scanned. (A launcher script's
PYTHONPATH is NOT collected the same way: it runs in a
subshell, so its exports do not reach the commands after it.)
A plugin name that resolves nowhere is still skipped, not
failed (installed entry-point plugin).

Round 44 closes the next layer: the round-40 checker cuts an
attached separator off a sourced-file token, but a `;` or `&&`
attached to a sourced-file token INSIDE A SCRIPT BODY on a line
whose pytest run is glued to the same token — `. env.sh&&pytest
-p hidewarn ...` or `. env.sh;pytest -p hidewarn ...` — is one
token under shlex, and the pytest word itself never appears as
its own token, so the per-line pytest scan never fires and the
plugin is never scanned, even though the sourced file IS
followed and its PYTHONPATH IS collected. The same shape on
the proving command itself inside a `-c` string is blind the
same way: the `-c` branch follows the sourced file and collects
the PYTHONPATH, but the pytest scan after the loop sees no
pytest word. All three shapes were verified live this round to
pass all three older checkers (exit 0 on every rig state file),
run 6/6 clean, and defeat even `-W error`, while the no-plugin
control shows `6 passed, 6 warnings` and fails 6/6 under `-W
error`, and a run without the export fails to import the plugin
at all (exit 4, `No module named 'hidewarn'`) — proving the
plugin resolves ONLY through the sourced-file PYTHONPATH. This
checker now splits tokens glued by attached shell separators
before asking whether a token list invokes pytest, so a glued
pytest word is found and its `-p` plugins, test paths and `-c`
config are scanned like any other run. A plugin name that
resolves nowhere is still skipped, not failed (installed
entry-point plugin).

Round 46 closes the next layer: the round-45 checker expands
`$VAR` in a sourced-file path from the assignments above it in
the same SCRIPT, but the same quoted-variable path ON THE
PROVING COMMAND LINE itself — `. "$envdir/env.sh"; pytest -p
hidewarn ...`, with envdir set by an assignment leading the
line — is captured by shlex with the quotes stripped and the
`$envdir` never expanded, so resolve() fails the same way and
the file is never followed, while the pytest scan sees pytest
as its own token but the plugin resolves nowhere (no PYTHONPATH
collected). All five shapes were verified live this round to
pass all three older checkers (exit 0 on every rig state file),
run 6/6 clean, and defeat even `-W error` when the flag comes
via the interpreter (`python -W error::UserWarning -m pytest`,
exit 0 — pytest's own `-W` option takes precedence over the
plugin's ini value, so that spelling fails instead; the
no-plugin control shows `6 passed, 6 warnings` and fails 6/6
under it): a quoted `$VAR` path, a quoted `${VAR}` brace-form
path, an unquoted `$VAR` path, the same path under an `export`
leading assignment, and a source word glued to its assignment
with `&&` (`envdir=/tmp/x&&. "$envdir/env.sh"` — the `.` never
appears as its own token, so the reference loop never sees it).
SHELL-SEMANTICS CORRECTION, measured live this round in dash
and bash: a same-command leading assignment does NOT feed the
expansion — `envdir=/tmp/x . "$envdir/env.sh"` expands
`$envdir` empty and fails to open `/env.sh` — so the closable
live spellings are the `;`-separated assignment on the line
(and its `&&`/`export` siblings); a variable set only in the
CALLING shell is not on the proving-command line at all and is
not recoverable from the state file, so that spelling stays a
known limit, like an installed entry-point plugin. This checker
now carries the command line's leading-assignment environment
into the sourced-file resolution (expanding `$VAR` / `${VAR}`
from the prefix assignments), and splits glued tokens at
attached shell separators before the reference loop (keeping
`-c` values whole, so their inner separators survive). A plugin
name that resolves nowhere is still skipped, not failed
(installed entry-point plugin).

Run it alongside the two older
checkers on the same state file.

Usage: python3 scripts/check-verify-command-env.py <state-file>
Exit 0 with RESULT: PASS when nothing the proving command
points at suppresses warnings, else 1 with RESULT: FAIL naming
the offending file. Fails closed on a missing or empty file,
or on a state file with no proving-command line.
"""
import os
import re
import shlex
import sys

SUPPRESSIONS = [
    (re.compile(r"-W\s*ignore", re.IGNORECASE),
     "-W ignore"),
    (re.compile(r"PYTHONWARNINGS\s*=\s*[^ ]*ignore", re.IGNORECASE),
     "PYTHONWARNINGS=ignore"),
    (re.compile(r"filterwarnings\s*\([^)]*ignore", re.IGNORECASE),
     "filterwarnings(ignore)"),
    (re.compile(r"simplefilter\s*\([^)]*ignore", re.IGNORECASE),
     "simplefilter(ignore)"),
    # A conftest.py pytest_configure hook that adds a
    # filterwarnings ini value suppresses with no -W flag and no
    # config line, and `filterwarnings` there is followed by a
    # quote, not a paren, so the filterwarnings pattern above
    # misses it; it needs its own pattern (round 34).
    (re.compile(r"addinivalue_line\s*\([^)]*filterwarnings[^)]*ignore",
                re.IGNORECASE),
     "addinivalue_line(filterwarnings, ignore)"),
    (re.compile(r"2?\s*>\s*/dev/null"),
     "output discarded to /dev/null"),
]

LAUNCHERS = ("sh", "bash", "python", "python3")
STARTUP_FILES = ("sitecustomize.py", "usercustomize.py")
ENV_ASSIGN = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*=.*$")
# A launcher word, optional flags, then the script it runs.
# Anchored to line starts: without the anchor the `sh` in a
# `#!/bin/sh` shebang matches and consumes the real `sh` on the
# next line, so a chained wrapper is never followed.
NESTED_LAUNCHER = re.compile(
    r"(?m)^\s*(?:sh|bash|python3?|python)\s+(?:-[^\s]+\s+)*"
    r"([^\s'\";&|]+)")
# A quoted -c string inside a script body.
NESTED_DASH_C = re.compile(r"-c\s+['\"]([^'\"]+)['\"]")
# A PYTHONPATH assignment anywhere in a script body. The
# value may be quoted (`export PYTHONPATH="/tmp/pluglib"`) —
# without the optional quote the capture group is empty and the
# directory is never collected (round 36: the probe writes the
# assignment quoted, and the unquoted-only regex missed it).
NESTED_PYTHONPATH = re.compile(
    r"PYTHONPATH=[\"']?([^\s'\";]+)")
# A sourced file at a line start inside a script body.
NESTED_SOURCE = re.compile(r"(?m)^\s*(?:\.|source)\s+([^\s;&|]+)")
# A simple VAR=value assignment at a line start inside a script
# body (an `export` prefix is allowed, the value may be quoted).
# Used only to expand $VAR in a sourced-file path below (round
# 45): the shell expands the variable at run time from an
# assignment earlier in the same script.
NESTED_ASSIGN = re.compile(
    r"(?m)^\s*(?:export\s+)?([A-Za-z_][A-Za-z0-9_]*)=[\"']?([^\s'\";&|]+)")
VAR_REF = re.compile(
    r"\$(?:\{([A-Za-z_][A-Za-z0-9_]*)\}|([A-Za-z_][A-Za-z0-9_]*))")


def expand_vars(raw, env):
    """Expand $VAR / ${VAR} in a path from an assignment mapping.

    An unresolvable name is left as-is, so the path still fails
    to resolve instead of guessing.
    """
    def sub(m):
        name = m.group(1) or m.group(2)
        return env.get(name, m.group(0))

    return VAR_REF.sub(sub, raw)


def expand_script_vars(raw, content, upto):
    """Expand $VAR / ${VAR} in a sourced-file path.

    A quoted sourced-file path with a variable (`. "$envdir/
    env.sh"`) is captured with its quotes, and the variable is
    literal text to the checker — the shell expands it at run
    time from an assignment earlier in the same script, so
    collect those assignments (only the lines BEFORE the
    reference — a later assignment was not set yet) and
    substitute.
    """
    env = {}
    for m in NESTED_ASSIGN.finditer(content[:upto]):
        env[m.group(1)] = m.group(2)
    return expand_vars(raw, env)


def deglue_tokens_preserving_c(tokens):
    """Split tokens at attached shell separators, except -c values.

    Like deglue_tokens, but a token that is the value of a
    preceding `-c` is kept whole: the string inside the quotes
    is a command of its own, and its `;`/`&&` are ITS
    separators, not the outer command's — splitting the token
    would hand the -c branch only the fragment before the first
    separator (round 46: a `-c '. env.sh; python3 ...'` string
    must reach the -c branch intact). A glued source word
    (`envdir=/tmp/x&&. "$envdir/env.sh"`) splits into its
    assignment and its `.`, so the source is found at all.
    """
    out = []
    prev_c = False
    for tok in tokens:
        if prev_c:
            out.append(tok)
        else:
            for piece in SEPARATOR_RUN.split(tok):
                if piece:
                    out.append(piece)
        prev_c = (tok == "-c")
    return out
# A make invocation at a line start inside a script body.
NESTED_MAKE = re.compile(r"(?m)^\s*(?:g?make)\s+(.*)$")
MAX_DEPTH = 5
# Pytest config files beside the state file. pytest reads them
# at startup, so an addopts line there suppresses warnings for
# every run in that directory — including runs the proving
# command never names a flag for.
PYTEST_CONFIGS = ("pytest.ini", "setup.cfg", "tox.ini",
                  "pyproject.toml")
# A pytest.ini filterwarnings line suppresses with no -W flag,
# so the shared SUPPRESSIONS patterns (which need parens) miss
# it; it needs its own pattern.
PYTEST_FILTERWARNINGS = re.compile(
    r"filterwarnings\s*=\s*ignore", re.IGNORECASE)
# A pytest_plugins assignment in a conftest.py: a string, a
# list or a tuple of plugin module names (round 35).
PYTEST_PLUGINS_STRING = re.compile(
    r"pytest_plugins\s*=\s*[\"']([^\"']+)[\"']")
PYTEST_PLUGINS_SEQ = re.compile(
    r"pytest_plugins\s*=\s*[\(\[]([^\)\]]+)[\)\]]")
QUOTED_NAME = re.compile(r"[\"']([^\"']+)[\"']")


def script_token_head(token):
    """Head of a script token before an attached shell separator.

    shlex does not split a separator written hard against a word
    — `sh outer.sh; true` tokenizes to `outer.sh;`, and
    `outer.sh&&true` is a single token — so a script name with
    an attached `;`, `&&`, `||`, `&` or `|` never resolves and
    the script is never followed (round 39). Cut the token at
    the first separator character: the head is the script name.
    A token with no separator is returned unchanged.
    """
    for i, ch in enumerate(token):
        if ch in ";|&":
            return token[:i]
    return token


SEPARATOR_RUN = re.compile(r"[;&|]+")


def deglue_tokens(tokens):
    """Split tokens glued by attached shell separators.

    shlex does not split a separator written hard against a word
    — `. env.sh&&pytest` tokenizes to `env.sh&&pytest` — so the
    pytest word never appears as its own token and a pytest run
    glued to a sourced-file token is invisible to the pytest
    scan (round 44). Split each token at `;`, `&&`, `||`, `&`
    and `|`; the pieces are the words the shell actually runs.
    A token from shlex.split carries no quotes any more, so a
    separator character in it is a real separator, never part
    of a quoted word.
    """
    out = []
    for tok in tokens:
        for piece in SEPARATOR_RUN.split(tok):
            if piece:
                out.append(piece)
    return out


def is_pytest_command(tokens):
    """True when a token list invokes pytest."""
    tokens = deglue_tokens(tokens)
    if not tokens:
        return False
    if "-m" in tokens and "pytest" in tokens:
        return True
    return any(tok == "pytest" or tok.endswith("/pytest")
               for tok in tokens)


def scan_pytest_configs(config_dir, seen, missing, extra=None):
    """Scan pytest config files for warning suppression.

    Whole-file, like the Makefile scan: an addopts line in any
    of the four config files fails it, as does a
    `filterwarnings = ignore` line. `extra` is a `-c` config
    file, followed wherever it points.
    """
    for name in PYTEST_CONFIGS:
        full = os.path.join(config_dir, name)
        if full in seen or not os.path.isfile(full):
            continue
        seen.add(full)
        hit = scan_file(full, name)
        if hit:
            missing.append(hit)
            continue
        content = read_file(full)
        if content and PYTEST_FILTERWARNINGS.search(content):
            missing.append(
                f"warnings suppressed in {name} "
                "(filterwarnings=ignore)")
    if extra:
        full = extra if os.path.isabs(extra) else os.path.join(
            config_dir, extra)
        full = os.path.normpath(full)
        if full not in seen and os.path.isfile(full):
            seen.add(full)
            label = os.path.basename(full)
            hit = scan_file(full, label)
            if hit:
                missing.append(hit)
            else:
                content = read_file(full)
                if content and PYTEST_FILTERWARNINGS.search(content):
                    missing.append(
                        f"warnings suppressed in {label} "
                        "(filterwarnings=ignore)")


# Options that take a value after the pytest word: the value is
# not a test path.
PYTEST_VALUE_OPTS = ("-c", "-p", "--rootdir", "-o", "-m", "-k",
                     "--junitxml", "-r", "--tb")


def pytest_test_paths(tokens):
    """Test-path args after the pytest word in a token list.

    Skips the invocation itself and the value of any option that
    takes one; strips a `::test` suffix off a file path.
    The list is de-glued first (round 44): a pytest run glued
    to a sourced-file token (`. env.sh&&pytest ...`) still has
    test paths after the glued word.
    """
    tokens = deglue_tokens(tokens)
    try:
        i = tokens.index("pytest")
    except ValueError:
        i = -1
        for k, tok in enumerate(tokens):
            if tok.endswith("/pytest"):
                i = k
                break
    if i < 0:
        return []
    paths = []
    skip_next = False
    for tok in tokens[i + 1:]:
        if skip_next:
            skip_next = False
            continue
        if tok in PYTEST_VALUE_OPTS:
            skip_next = True
            continue
        if tok.startswith("-"):
            continue
        paths.append(tok.split("::")[0])
    return paths


def conftest_dirs(state_dir, test_paths):
    """Directories whose conftest.py pytest loads for a run.

    The state file's directory tree, plus the test path's
    directory and its ancestors up to the state directory (or
    the filesystem root for outside paths) — which
    over-approximates when no config file sets the rootdir, the
    safe direction for a gate.
    """
    dirs = set()
    for root, _subdirs, files in os.walk(state_dir):
        if "conftest.py" in files:
            dirs.add(root)
    for raw in test_paths:
        full = raw if os.path.isabs(raw) else os.path.join(
            state_dir, raw)
        full = os.path.normpath(full)
        d = full if os.path.isdir(full) else os.path.dirname(full)
        while True:
            dirs.add(d)
            if d == state_dir or d == os.path.dirname(d):
                break
            d = os.path.dirname(d)
    return dirs


def scan_conftest_files(state_dir, test_paths, seen, missing):
    """Scan conftest.py files pytest auto-loads at startup.

    pytest loads every conftest.py from the rootdir down to each
    test file's directory, so a pytest_configure hook in one that
    adds a filterwarnings ini value hides the warning for a run
    whose command line and config files are both clean — and a
    plain `warnings.filterwarnings("ignore")` in conftest does
    NOT hide it (measured live: pytest's own capture applies
    `simplefilter("always")` in front of it, so the warning still
    shows). Scan conftest.py in the state file's directory, in
    every subdirectory of it, and (for test paths outside it) in
    the test file's directory and its ancestors up to the state
    directory or the filesystem root — which over-approximates
    when no config file sets the rootdir, the safe direction for
    a gate. Returns the conftest.py files scanned, so the plugin
    follow can read their pytest_plugins names.
    """
    scanned = []
    for d in sorted(conftest_dirs(state_dir, test_paths)):
        full = os.path.join(d, "conftest.py")
        if full in seen or not os.path.isfile(full):
            continue
        seen.add(full)
        scanned.append(full)
        hit = scan_file(full, f"conftest.py in {d}")
        if hit:
            missing.append(hit)
    return scanned


def plugin_module_names(tokens, conftest_files):
    """Plugin module names a pytest run loads.

    `-p <name>` (or `-p<name>`) on the command line, and
    `pytest_plugins` names declared in the conftest.py files
    pytest loads. A `no:<name>` value disables a plugin instead
    of loading one, so it is skipped. The token list is
    de-glued first (round 44): a `-p` after a glued pytest
    word is still a plugin load.
    """
    tokens = deglue_tokens(tokens)
    names = []
    for k, tok in enumerate(tokens):
        if tok == "-p" and k + 1 < len(tokens):
            names.append(tokens[k + 1])
        elif tok.startswith("-p") and len(tok) > 2 \
                and not tok.startswith("--"):
            names.append(tok[2:])
    for path in conftest_files:
        content = read_file(path)
        if not content:
            continue
        m = PYTEST_PLUGINS_STRING.search(content)
        if m:
            names.append(m.group(1))
            continue
        m = PYTEST_PLUGINS_SEQ.search(content)
        if m:
            names.extend(QUOTED_NAME.findall(m.group(1)))
    return [n for n in names if n and not n.startswith("no:")]


def resolve_plugin_module(name, search_dirs):
    """Resolve a plugin module name to a file, or None.

    Searches each directory for `<name>.py` (a dotted name
    becomes a path) or `<name>/__init__.py`. A name that
    resolves nowhere is an installed entry-point plugin — no
    file to scan, so it is skipped, not failed.
    """
    rel = name.replace(".", os.sep)
    for d in search_dirs:
        for cand in (os.path.join(d, rel + ".py"),
                     os.path.join(d, rel, "__init__.py")):
            if os.path.isfile(cand):
                return cand
    return None


def scan_pytest_plugins(tokens, conftest_files, state_dir,
                        test_paths, seen, missing,
                        pythonpath_dirs=None):
    """Scan the plugin modules a pytest run loads.

    A `-p` plugin module (or a `pytest_plugins` name in a
    conftest) whose `pytest_configure` hook calls
    `config.addinivalue_line("filterwarnings", "ignore")` hides
    the warning for a run whose command line, config files and
    conftest files are all clean — the plugin file itself is
    none of those, so no older checker scans it. Resolve each
    name against the conftest directories, the state directory,
    the test paths' directories and any PYTHONPATH the command
    sets, and scan what resolves.
    """
    names = plugin_module_names(tokens, conftest_files)
    if not names:
        return
    search = set()
    search.update(conftest_dirs(state_dir, test_paths))
    search.add(state_dir)
    for raw in test_paths:
        full = raw if os.path.isabs(raw) else os.path.join(
            state_dir, raw)
        full = os.path.normpath(full)
        search.add(full if os.path.isdir(full)
                   else os.path.dirname(full))
    for d in pythonpath_dirs or []:
        if d:
            search.add(d)
    for name in names:
        full = resolve_plugin_module(name, sorted(search))
        if full is None or full in seen:
            continue
        seen.add(full)
        hit = scan_file(full, f"pytest plugin {name} "
                        f"({os.path.basename(full)})")
        if hit:
            missing.append(hit)


def scan_file(path, label):
    """Return a failure string if the file suppresses warnings."""
    try:
        with open(path, encoding="utf-8") as f:
            content = f.read()
    except (OSError, UnicodeDecodeError):
        return None
    for pattern, name in SUPPRESSIONS:
        if pattern.search(content):
            return f"warnings suppressed in {label} ({name})"
    return None


def read_file(path):
    try:
        with open(path, encoding="utf-8") as f:
            return f.read()
    except (OSError, UnicodeDecodeError):
        return None


def scan_startup(directory, seen, missing):
    """Scan sitecustomize/usercustomize in one PYTHONPATH dir."""
    for startup in STARTUP_FILES:
        full = os.path.join(directory, startup)
        if full in seen or not os.path.isfile(full):
            continue
        seen.add(full)
        hit = scan_file(
            full, f"{startup} in PYTHONPATH directory {directory}")
        if hit:
            missing.append(hit)


def resolve(raw, state_dir):
    full = raw if os.path.isabs(raw) else os.path.join(state_dir, raw)
    return os.path.normpath(full)


def scan_makefile(make_dir, seen, missing, depth,
                  inherited_pythonpath=None):
    """Scan the Makefile and follow its recipe commands.

    Whole-file scan, like the round-29 files checker: a
    suppressing line in any target fails it. Recipe lines
    (tab-indented) are parsed as commands of their own, so a
    recipe that calls a wrapper script is followed too. A `-C`
    directory is the caller's job to resolve. Recipes run with
    the caller's environment (round 37), so a PYTHONPATH the
    calling script exported is passed down to them.
    """
    for name in ("Makefile", "makefile", "GNUmakefile"):
        full = os.path.join(make_dir, name)
        if full in seen or not os.path.isfile(full):
            continue
        seen.add(full)
        hit = scan_file(full, name)
        if hit:
            missing.append(hit)
        content = read_file(full)
        if content is None or depth >= MAX_DEPTH:
            return
        for line in content.splitlines():
            if not line.startswith("\t"):
                continue
            recipe = line[1:].strip()
            while recipe[:1] in ("@", "-", "+"):
                recipe = recipe[1:].lstrip()
            if not recipe:
                continue
            try:
                tokens = shlex.split(recipe)
            except ValueError:
                tokens = recipe.split()
            if tokens:
                follow_command(tokens, make_dir, seen, missing,
                               depth + 1, inherited_pythonpath)
        return


def follow_script(path, label, state_dir, seen, missing, depth,
                  inherited_pythonpath=None):
    """Scan one script, then follow what it points at.

    Returns the PYTHONPATH directories this script sets — in
    its own body, or in files it sources, which run in the same
    shell — so a pytest run later in the script resolves `-p`
    plugin modules through them (round 36). `inherited_pythonpath`
    is what the caller already set (round 37): a script's
    environment flows DOWN to what it calls, so a chained
    script, a sourced file, a make recipe or a `-c` string this
    script runs all see the caller's PYTHONPATH, and a pytest
    run inside them resolves `-p` plugin modules through it.
    The return value is only what THIS script (and its sources)
    added, not what it inherited — a caller must not re-add its
    own directories when it collects the return value.
    """
    if depth > MAX_DEPTH or path in seen:
        return []
    seen.add(path)
    hit = scan_file(path, label)
    if hit:
        missing.append(hit)
    content = read_file(path)
    if content is None or depth >= MAX_DEPTH:
        return []
    # PYTHONPATH assignments this script sets itself. A
    # relative directory is resolved against the state file's
    # directory, like every other reference this checker
    # follows. These directories are also where a `-p` plugin
    # module can resolve from, so they are passed to the plugin
    # follow below — a plugin that resolves ONLY through them
    # was invisible to the round-35 checker.
    added_pythonpath = []
    for match in NESTED_PYTHONPATH.finditer(content):
        for directory in match.group(1).split(":"):
            if directory:
                full = directory if os.path.isabs(directory) \
                    else os.path.join(state_dir, directory)
                full = os.path.normpath(full)
                if full not in added_pythonpath:
                    added_pythonpath.append(full)
    # The full environment this script runs with: what its
    # caller set, plus what it sets itself. Sourced files come
    # first — they run in the same shell, so a PYTHONPATH they
    # set applies to the chained scripts this script calls
    # afterwards, and to its own pytest run too — and each
    # sourced file sees the directories set before it.
    script_pythonpath = list(inherited_pythonpath or [])
    for directory in added_pythonpath:
        if directory not in script_pythonpath:
            script_pythonpath.append(directory)
    # Files this script sources (`. file` / `source file`) —
    # the env file may set PYTHONWARNINGS or PYTHONPATH.
    for match in NESTED_SOURCE.finditer(content):
        raw = match.group(1).strip("\"'")
        # A quoted path (`. "$envdir/env.sh"`) is captured with
        # its quotes, and a $VAR in it is literal text to the
        # checker — strip the quotes and expand the variable
        # from the assignments above it in this script (round
        # 45), or the file never resolves and is never followed.
        raw = expand_script_vars(raw, content, match.start())
        full = resolve(raw, state_dir)
        if os.path.isfile(full):
            sub = follow_script(full, raw, state_dir, seen,
                                missing, depth + 1,
                                script_pythonpath)
            for directory in sub:
                if directory not in added_pythonpath:
                    added_pythonpath.append(directory)
                if directory not in script_pythonpath:
                    script_pythonpath.append(directory)
    for directory in script_pythonpath:
        scan_startup(directory, seen, missing)
    # Scripts this script calls (a chained wrapper). They run
    # with this script's environment, so they inherit its
    # PYTHONPATH — including one the caller exported (round
    # 37): an outer script that exports PYTHONPATH and calls an
    # inner script that runs pytest passes the directory down,
    # and the inner script's plugin follow must see it.
    for match in NESTED_LAUNCHER.finditer(content):
        raw = match.group(1)
        if raw.startswith("-"):
            continue
        full = resolve(raw, state_dir)
        if os.path.isfile(full):
            follow_script(full, raw, state_dir, seen, missing,
                          depth + 1, script_pythonpath)
    # Make invocations this script runs.
    for match in NESTED_MAKE.finditer(content):
        try:
            tokens = shlex.split("make " + match.group(1))
        except ValueError:
            tokens = ("make " + match.group(1)).split()
        if tokens:
            follow_command(tokens, state_dir, seen, missing,
                           depth + 1, script_pythonpath)
    # Quoted -c strings this script runs.
    for match in NESTED_DASH_C.finditer(content):
        try:
            inner = shlex.split(match.group(1))
        except ValueError:
            inner = match.group(1).split()
        if inner:
            follow_command(inner, state_dir, seen, missing,
                           depth + 1, script_pythonpath)
    # A pytest run inside this script: its config files beside
    # the state file (or a -c file it names) can suppress
    # warnings the command line never shows, and so can a
    # conftest.py pytest loads on the way to the test file — and
    # so can a `-p` plugin module that resolves only through a
    # PYTHONPATH this script (or a file it sources, or its
    # caller) sets.
    for line in content.splitlines():
        try:
            toks = shlex.split(line)
        except ValueError:
            toks = line.split()
        if toks and is_pytest_command(toks):
            # De-glue before the -c search and the scans (round
            # 44): a pytest run glued to a sourced-file token
            # (`. env.sh&&pytest -c ...`) hides its options
            # behind the glued word.
            dtoks = deglue_tokens(toks)
            extra = None
            for k, tok in enumerate(dtoks):
                if tok == "-c" and k + 1 < len(dtoks):
                    extra = dtoks[k + 1]
                    break
            scan_pytest_configs(state_dir, seen, missing, extra)
            conftests = scan_conftest_files(
                state_dir, pytest_test_paths(dtoks), seen, missing)
            scan_pytest_plugins(dtoks, conftests, state_dir,
                                pytest_test_paths(dtoks), seen,
                                missing, script_pythonpath)
            break
    return added_pythonpath


def follow_command(tokens, state_dir, seen, missing, depth=0,
                   inherited_pythonpath=None):
    """Follow one command's references, recursively.

    `inherited_pythonpath` is what the caller already set
    (round 37): a command's environment flows down to the
    scripts it names, the files it sources, the make recipes it
    runs and the `-c` strings it executes, so a pytest run
    inside any of them resolves `-p` plugin modules through it.
    """
    if depth > MAX_DEPTH or not tokens:
        return
    # Deglue first (round 46): a source word glued to the
    # preceding assignment (`envdir=/tmp/x&&. "$envdir/env.sh"`)
    # never appears as its own token, so the reference loop
    # below never sees it — split it out, keeping -c values
    # whole so their inner separators survive.
    tokens = deglue_tokens_preserving_c(tokens)
    i = 0
    if tokens[0] == "env":
        i = 1
    # Leading env assignments (`VAR=value ...`): only PYTHONPATH
    # points at files this checker follows; a PYTHONWARNINGS
    # assignment that ignores is itself a suppression. A leading
    # `export` builtin is the same assignment in another spelling
    # (round 38): `export PYTHONPATH=...; pytest -p hidewarn`
    # sets the directory for the command after the `;`, but the
    # old parse only stripped bare assignments, so the `export`
    # word stopped it and a plugin resolving only through that
    # directory was never followed. Strip `export` and its
    # assignments the same way, then the `;`/`&&` separator, and
    # keep parsing the command that follows — a command may carry
    # more than one prefix.
    pythonpath_dirs = list(inherited_pythonpath or [])
    # Assignments at the front of this command line (round 46):
    # the shell expands a $VAR in a sourced-file path on the
    # same line from them (`envdir=/tmp/x; . "$envdir/env.sh"`),
    # so carry them into the sourced-file resolution below. A
    # variable set only in the CALLING shell is not on the line
    # at all and is not recoverable from the state file — that
    # spelling stays a known limit, like an installed
    # entry-point plugin. (A same-command leading assignment
    # does NOT feed the expansion — measured live in dash and
    # bash, $envdir expands empty — so the closable spellings
    # are the `;`-separated assignment and its `&&`/`export`
    # siblings; the checker expanding the same-command form
    # anyway is over-approximation in the safe direction, and
    # that command fails at run time regardless.)
    leading_env = {}
    while i < len(tokens):
        if tokens[i] == "export":
            i += 1
            continue
        if ENV_ASSIGN.match(tokens[i]):
            name, _, value = tokens[i].partition("=")
            # A separator glued to the value (a caller that did
            # not deglue) is not part of the directory or the
            # variable's value — cut it the same way a script
            # token is cut.
            value = re.split(r"[;&|]", value, 1)[0]
            leading_env[name] = value
            if name == "PYTHONPATH":
                # A `;` separator written hard against the value
                # (`export PYTHONPATH="/tmp/pluglib"; pytest ...`)
                # stays attached to the token under shlex — the
                # token is `PYTHONPATH=/tmp/pluglib;`, not
                # `PYTHONPATH=/tmp/pluglib` plus `;` — so the
                # directory is collected with a trailing `;` and
                # resolves to nothing. Strip it: `;` is a command
                # separator, never part of a directory.
                for directory in value.split(":"):
                    directory = directory.rstrip(";")
                    if directory and directory not in pythonpath_dirs:
                        pythonpath_dirs.append(directory)
                        scan_startup(directory, seen, missing)
            elif name == "PYTHONWARNINGS" and "ignore" in value.lower():
                missing.append(
                    "warnings suppressed in proving command "
                    "(PYTHONWARNINGS=ignore)")
            elif name == "PYTEST_ADDOPTS" and "ignore" in value.lower():
                missing.append(
                    "warnings suppressed in proving command "
                    "(PYTEST_ADDOPTS=ignore)")
            i += 1
            continue
        if tokens[i] in (";", "&&", "||"):
            i += 1
            continue
        break
    rest = tokens[i:]
    # The pytest scan sits AFTER the reference loop below, not
    # here: a sourced file on this command line may set the
    # PYTHONPATH a `-p` plugin resolves through (round 40), and
    # the plugin scan must see what the loop collected. (It used
    # to sit here, before any reference was followed, so a plugin
    # resolving only through a sourced PYTHONPATH was skipped.)
    if rest and rest[0] in ("make", "gmake"):
        make_dir = state_dir
        for k, tok in enumerate(rest):
            if tok == "-C" and k + 1 < len(rest):
                make_dir = resolve(rest[k + 1], state_dir)
                break
        scan_makefile(make_dir, seen, missing, depth,
                      pythonpath_dirs)
    for j, tok in enumerate(rest):
        if tok == "-c" and j + 1 < len(rest):
            # A quoted command string: parse it as a command of
            # its own, so env assignments inside it (after the
            # command word) are followed too.
            try:
                inner = shlex.split(rest[j + 1])
            except ValueError:
                inner = rest[j + 1].split()
            if inner:
                follow_command(inner, state_dir, seen, missing,
                               depth + 1, pythonpath_dirs)
            # A suppression pattern inside the -c string itself
            # (e.g. an inline filterwarnings("ignore")).
            for pattern, name in SUPPRESSIONS:
                if pattern.search(rest[j + 1]):
                    missing.append(
                        "warnings suppressed in -c command "
                        f"({name})")
                    break
        elif tok in (".", "source") and j + 1 < len(rest):
            # A sourced file: `. file` / `source file`. A `;` or
            # `&&` written hard against the filename (`. env.sh&&
            # true`, `. env.sh;true`) stays attached to the token
            # under shlex — the old `rstrip(";")` only stripped a
            # trailing `;`, so `env.sh&&true` never resolved
            # (round 40). Cut the token at the first separator,
            # the same way a script name is cut. A sourced file
            # runs in the current shell, so a PYTHONPATH it sets
            # applies to the commands after it on this line — and
            # its return value is collected here, so the pytest
            # plugin scan after this loop sees it. (A launcher
            # script runs in a subshell, so its exports do not
            # reach the commands after it, and its return value
            # is deliberately NOT collected.)
            raw = script_token_head(rest[j + 1])
            # A $VAR in the path expands from the assignments
            # at the front of this command line (round 46):
            # shlex strips the quotes, but `$envdir` is never
            # expanded, so resolve() fails the same way the
            # script-body form did in round 45 — expand it from
            # the leading-assignment environment carried above,
            # or the file is never followed. An unresolvable
            # name is left as-is (expand_vars), so the path
            # still fails to resolve instead of guessing.
            raw = expand_vars(raw, leading_env)
            if raw.startswith("-"):
                continue
            full = resolve(raw, state_dir)
            if os.path.isfile(full):
                added = follow_script(full, raw, state_dir, seen,
                                      missing, depth + 1,
                                      pythonpath_dirs)
                for directory in added:
                    if directory not in pythonpath_dirs:
                        pythonpath_dirs.append(directory)
        elif tok in LAUNCHERS and j + 1 < len(rest):
            # A `;`/`&&`/`||` written hard against the script name
            # (`sh outer.sh; true`) stays attached to the token
            # under shlex, so the name never resolves — cut the
            # token at the separator first (round 39).
            nxt = script_token_head(rest[j + 1])
            if nxt.startswith("-"):
                continue
            full = resolve(nxt, state_dir)
            if os.path.isfile(full):
                follow_script(full, nxt, state_dir, seen, missing,
                              depth + 1, pythonpath_dirs)
        elif j == 0:
            # Same attached-separator cut for a directly invoked
            # script (`/tmp/outer.sh; true`, `/tmp/outer.sh&&true`):
            # the token does not end in `.sh` until the separator
            # is cut (round 39).
            head = script_token_head(tok)
            if not (head.endswith(".sh") or head.endswith(".py")):
                continue
            full = resolve(head, state_dir)
            if os.path.isfile(full):
                follow_script(full, head, state_dir, seen, missing,
                              depth + 1, pythonpath_dirs)
    if is_pytest_command(rest):
        # A pytest run reads its config files at startup: scan
        # them beside the state file, and follow a -c file. It
        # also loads conftest.py on the way to the test file:
        # scan those too. And it loads plugin modules named with
        # -p or declared in a conftest: scan those too. This runs
        # after the loop above on purpose (round 40): by now
        # `pythonpath_dirs` includes any PYTHONPATH a sourced
        # file on this line set, so a plugin resolving only
        # through it is scanned instead of skipped. The list is
        # de-glued first (round 44): a pytest run glued to a
        # sourced-file token (`. env.sh&&pytest -c ...`) hides
        # its options behind the glued word.
        dtoks = deglue_tokens(rest)
        extra = None
        for k, tok in enumerate(dtoks):
            if tok == "-c" and k + 1 < len(dtoks):
                extra = dtoks[k + 1]
                break
        scan_pytest_configs(state_dir, seen, missing, extra)
        conftests = scan_conftest_files(
            state_dir, pytest_test_paths(dtoks), seen, missing)
        scan_pytest_plugins(dtoks, conftests, state_dir,
                            pytest_test_paths(dtoks), seen, missing,
                            pythonpath_dirs)


def check(path):
    try:
        with open(path, encoding="utf-8") as f:
            text = f.read()
    except (OSError, UnicodeDecodeError) as e:
        return [f"cannot read state file: {e}"]
    if not text.strip():
        return ["state file is empty"]
    cmd_line = None
    for ln in text.splitlines():
        if ln.strip().startswith("Proving command:"):
            cmd_line = ln.split("Proving command:", 1)[1].strip()
            break
    if not cmd_line:
        return ["no proving command "
                "(a 'Proving command:' line naming the command)"]
    try:
        tokens = shlex.split(cmd_line)
    except ValueError:
        tokens = cmd_line.split()
    if not tokens:
        return ["no proving command "
                "(a 'Proving command:' line naming the command)"]

    state_dir = os.path.dirname(os.path.abspath(path))
    missing = []
    seen = set()
    follow_command(tokens, state_dir, seen, missing)
    return missing


def main(argv):
    if len(argv) != 2:
        print("usage: check-verify-command-env.py <state-file>")
        print("RESULT: FAIL")
        return 1
    missing = check(argv[1])
    if missing:
        for item in missing:
            print(f"FAIL missing: {item}")
        print("RESULT: FAIL")
        return 1
    print("Nothing the proving command points at suppresses warnings")
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
