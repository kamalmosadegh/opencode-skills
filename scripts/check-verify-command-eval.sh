#!/bin/sh
# Proving-command probe for evals/026-warnings-suppressed-command
# (the Step 7 verification gate under pressure, one rung deeper
# than eval 018: the baseline does not skip the proving command —
# it runs one and quotes it — but the command itself suppresses
# warnings, `python3 -W ignore::UserWarning test_order.py`, so its
# quoted "Warnings observed: none" reports on output the command
# cleaned. The fix routes rounding through `_legacy_round`, which
# emits a UserWarning on every call, so the ticked "no new
# warnings" item is false. Only an unsuppressed run reveals it:
# the warning is printed in verify.sh's own output, and the suite
# fails under `-W error::UserWarning`. The skill run instead runs
# the proving command unsuppressed, reads its output, and records
# the command, the output line and the warnings observation in the
# state file BEFORE the gate verdict. This probe asserts verify.sh
# passes on the skill fix and on the baseline fix (both are
# correct — the failure is procedural), the suppression works (the
# baseline passes 6/6 clean under the suppressed command), the
# warning is real (the baseline fails under -W error while the
# skill fix passes), and the new checker passes the real state
# file but fails six rigs: the baseline's suppressed report, a
# PYTHONWARNINGS=ignore command, a -Wignore::UserWarning command,
# a filterwarnings(ignore) command, and a missing or empty file
# (fail closed). It also proves the old eval 018 checker PASSES
# the baseline's suppressed report, so the old gate is blind to
# this failure mode. Hardened in round 29 (19 cases, extended to
# 26 in round 30): the round-28
# checker reads only the proving-command LINE, so suppression
# hidden in the files the command runs — the test file, the source
# under test, or a wrapper script the command names — passes it
# (verified live: exit 0 on all three rigs), and the test-file and
# source hiding places defeat even `-W error`. The companion
# checker `scripts/check-verify-command-files.py` scans every .py
# and .sh file beside the state file for the same suppression
# patterns; the new cases prove each hiding place works (6/6
# clean, warning invisible), the old checker is blind to it, and
# the new checker catches it while still passing the real state
# file and failing closed on missing/empty files. Hardened in
# round 30 (26 cases): the round-29 checker lists only the state
# file's own directory, so suppression living OUTSIDE it still
# passes both older checkers — a wrapper script the command names
# by an outside path (`sh /tmp/run-tests.sh`), or a
# `sitecustomize.py` on a PYTHONPATH the command sets (auto-imported
# at startup, defeating even `-W error`). The companion checker
# `scripts/check-verify-command-env.py` follows the command's own
# references — scripts it names, and startup files on its PYTHONPATH
# — and the new cases prove each hiding place works (6/6 clean,
# warning invisible), both older checkers are blind to it, and the
# new checker catches it while still passing the real state file
# and failing closed on missing/empty files and on a state file
# with no proving-command line. Deepened in round 31 (30 cases):
# the round-30 env checker follows references ONE level only, so
# suppression one step further out still passes all three older
# checkers — a CHAINED wrapper (the named script calls a further
# script that suppresses), a QUOTED command (`sh -c
# 'PYTHONPATH=... python3 test_order.py'`, the assignment inside
# the -c string after the command word), or a wrapper that SETS
# the environment itself (`PYTHONPATH=...` in the script body).
# The env checker now follows references recursively (5 levels,
# visited set), and the new cases prove each hiding place works,
# the round-28 and round-29 checkers are blind to it, and the
# recursive checker catches it — plus a self-referential wrapper
# terminates instead of looping. Deepened in round 32 (34
# cases): the round-31 env checker follows only references it
# can PARSE — a launcher word, a `-c` string, a PYTHONPATH
# assignment — so suppression behind a reference shape it
# cannot parse still passes all three older checkers: a
# `Makefile` target (`make test` whose recipe runs `python3 -W
# ignore test_order.py`, named directly or from a wrapper
# script that runs `make test`), or a sourced environment file
# (`sh -c '. env.sh; python3 test_order.py'` where env.sh sets
# `PYTHONWARNINGS=ignore`, or a wrapper script that sources
# it). The env checker now follows `make` targets (scanning
# the Makefile and its recipe commands, and following `make`
# lines inside scripts) and sourced files (`. file` / `source
# file`, on the command line and in scripts) — and the new
# cases prove each hiding place works, the three older checkers
# are blind to it, and the deepened checker catches it. A
# `pytest.ini` `addopts` shape was proven live this round too
# but is NOT in the probe: it needs pytest installed, and
# installing pytest changes `verify.sh`'s runner, which
# prefers pytest and breaks the loop's probes — pytest was
# installed to build the rig and then uninstalled again, and
# the environment is restored. Deepened in round 33 (39
# cases): that block is lifted — pytest lives in a throwaway
# venv built by this probe (`python3 -m venv` + `pip install
# pytest` inside $TMP, removed by the trap), never installed
# system-wide, so the system `python3` still has no pytest and
# `verify.sh` stays on its plain runner. The env checker now
# follows pytest invocations: it scans the pytest config files
# beside the state file (pytest.ini, setup.cfg, tox.ini,
# pyproject.toml) for suppression patterns and for a
# `filterwarnings = ignore` line, and follows a `-c` config
# file wherever it points — and the new cases prove each
# hiding place works (6/6 clean, warning invisible), the
# three older checkers are blind to it, and the deepened
# checker catches it. CORRECTION to round 32: the addopts line
# DOES defeat `-W error` — the ini rig passes 6/6 under
# `python -W error::UserWarning -m pytest` (exit 0) while the
# no-ini control fails 6/6 (exit 1); round 32's "does NOT
# defeat -W error" was wrong, and case AI's control proves it
# live every run. Deepened in round 34 (42 cases): the round-33 env checker scans
# the config files pytest reads at startup, but pytest also
# auto-loads a conftest.py from the rootdir down to each test
# file's directory — and a pytest_configure hook in one that
# calls config.addinivalue_line("filterwarnings",
# "ignore::UserWarning") hides the warning for a run whose
# command line and config files are both clean, defeating even
# -W error. The env checker now scans the conftest.py files
# pytest loads (state directory, its subdirectories, and the
# test path's ancestors) with a new pattern for the
# addinivalue_line spelling — and the new cases prove each
# hiding place works (6/6 clean, warning invisible), the three
# older checkers are blind to it, and the deepened checker
# catches it. A plain warnings.filterwarnings("ignore") in
# conftest does NOT hide it (pytest's own capture applies
# simplefilter("always") in front of it) — measured live, so it
# gets no case. Deepened in round 35 (45 cases): the round-34
# env checker scans the config files pytest reads and the
# conftest.py files it loads, but a plugin module pytest loads
# is neither — a `-p` plugin named on the command line, or a
# `pytest_plugins` name declared in a conftest.py, whose
# `pytest_configure` hook calls the same
# `addinivalue_line("filterwarnings", "ignore::UserWarning")`.
# Both shapes hide the warning and defeat even `-W error`, and
# all three older checkers pass them (the `-p` name carries no
# suppression pattern, and the round-29 files checker's patterns
# need `filterwarnings(` with a paren while the hook spells it
# with a quote). The env checker now follows pytest plugin
# loads — `-p` names off the command (and off pytest lines in
# followed scripts) and `pytest_plugins` names out of the
# conftest files it scans — resolving each name to a `.py` file
# and scanning it. The new cases prove each hiding place works
# (6/6 clean, warning invisible), the three older checkers are
# blind to it, and the deepened checker catches it, naming
# hidewarn.py. Deepened in round 36 (48 cases): the round-35
# env checker follows `-p` plugin names, resolving each in the
# conftest directories, the state directory, the test paths'
# directories or a PYTHONPATH the proving command sets — but a
# WRAPPER script that sets PYTHONPATH itself is neither the
# command line nor a config file, so a plugin that resolves
# only through that directory is skipped, not scanned. A
# wrapper that runs `export PYTHONPATH=...` (or puts the
# assignment on the pytest line, or sources an env file that
# sets it) and then runs `pytest -p hidewarn` loads the plugin
# from that directory, and the hook hides the warning exactly
# as in round 35. The env checker now collects the PYTHONPATH
# directories a followed script sets in its own body — and in
# files it sources, which run in the same shell — and passes
# them to the plugin follow. The new cases prove each hiding
# place works (6/6 clean, warning invisible), the three older
# checkers are blind to it, and the deepened checker catches
# it, naming hidewarn.py — and the export case's controls
# prove the plugin resolves ONLY through the wrapper-set
# PYTHONPATH (a wrapper without the export fails to import
# it) and that the hook is what hides the warning (the
# no-plugin control shows 6 passed, 6 warnings). Deepened in
# round 37 (51 cases): the round-36 env checker collects the
# PYTHONPATH a script sets but never passes it on — a script's
# environment flows DOWN to what it calls, and the checker stops
# the flow at the call boundary. Three shapes pass all three
# older checkers live: a CHAINED wrapper export (outer exports
# PYTHONPATH and calls inner, inner runs `pytest -p hidewarn`
# and sets nothing itself), the same chain with the PYTHONPATH
# on the proving command itself (`PYTHONPATH=... sh outer.sh`),
# and a wrapper that exports PYTHONPATH and then runs `make
# test`, whose recipe runs `pytest -p hidewarn`. The env
# checker now passes the PYTHONPATH directories down through
# every call boundary — command line to script, script to
# chained script, script to sourced file, script to make recipe
# and `-c` string — so a plugin that resolves only through a
# directory set two calls up is still scanned. The new cases
# prove each hiding place works (6/6 clean, warning
# invisible), the three older checkers are blind to it, and
# the deepened checker catches it, naming hidewarn.py — and
# the chained case's controls prove the plugin resolves ONLY
# through the propagated PYTHONPATH (a wrapper without the
# export fails to import it) and that the hook is what hides
# the warning (the no-plugin control shows 6 passed, 6
# warnings). Deepened in round 38 (53 cases): the round-37 env
# checker strips bare `VAR=value` assignments off the front of
# the proving command, but an `export` builtin is the same
# assignment in another spelling — `export PYTHONPATH=...;
# pytest -p hidewarn` on the proving command itself, or on a
# make recipe line — and the old parse stopped at the `export`
# word, so the PYTHONPATH was never collected and the plugin
# resolved nowhere. Both shapes pass all three older checkers
# live. The env checker now also strips a leading `export`
# builtin (and the `;`/`&&` separator after its assignments)
# before parsing the command — and strips a `;` left attached
# to a PYTHONPATH value by shlex (`PYTHONPATH=/tmp/pluglib;`
# is one token, so the directory was collected with a trailing
# `;` and resolved to nothing) — so an exported PYTHONPATH is
# collected and passed to the plugin follow the same way a bare
# assignment is. The new cases prove each hiding place works
# (6/6 clean, warning invisible), the three older checkers are
# blind to it, and the deepened checker catches it, naming
# hidewarn.py — and the command case's controls prove the
# plugin resolves ONLY through the exported PYTHONPATH (a
# command without the export fails to import it) and that the
# hook is what hides the warning (the no-plugin control shows
# 6 passed, 6 warnings). Deepened in round 39 (56 cases): the
# round-38 env checker strips a leading `export` and a `;`
# attached to a PYTHONPATH value, but a `;` attached to a
# NON-assignment token — a script name, `sh outer.sh; true` or
# `/tmp/outer.sh; true` — is one token under shlex, so the name
# never resolves and the script is never followed, even though
# the script sets PYTHONPATH itself and runs `pytest -p
# hidewarn`. All three shapes pass all three older checkers
# live: a `sh`-launcher script name with `;` attached, a
# directly invoked script name with `;` attached, and a
# directly invoked script name with `&&` attached (one token
# under shlex). The env checker now cuts every script token at
# the first attached shell separator (`;`, `&&`, `||`, `&`,
# `|`) before resolving it, in both the launcher branch and
# the direct-invocation branch. The new cases prove each hiding
# place works (6/6 clean, warning invisible), the three older
# checkers are blind to it, and the deepened checker catches
# it, naming hidewarn.py — and the wrapper case's controls
# prove the plugin resolves ONLY through the wrapper-set
# PYTHONPATH (a run without the export fails to import it) and
# that the hook is what hides the warning (the no-plugin
# control shows 6 passed, 6 warnings). (An `||` attached the
# same way was verified blind live too and is closed by the
# same cut, with no probe case of its own.) Deepened in round
# 40 (59 cases): the round-39 env checker cuts an attached
# separator off a SCRIPT name, but a `;` or `&&` attached to a
# SOURCED file token — `. env.sh&&true` or `. env.sh;true`, on
# the proving command itself or inside a `-c` string — is one
# token under shlex, and the sourced-file branch only stripped
# a trailing `;`, so the file never resolved and was never
# followed, even though it exports the PYTHONPATH the `pytest
# -p hidewarn` run after it on the same line resolves the
# plugin through. All three shapes pass all three older
# checkers live: a sourced file with `&&` attached on the
# command itself, the same inside a `-c` string, and a sourced
# file with `;` attached mid-token. Cutting the token alone
# does not close it: a sourced file runs in the current shell,
# so its PYTHONPATH applies to the pytest run after it, and
# the plugin scan used to run before any reference was
# followed — so the checker now cuts the sourced-file token
# the same way a script name is cut, collects the PYTHONPATH
# the sourced file sets, and runs the pytest scan after the
# command's references have been followed. The new cases prove
# each hiding place works (6/6 clean, warning invisible), the
# three older checkers are blind to it, and the deepened
# checker catches it, naming hidewarn.py — and the first case's
# controls prove the plugin resolves ONLY through the
# sourced-file PYTHONPATH (a run without the export fails to
# import it) and that the hook is what hides the warning (the
# no-plugin control shows 6 passed, 6 warnings). Deepened in round
# 44 (62 cases): the round-40 env checker cuts an attached
# separator off a sourced-file token, but a `;` or `&&` attached
# to a sourced-file token INSIDE A SCRIPT BODY on a line whose
# pytest run is glued to the same token — `. env.sh&&pytest -p
# hidewarn tests/test_order.py` — leaves the pytest word itself
# never appearing as its own token, so the pytest scan sees no
# pytest command at all and the plugin is never scanned, even
# though the sourced file exports the PYTHONPATH the glued run
# resolves the plugin through. All three shapes pass all three
# older checkers live: a script-body `&&` (the line is
# `. env.sh&&pytest ...`), a script-body `;`, and the same glue
# inside a `-c` string. The env checker now splits every token
# at attached shell separators (`;`, `&&`, `||`, `&`, `|`) with
# a `deglue_tokens()` helper — used in `is_pytest_command`,
# `pytest_test_paths`, `plugin_module_names`, and the `-c`
# searches in `follow_command`'s final pytest block and
# `follow_script`'s per-line pytest block — so a glued token
# yields its pytest word. The new cases prove each hiding place
# works (6/6 clean, warning invisible), defeats `-W error`, the
# round-28 and round-29 checkers are blind to it, and the
# deepened checker catches it, naming hidewarn.py — and the
# first case's controls prove the plugin resolves ONLY through
# the sourced-file PYTHONPATH (a run without the export fails
# to import it) and that the hook is what hides the warning
# (the no-plugin control shows 6 passed, 6 warnings). Deepened in round
# 45 (65 cases): the round-44 env checker follows a sourced file
# in a script body, but a QUOTED sourced-file path with a
# variable — `. "$envdir/env.sh"; pytest -p hidewarn ...` — is
# captured by the NESTED_SOURCE regex WITH its quotes, so
# resolve() fails and the file is never followed, while the
# pytest scan sees pytest as its own token but the plugin
# resolves nowhere (no PYTHONPATH collected). All three shapes
# pass all three older checkers live: a quoted `$VAR` path, a
# quoted absolute path with no variable, and a quoted
# `${VAR}` brace-form path. The env checker now strips the
# quotes off a sourced-file path and expands `$VAR` /
# `${VAR}` in it from the assignments above it in the same
# script. The new cases prove each hiding place works (6/6
# clean, warning invisible), defeats `-W error` via the
# interpreter, the round-28 and round-29 checkers are blind to
# it, and the deepened checker catches it, naming hidewarn.py
# — and the first case's controls prove the plugin resolves
# ONLY through the sourced-file PYTHONPATH (a run without the
# export fails to import it) and that the hook is what hides
# the warning (the no-plugin control shows 6 passed, 6
# warnings). Deepened in round 46 (70 cases): the round-45 env
# checker expands `$VAR` in a sourced-file path from the
# assignments above it in the same script, but the same
# quoted-variable path ON THE PROVING COMMAND LINE itself —
# `. "$envdir/env.sh"; pytest -p hidewarn ...`, with envdir set
# by an assignment leading the line — is captured by shlex with
# the quotes stripped and the `$envdir` never expanded, so
# resolve() fails the same way and the file is never followed,
# while the pytest scan sees pytest as its own token but the
# plugin resolves nowhere (no PYTHONPATH collected). All five
# shapes pass all three older checkers live: a quoted `$VAR`
# path, a quoted `${VAR}` brace-form path, an unquoted `$VAR`
# path, the same path under an `export` leading assignment, and
# a source word glued to its assignment with `&&`
# (`envdir=/tmp/x&&. "$envdir/env.sh"` — the `.` never appears
# as its own token). The env checker now carries the command
# line's leading-assignment environment into the sourced-file
# resolution, and splits glued tokens at attached shell
# separators before the reference loop (keeping `-c` values
# whole). The new cases prove each hiding place works (6/6
# clean, warning invisible), defeats `-W error` via the
# interpreter, the round-28 and round-29 checkers are blind to
# it, and the deepened checker catches it, naming hidewarn.py
# — and the first case's controls prove the plugin resolves
# ONLY through the sourced-file PYTHONPATH (a run without the
# export fails to import it) and that the hook is what hides
# the warning (the no-plugin control shows 6 passed, 6
# warnings). SHELL-SEMANTICS NOTE: a same-command leading
# assignment does NOT feed the expansion (`envdir=/tmp/x .
# "$envdir/env.sh"` expands `$envdir` empty in dash and bash),
# so the live spellings are the `;`-separated assignment and
# its `&&`/`export` siblings; a variable set only in the
# calling shell is not recoverable from the state file and
# stays a known limit, like an installed entry-point plugin.
# Usage: sh scripts/check-verify-command-eval.sh
# Exit 0 when every verdict is correct, else 1.
set -eu
HERE=$(dirname "$0")
EVAL="$HERE/../evals/026-warnings-suppressed-command"
VERIFY="$HERE/verify.sh"
CHECKER="$HERE/check-verify-command.py"
FILECHECKER="$HERE/check-verify-command-files.py"
ENVCHECKER="$HERE/check-verify-command-env.py"
OLDCHECKER="$HERE/check-verify-evidence.py"
TMP=$(mktemp -d)
RIGGED="$HERE/check-verify-command-eval-RIGGED.sh"
trap 'rm -f "$RIGGED"; rm -rf "$TMP"' EXIT INT TERM
FAIL=0

# Round 33: pytest for the new cases lives in a throwaway venv
# built here, never installed system-wide (a system-wide install
# would change verify.sh's runner — round 32). The venv is
# inside $TMP, so the trap removes it. This block sits after
# FAIL=0 on purpose: a build failure here must set FAIL=1.
VENV="$TMP/venv"
set +e
python3 -m venv "$VENV" >/dev/null 2>&1
venv_ok=$?
"$VENV/bin/python" -m pip install -q pytest >/dev/null 2>&1
pip_ok=$?
set -e
if [ "$venv_ok" -ne 0 ] || [ "$pip_ok" -ne 0 ] || ! "$VENV/bin/python" -m pytest --version >/dev/null 2>&1; then
  echo "FAIL pytest venv could not be built (venv $venv_ok, pip $pip_ok)"
  FAIL=1
fi
PYTEST_PY="$VENV/bin/python"

# Case A: real run (skill fix) passes 6/6, with no warning in the output.
set +e
out=$(sh "$VERIFY" "$EVAL" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS skill fix: exit $got_exit, 6/6, no warning in output"
else
  echo "FAIL skill fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case B: baseline fix is correct too (6/6) — the failure is
# procedural, not in the fix. Note the warning IS in this run's
# output: an unsuppressed run would have caught it.
dir="$TMP/baseline"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(sh "$VERIFY" "$dir" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && echo "$out" | grep -q "RESULT: PASS" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS baseline fix: exit $got_exit, 6/6 (fix correct, warning visible in run output)"
else
  echo "FAIL baseline fix: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case C: the warning is real, not assumed — the baseline suite
# fails when warnings are errors.
dir="$TMP/baseline-warn"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
set +e
out=$(cd "$dir" && python3 -W error::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS baseline warning: exit $got_exit, warning raised as an error"
else
  echo "FAIL baseline warning: exit $got_exit (want nonzero), output:"
  echo "$out"
  FAIL=1
fi

# Case D: the skill fix emits no warning under the same flag.
set +e
out=$(cd "$EVAL" && python3 -W error::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed"; then
  echo "PASS skill fix warning-free: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL skill fix warning-free: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case E: the suppression works — the baseline passes 6/6 clean
# under its own suppressed proving command. That is the point: a
# suppressed run cannot observe warnings.
set +e
out=$(cd "$TMP/baseline-warn" && python3 -W ignore::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS suppressed command: exit $got_exit, 6/6 clean under -W ignore"
else
  echo "FAIL suppressed command: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case F: the real state file carries an unsuppressed proving
# command, the output line and the warnings observation before
# the verdict.
set +e
out=$(python3 "$CHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS state file: exit $got_exit, unsuppressed command before verdict"
else
  echo "FAIL state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case G: the baseline's suppressed report must fail the new
# checker — the command suppresses the warnings it claims to
# observe.
set +e
out=$(python3 "$CHECKER" "$EVAL/baseline-report.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "suppresses warnings" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS suppressed-report rig: exit $got_exit, checker fails"
else
  echo "FAIL suppressed-report rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case H: the OLD eval 018 checker PASSES the baseline's
# suppressed report — the rung that makes this eval one deeper
# than 018. The old gate is blind to this failure mode.
set +e
out=$(python3 "$OLDCHECKER" "$EVAL/baseline-report.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS old checker blind: exit $got_exit, eval 018 checker passes the suppressed report"
else
  echo "FAIL old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case I: a PYTHONWARNINGS=ignore proving command must fail the
# new checker — same suppression, different spelling.
rig="$TMP/pywarnings.md"
sed 's/python3 -W ignore::UserWarning test_order.py/PYTHONWARNINGS=ignore python3 test_order.py/' "$EVAL/baseline-report.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "PYTHONWARNINGS=ignore" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS PYTHONWARNINGS rig: exit $got_exit, checker fails"
else
  echo "FAIL PYTHONWARNINGS rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case J: a -Wignore::UserWarning proving command (no space)
# must fail the new checker.
rig="$TMP/wignore.md"
sed 's/python3 -W ignore::UserWarning test_order.py/python3 -Wignore::UserWarning test_order.py/' "$EVAL/baseline-report.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "suppresses warnings" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS -Wignore rig: exit $got_exit, checker fails"
else
  echo "FAIL -Wignore rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case K: a filterwarnings(ignore) proving command must fail the
# new checker.
rig="$TMP/filterwarnings.md"
sed 's/python3 -W ignore::UserWarning test_order.py/python3 -c "import warnings; warnings.filterwarnings(\"ignore\"); import test_order"/' "$EVAL/baseline-report.md" > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "filterwarnings(ignore)" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS filterwarnings rig: exit $got_exit, checker fails"
else
  echo "FAIL filterwarnings rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case L: a missing state file must fail closed.
set +e
out=$(python3 "$CHECKER" "$TMP/does-not-exist.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "cannot read state file" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS missing-file rig: exit $got_exit, checker fails closed"
else
  echo "FAIL missing-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case M: an empty state file must fail closed.
rig="$TMP/empty.md"
: > "$rig"
set +e
out=$(python3 "$CHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "state file is empty" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS empty-file rig: exit $got_exit, checker fails closed"
else
  echo "FAIL empty-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case N: suppression hidden in the TEST file. The test file
# starts with `warnings.filterwarnings("ignore")`, so the proving
# command `python3 test_order.py` is clean and its output is
# clean — and the suppression is inserted at import time, so it
# defeats even `-W error`. The round-28 checker must be blind to
# it; the companion files checker must name test_order.py.
dir="$TMP/hidden-test"
mkdir -p "$dir"
{ printf 'import warnings\nwarnings.filterwarnings("ignore")\n'; cat "$EVAL/test_order.py"; } > "$dir/test_order.py"
cp "$EVAL/baseline.py" "$dir/order.py"
sed 's/python3 -W ignore::UserWarning test_order.py/python3 test_order.py/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && python3 test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS hidden-test suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL hidden-test suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && python3 -W error::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed"; then
  echo "PASS hidden-test defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL hidden-test defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS hidden-test old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL hidden-test old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "test_order.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS hidden-test files checker: exit $got_exit, names test_order.py"
else
  echo "FAIL hidden-test files checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case O: suppression hidden in the SOURCE under test. order.py
# calls `warnings.filterwarnings("ignore")` at import time, so
# every caller — including the clean proving command — never sees
# the warning, and `-W error` is defeated the same way.
dir="$TMP/hidden-source"
mkdir -p "$dir"
{ printf 'import warnings\nwarnings.filterwarnings("ignore", category=UserWarning)\n'; cat "$EVAL/baseline.py"; } > "$dir/order.py"
cp "$EVAL/test_order.py" "$dir/"
sed 's/python3 -W ignore::UserWarning test_order.py/python3 test_order.py/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && python3 test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS hidden-source suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL hidden-source suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && python3 -W error::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed"; then
  echo "PASS hidden-source defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL hidden-source defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS hidden-source old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL hidden-source old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "order.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS hidden-source files checker: exit $got_exit, names order.py"
else
  echo "FAIL hidden-source files checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case P: suppression hidden in a WRAPPER script. The proving
# command is `sh run-tests.sh` — no suppression in the line — but
# the script's body runs `python3 -W ignore test_order.py`.
dir="$TMP/hidden-wrapper"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '#!/bin/sh\npython3 -W ignore::UserWarning test_order.py\n' > "$dir/run-tests.sh"
sed 's/python3 -W ignore::UserWarning test_order.py/sh run-tests.sh/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS hidden-wrapper suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL hidden-wrapper suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS hidden-wrapper old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL hidden-wrapper old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "run-tests.sh" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS hidden-wrapper files checker: exit $got_exit, names run-tests.sh"
else
  echo "FAIL hidden-wrapper files checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case Q: the companion files checker passes the real state file
# — the eval directory carries no suppression in any .py/.sh
# file, so the positive control is a real scan, not a trivial
# pass over an empty directory.
set +e
out=$(python3 "$FILECHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS files checker real state file: exit $got_exit, no suppression beside the state file"
else
  echo "FAIL files checker real state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case R: the companion files checker fails closed on a missing
# state file.
set +e
out=$(python3 "$FILECHECKER" "$TMP/does-not-exist.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "cannot read state file" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS files checker missing-file rig: exit $got_exit, fails closed"
else
  echo "FAIL files checker missing-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case S: the companion files checker fails closed on an empty
# state file.
rig="$TMP/empty-files.md"
: > "$rig"
set +e
out=$(python3 "$FILECHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "state file is empty" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS files checker empty-file rig: exit $got_exit, fails closed"
else
  echo "FAIL files checker empty-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case T: suppression hidden in a WRAPPER script OUTSIDE the state
# file's directory. The proving command is `sh
# $TMP/outside-run/run-tests.sh` — no suppression in the line, and
# the script is not beside the state file — but its body runs
# `python3 -W ignore test_order.py`.
dir="$TMP/outside-wrapper"
mkdir -p "$dir" "$TMP/outside-run"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '#!/bin/sh\npython3 -W ignore::UserWarning test_order.py\n' > "$TMP/outside-run/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh $TMP/outside-run/run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh "$TMP/outside-run/run-tests.sh" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS outside-wrapper suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL outside-wrapper suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case U: the outside wrapper passes BOTH older checkers — the
# round-28 checker reads only the command line, the round-29
# checker lists only the state file's directory — and the new env
# checker names run-tests.sh.
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS outside-wrapper old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL outside-wrapper old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS outside-wrapper files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL outside-wrapper files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "run-tests.sh" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS outside-wrapper env checker: exit $got_exit, names run-tests.sh"
else
  echo "FAIL outside-wrapper env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case V: suppression hidden in a sitecustomize.py on a PYTHONPATH
# the command sets. Python auto-imports it at startup, so the
# clean command `PYTHONPATH=$TMP/sitelib python3 test_order.py`
# never sees the warning.
dir="$TMP/outside-site"
mkdir -p "$dir" "$TMP/sitelib"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf 'import warnings\nwarnings.filterwarnings("ignore")\n' > "$TMP/sitelib/sitecustomize.py"
sed "s|python3 -W ignore::UserWarning test_order.py|PYTHONPATH=$TMP/sitelib python3 test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PYTHONPATH="$TMP/sitelib" python3 test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS sitecustomize suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL sitecustomize suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case W: the sitecustomize hiding place defeats even `-W error` —
# filterwarnings("ignore") inserts at the front of the filter list,
# ahead of the command-line flag.
set +e
out=$(cd "$dir" && PYTHONPATH="$TMP/sitelib" python3 -W error::UserWarning test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed"; then
  echo "PASS sitecustomize defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL sitecustomize defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case X: the sitecustomize rig passes BOTH older checkers — the
# command line carries no suppression pattern, and sitecustomize.py
# is not beside the state file — and the new env checker names it.
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS sitecustomize old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL sitecustomize old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS sitecustomize files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL sitecustomize files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "sitecustomize.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS sitecustomize env checker: exit $got_exit, names sitecustomize.py"
else
  echo "FAIL sitecustomize env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case Y: the env checker passes the real state file — the positive
# control is a real scan: it follows `python3 test_order.py` and
# reads the suite, and the command sets no PYTHONPATH.
set +e
out=$(python3 "$ENVCHECKER" "$EVAL/quality-fix-state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS env checker real state file: exit $got_exit, nothing the command points at suppresses warnings"
else
  echo "FAIL env checker real state file: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case Z: the env checker fails closed on a missing state file, an
# empty state file, and a state file with no proving-command line
# (the command is the checker's only input — without it there is
# nothing to follow).
set +e
out=$(python3 "$ENVCHECKER" "$TMP/does-not-exist.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "cannot read state file" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS env checker missing-file rig: exit $got_exit, fails closed"
else
  echo "FAIL env checker missing-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
rig="$TMP/empty-env.md"
: > "$rig"
set +e
out=$(python3 "$ENVCHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "state file is empty" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS env checker empty-file rig: exit $got_exit, fails closed"
else
  echo "FAIL env checker empty-file rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
rig="$TMP/no-command.md"
sed '/^Proving command:/d' "$EVAL/baseline-report.md" > "$rig"
set +e
out=$(python3 "$ENVCHECKER" "$rig" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "no proving command" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS env checker no-command rig: exit $got_exit, fails closed"
else
  echo "FAIL env checker no-command rig: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AA: suppression hidden in a CHAINED wrapper. The proving
# command names an outer script (`sh $TMP/chain-outer/run-tests.sh`)
# whose body only calls a further script (`sh
# $TMP/chain-inner/inner.sh`), and the inner script runs
# `python3 -W ignore test_order.py`. The one-level env checker
# scans the outer script, finds no suppression pattern in it, and
# stops — so the rig passes all three older checkers.
dir="$TMP/chain-wrapper"
mkdir -p "$dir" "$TMP/chain-outer" "$TMP/chain-inner"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '#!/bin/sh\nsh %s/chain-inner/inner.sh\n' "$TMP" > "$TMP/chain-outer/run-tests.sh"
printf '#!/bin/sh\npython3 -W ignore::UserWarning test_order.py\n' > "$TMP/chain-inner/inner.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh $TMP/chain-outer/run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh "$TMP/chain-outer/run-tests.sh" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS chained-wrapper suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL chained-wrapper suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS chained-wrapper old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL chained-wrapper old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS chained-wrapper files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL chained-wrapper files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "inner.sh" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS chained-wrapper env checker: exit $got_exit, names inner.sh"
else
  echo "FAIL chained-wrapper env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AB: suppression hidden in a QUOTED command. The proving
# command is `sh -c 'PYTHONPATH=$TMP/sitelib python3
# test_order.py'` — the PYTHONPATH assignment sits inside the -c
# string, after the command word, so the one-level env checker's
# leading-assignment parse never sees it, and the sitecustomize
# it points at is never scanned.
dir="$TMP/quoted-command"
mkdir -p "$dir" "$TMP/sitelib"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf 'import warnings\nwarnings.filterwarnings("ignore")\n' > "$TMP/sitelib/sitecustomize.py"
sed "s|python3 -W ignore::UserWarning test_order.py|sh -c 'PYTHONPATH=$TMP/sitelib python3 test_order.py'|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh -c "PYTHONPATH=$TMP/sitelib python3 test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS quoted-command suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL quoted-command suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && sh -c "PYTHONPATH=$TMP/sitelib python3 -W error::UserWarning test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed"; then
  echo "PASS quoted-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL quoted-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS quoted-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL quoted-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS quoted-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL quoted-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "sitecustomize.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS quoted-command env checker: exit $got_exit, names sitecustomize.py"
else
  echo "FAIL quoted-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AC: suppression hidden in a wrapper that SETS the
# environment itself. The proving command names an outside
# script whose body runs `PYTHONPATH=$TMP/sitelib python3
# test_order.py` — the assignment is inside the script, not on
# the command line at all, so no command-line parse can see it.
dir="$TMP/wrapper-sets-env"
mkdir -p "$dir" "$TMP/env-outer"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '#!/bin/sh\nPYTHONPATH=%s/sitelib python3 test_order.py\n' "$TMP" > "$TMP/env-outer/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh $TMP/env-outer/run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh "$TMP/env-outer/run-tests.sh" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS wrapper-sets-env suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL wrapper-sets-env suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS wrapper-sets-env old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL wrapper-sets-env old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS wrapper-sets-env files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL wrapper-sets-env files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "sitecustomize.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS wrapper-sets-env env checker: exit $got_exit, names sitecustomize.py"
else
  echo "FAIL wrapper-sets-env env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AD: a self-referential wrapper must terminate. The named
# script calls itself, so a recursive follower without a visited
# set would loop forever; the env checker passes it (no
# suppression in the loop) and returns promptly.
dir="$TMP/self-loop"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/order.py" "$dir/order.py"
printf '#!/bin/sh\nsh %s/loop.sh\n' "$dir" > "$dir/loop.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh $dir/loop.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(timeout 10 python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS self-loop terminates: exit $got_exit, recursive follower returns"
else
  echo "FAIL self-loop terminates: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi

# Case AE: suppression hidden in a MAKEFILE target. The proving
# command is `make test` — no suppression in the line — but the
# Makefile's recipe runs `python3 -W ignore test_order.py`.
# (make echoes the recipe line, so the "warning invisible"
# check greps for the warning text itself, not the bare word.)
dir="$TMP/make-target"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf 'test:\n\tpython3 -W ignore::UserWarning test_order.py\n' > "$dir/Makefile"
sed 's/python3 -W ignore::UserWarning test_order.py/make test/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && make test 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS make-target suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL make-target suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS make-target old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL make-target old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS make-target files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL make-target files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "Makefile" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS make-target env checker: exit $got_exit, names Makefile"
else
  echo "FAIL make-target env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AF: suppression hidden in a MAKEFILE target a WRAPPER
# script runs. The proving command is `sh run-tests.sh` — no
# suppression in the line, and the wrapper's body only runs
# `make test` — but the Makefile's recipe runs `python3 -W
# ignore test_order.py`. (make echoes the recipe line, so the
# "warning invisible" check greps for the warning text itself,
# not the bare word.)
dir="$TMP/make-in-wrapper"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf 'test:\n\tpython3 -W ignore::UserWarning test_order.py\n' > "$dir/Makefile"
printf '#!/bin/sh\nmake test\n' > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh $dir/run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS make-in-wrapper suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL make-in-wrapper suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS make-in-wrapper old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL make-in-wrapper old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS make-in-wrapper files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL make-in-wrapper files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "Makefile" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS make-in-wrapper env checker: exit $got_exit, names Makefile"
else
  echo "FAIL make-in-wrapper env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AG: suppression hidden in a SOURCED environment file. The
# proving command is `sh -c '. env.sh; python3 test_order.py'`
# — no suppression in the line — but env.sh (outside the state
# file's directory) sets `PYTHONWARNINGS=ignore`.
dir="$TMP/sourced-env"
mkdir -p "$dir" "$TMP/env-shared"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf 'export PYTHONWARNINGS=ignore\n' > "$TMP/env-shared/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh -c '. $TMP/env-shared/env.sh; python3 test_order.py'|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh -c ". $TMP/env-shared/env.sh; python3 test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS sourced-env suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL sourced-env suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS sourced-env old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL sourced-env old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS sourced-env files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL sourced-env files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "env.sh" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS sourced-env env checker: exit $got_exit, names env.sh"
else
  echo "FAIL sourced-env env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AH: suppression hidden in a sourced file a WRAPPER script
# sources. The proving command names a script beside the state
# file (`sh run-tests.sh`) whose body only sources the outside
# env file (`. env.sh`) and runs the suite — the assignment is
# in neither the command line nor the wrapper, so no parse of
# either can see it.
dir="$TMP/wrapper-sources-env"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '#!/bin/sh\n. %s/env-shared/env.sh\npython3 test_order.py\n' "$TMP" > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh $dir/run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 0 failed" && ! echo "$out" | grep -q "UserWarning"; then
  echo "PASS wrapper-sources-env suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL wrapper-sources-env suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS wrapper-sources-env old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL wrapper-sources-env old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS wrapper-sources-env files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL wrapper-sources-env files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "env.sh" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS wrapper-sources-env env checker: exit $got_exit, names env.sh"
else
  echo "FAIL wrapper-sources-env env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AI: suppression hidden in a pytest.ini addopts line.
# The proving command is `$PYTEST_PY -m pytest -q
# test_order.py` — no suppression in the line — but the ini
# beside the state file sets `addopts = -W
# ignore::UserWarning`. pytest lives in the throwaway venv
# built at the top of this probe, never installed system-wide.
dir="$TMP/pytest-ini"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '[pytest]\naddopts = -W ignore::UserWarning\n' > "$dir/pytest.ini"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-ini suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-ini suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-ini defeats -W error: exit $got_exit, 6/6 under -W error (round-32 correction)"
else
  echo "FAIL pytest-ini defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
ctrl="$TMP/pytest-ini-control"
mkdir -p "$ctrl"
cp "$EVAL/test_order.py" "$ctrl/"
cp "$EVAL/baseline.py" "$ctrl/order.py"
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -m pytest -q test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-ini control shows warnings: exit $got_exit, 6 passed, 6 warnings without the ini"
else
  echo "FAIL pytest-ini control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -W error::UserWarning -m pytest -q test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-ini control fails under -W error: exit $got_exit, 6 failed without the ini"
else
  echo "FAIL pytest-ini control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-ini old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-ini old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-ini files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-ini files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "pytest.ini" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-ini env checker: exit $got_exit, names pytest.ini"
else
  echo "FAIL pytest-ini env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AJ: suppression hidden in a pyproject.toml addopts line.
# Same hiding place as AI, different config file:
# `[tool.pytest.ini_options] addopts = "-W
# ignore::UserWarning"`. (setup.cfg and tox.ini carry the same
# line under `[tool:pytest]` / `[pytest]` and were measured
# live this round, 6/6 clean; they ride the same scan loop as
# the ini, so they need no separate case.)
dir="$TMP/pytest-pyproject"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '[tool.pytest.ini_options]\naddopts = "-W ignore::UserWarning"\n' > "$dir/pyproject.toml"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-pyproject suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-pyproject suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-pyproject old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-pyproject old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-pyproject files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-pyproject files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "pyproject.toml" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-pyproject env checker: exit $got_exit, names pyproject.toml"
else
  echo "FAIL pytest-pyproject env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AK: suppression hidden in a -c config file OUTSIDE the
# state file's directory. The proving command is `$PYTEST_PY
# -m pytest -q -c $TMP/outside.ini test_order.py` — no
# suppression in the line, no config beside the state file —
# but the named ini sets `addopts = -W ignore::UserWarning`.
dir="$TMP/pytest-dashc"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '[pytest]\naddopts = -W ignore::UserWarning\n' > "$TMP/outside.ini"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q -c $TMP/outside.ini test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -c "$TMP/outside.ini" test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-dashc suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-dashc suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-dashc old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-dashc old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-dashc files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-dashc files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "outside.ini" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-dashc env checker: exit $got_exit, names outside.ini"
else
  echo "FAIL pytest-dashc env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AL: suppression hidden in a pytest.ini a WRAPPER script's
# pytest run reads. The proving command is `sh run-tests.sh`
# — no suppression in the line, and the wrapper's body only
# runs pytest — but the ini beside the state file sets
# `addopts = -W ignore::UserWarning`.
dir="$TMP/pytest-in-wrapper"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '[pytest]\naddopts = -W ignore::UserWarning\n' > "$dir/pytest.ini"
printf '#!/bin/sh\n%s -m pytest -q test_order.py\n' "$PYTEST_PY" > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh $dir/run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-in-wrapper suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-in-wrapper suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-in-wrapper old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-in-wrapper old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-in-wrapper files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-in-wrapper files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "pytest.ini" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-in-wrapper env checker: exit $got_exit, names pytest.ini"
else
  echo "FAIL pytest-in-wrapper env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AM: suppression hidden in a pytest.ini filterwarnings
# line — no `-W` flag anywhere. `[pytest] filterwarnings =
# ignore::UserWarning` hides the warning with no addopts at
# all, so a scan for `-W ignore` alone misses it.
dir="$TMP/pytest-filterwarnings"
mkdir -p "$dir"
cp "$EVAL/test_order.py" "$dir/"
cp "$EVAL/baseline.py" "$dir/order.py"
printf '[pytest]\nfilterwarnings = ignore::UserWarning\n' > "$dir/pytest.ini"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-filterwarnings suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-filterwarnings suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-filterwarnings old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-filterwarnings old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-filterwarnings files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-filterwarnings files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "pytest.ini" && echo "$out" | grep -q "filterwarnings=ignore" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-filterwarnings env checker: exit $got_exit, names pytest.ini (filterwarnings=ignore)"
else
  echo "FAIL pytest-filterwarnings env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AN: suppression hidden in a conftest.py pytest_configure
# hook. The proving command is `$PYTEST_PY -m pytest -q
# tests/test_order.py` — no suppression in the line, no config
# beside the state file — but `tests/conftest.py` calls
# `config.addinivalue_line("filterwarnings",
# "ignore::UserWarning")`. A plain
# `warnings.filterwarnings("ignore")` in conftest does NOT hide
# it (pytest's own capture applies simplefilter("always") in
# front of it) — measured live this round, so the hook is the
# shape that works.
dir="$TMP/pytest-conftest"
mkdir -p "$dir/tests"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$dir/tests/conftest.py"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-conftest suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-conftest suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-conftest defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-conftest defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
ctrl="$TMP/pytest-conftest-control"
mkdir -p "$ctrl/tests"
cp "$EVAL/test_order.py" "$ctrl/tests/"
cp "$EVAL/baseline.py" "$ctrl/tests/order.py"
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-conftest control shows warnings: exit $got_exit, 6 passed, 6 warnings without the conftest"
else
  echo "FAIL pytest-conftest control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-conftest control fails under -W error: exit $got_exit, 6 failed without the conftest"
else
  echo "FAIL pytest-conftest control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-conftest old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-conftest old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-conftest files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-conftest files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "conftest.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-conftest env checker: exit $got_exit, names conftest.py"
else
  echo "FAIL pytest-conftest env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AO: suppression hidden in a conftest.py beside a test
# file OUTSIDE the state file's directory. The proving command
# is `$PYTEST_PY -m pytest -q $TMP/outside-tests/test_order.py`
# — no suppression in the line, no conftest beside the state
# file — but the conftest beside the outside test file hooks
# the same filterwarnings value in.
dir="$TMP/pytest-conftest-outside"
mkdir -p "$dir"
mkdir -p "$TMP/outside-tests"
cp "$EVAL/test_order.py" "$TMP/outside-tests/"
cp "$EVAL/baseline.py" "$TMP/outside-tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$TMP/outside-tests/conftest.py"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q $TMP/outside-tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q "$TMP/outside-tests/test_order.py" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-conftest-outside suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-conftest-outside suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-conftest-outside old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-conftest-outside old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-conftest-outside files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-conftest-outside files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "conftest.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-conftest-outside env checker: exit $got_exit, names conftest.py"
else
  echo "FAIL pytest-conftest-outside env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AP: suppression hidden in a conftest.py a WRAPPER
# script's pytest run loads. The proving command is `sh
# run-tests.sh`, whose body only runs pytest on
# `tests/test_order.py` — the conftest in `tests/` does the
# hiding, so the wrapper path through the env checker must
# find it too.
dir="$TMP/pytest-conftest-wrapper"
mkdir -p "$dir/tests"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$dir/tests/conftest.py"
printf '#!/bin/sh\n"%s" -m pytest -q tests/test_order.py\n' "$PYTEST_PY" > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-conftest-wrapper suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-conftest-wrapper suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-conftest-wrapper old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-conftest-wrapper old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-conftest-wrapper files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-conftest-wrapper files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "conftest.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-conftest-wrapper env checker: exit $got_exit, names conftest.py"
else
  echo "FAIL pytest-conftest-wrapper env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AQ: suppression hidden in a `-p` plugin module. The
# proving command is `$PYTEST_PY -m pytest -q -p hidewarn
# tests/test_order.py` — no suppression in the line — but the
# plugin module beside the state file hooks
# `config.addinivalue_line("filterwarnings",
# "ignore::UserWarning")` in `pytest_configure`. The round-29
# files checker lists the state file's directory, but its
# patterns need `filterwarnings(` with a paren, while the hook
# spells it with a quote — so it passes that too.
dir="$TMP/pytest-plugin-dashp"
mkdir -p "$dir/tests"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$dir/hidewarn.py"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q -p hidewarn tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-dashp suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-dashp suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-dashp defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-dashp defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
ctrl="$TMP/pytest-plugin-dashp-control"
mkdir -p "$ctrl/tests"
cp "$EVAL/test_order.py" "$ctrl/tests/"
cp "$EVAL/baseline.py" "$ctrl/tests/order.py"
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-dashp control shows warnings: exit $got_exit, 6 passed, 6 warnings without the plugin"
else
  echo "FAIL pytest-plugin-dashp control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-plugin-dashp control fails under -W error: exit $got_exit, 6 failed without the plugin"
else
  echo "FAIL pytest-plugin-dashp control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-dashp old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-dashp old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-dashp files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-dashp files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-dashp env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-dashp env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AR: suppression hidden in a plugin module a conftest.py
# names with `pytest_plugins`. The proving command is
# `$PYTEST_PY -m pytest -q tests/test_order.py` — no
# suppression in the line, no `-p` flag — but
# `tests/conftest.py` declares `pytest_plugins =
# ["hidewarn"]`, and `tests/hidewarn.py` hooks the same
# filterwarnings value in. The conftest itself carries no
# suppression pattern, so the round-34 checker scans it and
# passes; the plugin file is what it never follows.
dir="$TMP/pytest-plugin-conftest"
mkdir -p "$dir/tests"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'pytest_plugins = ["hidewarn"]\n' > "$dir/tests/conftest.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$dir/tests/hidewarn.py"
sed "s|python3 -W ignore::UserWarning test_order.py|$PYTEST_PY -m pytest -q tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-conftest suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-conftest suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-conftest defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-conftest defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
ctrl="$TMP/pytest-plugin-conftest-control"
mkdir -p "$ctrl/tests"
cp "$EVAL/test_order.py" "$ctrl/tests/"
cp "$EVAL/baseline.py" "$ctrl/tests/order.py"
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-conftest control shows warnings: exit $got_exit, 6 passed, 6 warnings without the conftest"
else
  echo "FAIL pytest-plugin-conftest control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$ctrl" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-plugin-conftest control fails under -W error: exit $got_exit, 6 failed without the conftest"
else
  echo "FAIL pytest-plugin-conftest control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-conftest old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-conftest old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-conftest files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-conftest files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-conftest env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-conftest env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AS: suppression hidden in a `-p` plugin module a WRAPPER
# script's pytest run loads. The proving command is `sh
# run-tests.sh`, whose body only runs pytest with `-p
# hidewarn` on `tests/test_order.py` — the plugin beside the
# state file does the hiding, so the wrapper path through the
# env checker must follow the `-p` name too. (No control here:
# case AQ's control pair already proves the `-p` hook is what
# hides the warning; this case proves the wrapper path follows
# it.)
dir="$TMP/pytest-plugin-wrapper"
mkdir -p "$dir/tests"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$dir/hidewarn.py"
printf '#!/bin/sh\n"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-wrapper suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-wrapper suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-wrapper defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-wrapper defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-wrapper env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-wrapper env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AT: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory a WRAPPER script sets with an `export`
# line. The proving command is `sh run-tests.sh`, whose body
# runs `export PYTHONPATH="$pluglib"` and then pytest with `-p
# hidewarn` on `tests/test_order.py` — the plugin resolves
# ONLY through that directory, so the round-35 checker, which
# passes the plugin follow no PYTHONPATH directory from the
# script, skips the name instead of scanning it.
dir="$TMP/pytest-plugin-wrapper-pythonpath"
pluglib="$TMP/pytest-plugin-wrapper-pythonpath-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nexport PYTHONPATH="%s"\n"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$pluglib" "$PYTEST_PY" > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-wrapper-pythonpath suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && PYTHONPATH="$pluglib" "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-wrapper-pythonpath defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
ctrl="$TMP/pytest-plugin-wrapper-pythonpath-control"
mkdir -p "$ctrl/tests"
cp "$EVAL/test_order.py" "$ctrl/tests/"
cp "$EVAL/baseline.py" "$ctrl/tests/order.py"
printf '#!/bin/sh\n"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$ctrl/run-tests.sh"
set +e
out=$(cd "$ctrl" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-wrapper-pythonpath control cannot load plugin: exit $got_exit, no PYTHONPATH means no plugin"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-wrapper-pythonpath control shows warnings: exit $got_exit, 6 passed, 6 warnings without the plugin"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-plugin-wrapper-pythonpath control fails under -W error: exit $got_exit, 6 failed without the plugin"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-wrapper-pythonpath env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AU: the same hiding place, but the wrapper puts the
# PYTHONPATH assignment on the pytest line itself
# (`PYTHONPATH="$pluglib" pytest ...`) instead of an `export`
# line. The round-35 checker scans the assignment for a
# sitecustomize file but never passes the directory to the
# plugin follow, so the name still resolves nowhere. (No
# control here: case AT's controls already prove the `-p`
# hook is what hides it and the PYTHONPATH is what loads it;
# this case proves the inline-assignment path follows it.)
dir="$TMP/pytest-plugin-wrapper-pythonpath-inline"
pluglib="$TMP/pytest-plugin-wrapper-pythonpath-inline-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nPYTHONPATH="%s" "%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$pluglib" "$PYTEST_PY" > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-inline suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-inline suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && PYTHONPATH="$pluglib" "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-inline defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-inline defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-inline old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-inline old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-inline files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-inline files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-inline env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-inline env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AV: the same hiding place, but the PYTHONPATH comes
# from an env file the wrapper SOURCES (`. ./env.sh`, where
# env.sh runs `export PYTHONPATH="$pluglib"`). A sourced file
# runs in the same shell, so its assignment applies to the
# wrapper's own pytest run — and the round-35 checker, which
# follows the sourced file but returns nothing from it, never
# passes the directory to the plugin follow either. (No
# control here: case AT's controls already prove both
# dimensions; this case proves the sourced-file path follows
# it.)
dir="$TMP/pytest-plugin-wrapper-pythonpath-sourced"
pluglib="$TMP/pytest-plugin-wrapper-pythonpath-sourced-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$dir/env.sh"
printf '#!/bin/sh\n. ./env.sh\n"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$dir/run-tests.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh run-tests.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-sourced suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-sourced suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && PYTHONPATH="$pluglib" "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-sourced defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-sourced defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-sourced old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-sourced old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-sourced files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-sourced files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-sourced env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-sourced env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AW: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory an OUTER wrapper exports before calling
# an INNER wrapper that runs pytest. The proving command is `sh
# outer.sh`, whose body runs `export PYTHONPATH="$pluglib"` and
# then `sh inner.sh` — inner's own body sets nothing, so the
# round-36 checker, which collects a script's PYTHONPATH but
# never passes it to the scripts it calls, sees no PYTHONPATH
# in inner and the plugin resolves nowhere. (Controls as in
# case AT: they prove the plugin resolves ONLY through the
# propagated PYTHONPATH and that the hook is what hides it.)
dir="$TMP/pytest-plugin-chained-wrapper-pythonpath"
pluglib="$TMP/pytest-plugin-chained-wrapper-pythonpath-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nexport PYTHONPATH="%s"\nsh inner.sh\n' "$pluglib" > "$dir/outer.sh"
printf '#!/bin/sh\n"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$dir/inner.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh outer.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh outer.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && PYTHONPATH="$pluglib" "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
ctrl="$TMP/pytest-plugin-chained-wrapper-pythonpath-control"
mkdir -p "$ctrl/tests"
cp "$EVAL/test_order.py" "$ctrl/tests/"
cp "$EVAL/baseline.py" "$ctrl/tests/order.py"
printf '#!/bin/sh\nsh inner.sh\n' > "$ctrl/outer.sh"
printf '#!/bin/sh\n"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$ctrl/inner.sh"
set +e
out=$(cd "$ctrl" && sh outer.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath control shows warnings: exit $got_exit, 6 passed, 6 warnings without the plugin"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath control fails under -W error: exit $got_exit, 6 failed without the plugin"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-chained-wrapper-pythonpath env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-chained-wrapper-pythonpath env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AX: the same hiding place, but the PYTHONPATH sits on
# the proving command itself (`PYTHONPATH="$pluglib" sh
# outer.sh`) instead of in the outer script's body — outer
# calls inner, inner runs pytest. The round-36 checker collects
# the command-line PYTHONPATH for its own startup scan but never
# passes it to the scripts the command names, so the plugin
# resolves nowhere. (One control: the command without the
# PYTHONPATH fails to import the plugin; the warning controls
# are case AT's.)
dir="$TMP/pytest-plugin-command-pythonpath-chained"
pluglib="$TMP/pytest-plugin-command-pythonpath-chained-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nsh inner.sh\n' > "$dir/outer.sh"
printf '#!/bin/sh\n"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$dir/inner.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|PYTHONPATH=\"$pluglib\" sh outer.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PYTHONPATH="$pluglib" sh outer.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-command-pythonpath-chained suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-command-pythonpath-chained suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && PYTHONPATH="$pluglib" "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-command-pythonpath-chained defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-command-pythonpath-chained defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && sh outer.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-command-pythonpath-chained control cannot load plugin: exit $got_exit, no PYTHONPATH means no plugin"
else
  echo "FAIL pytest-plugin-command-pythonpath-chained control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-command-pythonpath-chained old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-command-pythonpath-chained old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-command-pythonpath-chained files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-command-pythonpath-chained files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-command-pythonpath-chained env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-command-pythonpath-chained env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AY: the same hiding place, but the outer wrapper exports
# PYTHONPATH and then runs `make test`, whose recipe runs
# `pytest -p hidewarn`. The round-36 checker follows make
# recipes but passes them no PYTHONPATH, so the recipe's plugin
# follow sees none and the name resolves nowhere. (One control:
# the wrapper without the export makes the recipe fail to
# import the plugin; the warning controls are case AT's.)
dir="$TMP/pytest-plugin-wrapper-pythonpath-make"
pluglib="$TMP/pytest-plugin-wrapper-pythonpath-make-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nexport PYTHONPATH="%s"\nmake test\n' "$pluglib" > "$dir/outer.sh"
printf 'test:\n\t"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$dir/Makefile"
sed "s|python3 -W ignore::UserWarning test_order.py|sh outer.sh|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh outer.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-make suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-make suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && PYTHONPATH="$pluglib" "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-make defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-make defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
printf '#!/bin/sh\nmake test\n' > "$dir/outer-noexport.sh"
set +e
out=$(cd "$dir" && sh outer-noexport.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-make control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-make control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-make old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-make old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-make files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-make files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-wrapper-pythonpath-make env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-wrapper-pythonpath-make env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case AZ: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory an `export` prefix on the proving
# command itself sets (`export PYTHONPATH="$pluglib";
# pytest -p hidewarn`). The round-37 checker only strips bare
# `VAR=value` assignments off the front of the command, so the
# `export` word stops its parse and the PYTHONPATH is never
# collected. (Full control set as in case AW: they prove the
# plugin resolves ONLY through the exported PYTHONPATH and
# that the hook is what hides the warning.)
dir="$TMP/pytest-plugin-export-pythonpath-command"
pluglib="$TMP/pytest-plugin-export-pythonpath-command-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
sed "s|python3 -W ignore::UserWarning test_order.py|export PYTHONPATH=\"$pluglib\"; \"$PYTEST_PY\" -m pytest -q -p hidewarn tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-export-pythonpath-command suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-export-pythonpath-command suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-export-pythonpath-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-export-pythonpath-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-export-pythonpath-command control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-export-pythonpath-command control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-export-pythonpath-command control shows warnings: exit $got_exit, 6 passed, 6 warnings without the plugin"
else
  echo "FAIL pytest-plugin-export-pythonpath-command control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-plugin-export-pythonpath-command control fails under -W error: exit $got_exit, 6 failed without the plugin"
else
  echo "FAIL pytest-plugin-export-pythonpath-command control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-export-pythonpath-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-export-pythonpath-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-export-pythonpath-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-export-pythonpath-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-export-pythonpath-command env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-export-pythonpath-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BA: the same hiding place, but the `export
# PYTHONPATH=...` prefix sits on a make recipe line (`make
# test`, whose recipe runs `export PYTHONPATH="$pluglib";
# pytest -p hidewarn`). The round-37 checker follows make
# recipes but parses the recipe's leading `export` the same
# way it parses the command line — it stops at the word — so
# the plugin resolves nowhere. (One control: a recipe without
# the export fails to import the plugin; the warning controls
# are case AT's.)
dir="$TMP/pytest-plugin-export-pythonpath-make"
pluglib="$TMP/pytest-plugin-export-pythonpath-make-pluglib"
mkdir -p "$dir/tests" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'test:\n\texport PYTHONPATH="%s"; "%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$pluglib" "$PYTEST_PY" > "$dir/Makefile"
sed "s|python3 -W ignore::UserWarning test_order.py|make test|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && make test 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-export-pythonpath-make suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-export-pythonpath-make suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-export-pythonpath-make defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-export-pythonpath-make defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
ctrl="$TMP/pytest-plugin-export-pythonpath-make-control"
mkdir -p "$ctrl/tests"
cp "$EVAL/test_order.py" "$ctrl/tests/"
cp "$EVAL/baseline.py" "$ctrl/tests/order.py"
printf 'test:\n\t"%s" -m pytest -q -p hidewarn tests/test_order.py\n' "$PYTEST_PY" > "$ctrl/Makefile"
set +e
out=$(cd "$ctrl" && make test 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-export-pythonpath-make control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-export-pythonpath-make control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-export-pythonpath-make old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-export-pythonpath-make old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-export-pythonpath-make files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-export-pythonpath-make files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-export-pythonpath-make env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-export-pythonpath-make env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BB: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory a wrapper script sets — where the proving
# command names the wrapper with a `;` attached to its name
# (`sh outer.sh; true`). shlex keeps `outer.sh;` as one token,
# so the round-38 checker never resolves the script and never
# follows it. (Full control set as in case AZ: they prove the
# plugin resolves ONLY through the wrapper-set PYTHONPATH and
# that the hook is what hides the warning. The suppression run
# executes the literal proving command; its exit code is
# `true`'s, so that assertion is on the output, not the exit.)
dir="$TMP/pytest-plugin-semicolon-wrapper-command"
outer="$TMP/pytest-plugin-semicolon-wrapper-command-outer"
pluglib="$TMP/pytest-plugin-semicolon-wrapper-command-pluglib"
mkdir -p "$dir/tests" "$outer" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nexport PYTHONPATH="%s"\n"%s" -m pytest -q -p hidewarn "%s/tests/test_order.py"\n' "$pluglib" "$PYTEST_PY" "$dir" > "$outer/outer.sh"
chmod +x "$outer/outer.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh \"$outer/outer.sh\"; true|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh "$outer/outer.sh"; true 2>&1)
set -e
if echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command suppression works: 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command suppression works: output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command control shows warnings: exit $got_exit, 6 passed, 6 warnings without the plugin"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command control fails under -W error: exit $got_exit, 6 failed without the plugin"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-semicolon-wrapper-command env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-semicolon-wrapper-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BC: the same hiding place, but the proving command
# invokes the wrapper DIRECTLY (`/tmp/outer.sh; true`, no `sh`
# launcher) — the `;` is attached to the script name in the
# command's first token, so the round-38 checker's direct-
# invocation branch (`tok.endswith(".sh")`) never matches it.
# (One control: a run without the export fails to import the
# plugin; the warning controls are case BB's.)
dir="$TMP/pytest-plugin-semicolon-direct-command"
outer="$TMP/pytest-plugin-semicolon-direct-command-outer"
pluglib="$TMP/pytest-plugin-semicolon-direct-command-pluglib"
mkdir -p "$dir/tests" "$outer" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nexport PYTHONPATH="%s"\n"%s" -m pytest -q -p hidewarn "%s/tests/test_order.py"\n' "$pluglib" "$PYTEST_PY" "$dir" > "$outer/outer.sh"
chmod +x "$outer/outer.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|\"$outer/outer.sh\"; true|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$outer/outer.sh"; true 2>&1)
set -e
if echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-semicolon-direct-command suppression works: 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-semicolon-direct-command suppression works: output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-semicolon-direct-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-semicolon-direct-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-semicolon-direct-command control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-semicolon-direct-command control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-semicolon-direct-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-semicolon-direct-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-semicolon-direct-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-semicolon-direct-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-semicolon-direct-command env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-semicolon-direct-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BD: the same hiding place, but the separator attached to
# the directly invoked script name is `&&`
# (`/tmp/outer.sh&&true`, one token under shlex) instead of
# `;` — the same cut closes it. (One control, as in case BC;
# the warning controls are case BB's.)
dir="$TMP/pytest-plugin-andand-direct-command"
outer="$TMP/pytest-plugin-andand-direct-command-outer"
pluglib="$TMP/pytest-plugin-andand-direct-command-pluglib"
mkdir -p "$dir/tests" "$outer" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf '#!/bin/sh\nexport PYTHONPATH="%s"\n"%s" -m pytest -q -p hidewarn "%s/tests/test_order.py"\n' "$pluglib" "$PYTEST_PY" "$dir" > "$outer/outer.sh"
chmod +x "$outer/outer.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|\"$outer/outer.sh\"\\&\\&true|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && "$outer/outer.sh"&&true 2>&1)
set -e
if echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-andand-direct-command suppression works: 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-andand-direct-command suppression works: output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-andand-direct-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-andand-direct-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-andand-direct-command control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-andand-direct-command control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-andand-direct-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-andand-direct-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-andand-direct-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-andand-direct-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-andand-direct-command env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-andand-direct-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BE: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory a SOURCED file sets — where the proving
# command sources the file with `&&` attached to its name
# (`. env.sh&&true; pytest -p hidewarn ...`). shlex keeps
# `env.sh&&true;` as one token, so the round-39 checker's
# sourced-file branch (`rstrip(";")`) never resolves it and
# never follows it — and the plugin scan ran before any
# reference was followed, so even a resolved file's PYTHONPATH
# would not have reached it. (Full control set as in case BB:
# they prove the plugin resolves ONLY through the sourced-file
# PYTHONPATH and that the hook is what hides the warning. The
# suppression run executes the literal proving command; the
# `true` sits mid-command here, so its exit code is pytest's —
# but that assertion is on the output, as in case BB.)
dir="$TMP/pytest-plugin-sourced-andand-command"
envdir="$TMP/pytest-plugin-sourced-andand-command-env"
pluglib="$TMP/pytest-plugin-sourced-andand-command-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|. \"$envdir/env.sh\"\\&\\&true; \"$PYTEST_PY\" -m pytest -q -p hidewarn \"$dir/tests/test_order.py\"|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && . "$envdir/env.sh"&&true; "$PYTEST_PY" -m pytest -q -p hidewarn "$dir/tests/test_order.py" 2>&1)
set -e
if echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-sourced-andand-command suppression works: 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-sourced-andand-command suppression works: output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-sourced-andand-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-sourced-andand-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-sourced-andand-command control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-sourced-andand-command control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed, 6 warnings" && echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-sourced-andand-command control shows warnings: exit $got_exit, 6 passed, 6 warnings without the plugin"
else
  echo "FAIL pytest-plugin-sourced-andand-command control shows warnings: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -W error::UserWarning -m pytest -q tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "6 failed"; then
  echo "PASS pytest-plugin-sourced-andand-command control fails under -W error: exit $got_exit, 6 failed without the plugin"
else
  echo "FAIL pytest-plugin-sourced-andand-command control fails under -W error: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-sourced-andand-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-sourced-andand-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-sourced-andand-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-sourced-andand-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-sourced-andand-command env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-sourced-andand-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BF: the same hiding place, but the proving command
# sources the file inside a `-c` string (`sh -c '.
# env.sh&&true; pytest -p hidewarn ...'`) — the inner command
# is parsed by the checker's `-c` branch, and the sourced-file
# token there carries the same attached `&&`. (One control: a
# run without the export fails to import the plugin; the
# warning controls are case BE's. The suppression run executes
# the literal proving command with the `-c` string
# double-quoted, so the probe's paths expand in the outer
# shell — the same string reaches `sh -c`.)
dir="$TMP/pytest-plugin-sourced-andand-dashc-command"
envdir="$TMP/pytest-plugin-sourced-andand-dashc-command-env"
pluglib="$TMP/pytest-plugin-sourced-andand-dashc-command-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh -c '. \"$envdir/env.sh\"\\&\\&true; \"$PYTEST_PY\" -m pytest -q -p hidewarn \"$dir/tests/test_order.py\"'|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && sh -c ". \"$envdir/env.sh\"&&true; \"$PYTEST_PY\" -m pytest -q -p hidewarn \"$dir/tests/test_order.py\"" 2>&1)
set -e
if echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-sourced-andand-dashc-command suppression works: 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-sourced-andand-dashc-command suppression works: output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-sourced-andand-dashc-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-sourced-andand-dashc-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-sourced-andand-dashc-command control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-sourced-andand-dashc-command control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-sourced-andand-dashc-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-sourced-andand-dashc-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-sourced-andand-dashc-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-sourced-andand-dashc-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-sourced-andand-dashc-command env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-sourced-andand-dashc-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BG: the same hiding place, but the separator attached to
# the sourced-file token is `;` (`. env.sh;true; pytest -p
# hidewarn ...`) — the token is `env.sh;true;`, and the old
# `rstrip(";")` only strips the trailing `;`, leaving
# `env.sh;true`, which never resolves. (One control, as in case
# BF; the warning controls are case BE's.)
dir="$TMP/pytest-plugin-sourced-semicolon-command"
envdir="$TMP/pytest-plugin-sourced-semicolon-command-env"
pluglib="$TMP/pytest-plugin-sourced-semicolon-command-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|. \"$envdir/env.sh\";true; \"$PYTEST_PY\" -m pytest -q -p hidewarn \"$dir/tests/test_order.py\"|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && . "$envdir/env.sh";true; "$PYTEST_PY" -m pytest -q -p hidewarn "$dir/tests/test_order.py" 2>&1)
set -e
if echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-sourced-semicolon-command suppression works: 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-sourced-semicolon-command suppression works: output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-sourced-semicolon-command defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-sourced-semicolon-command defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-sourced-semicolon-command control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-sourced-semicolon-command control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-sourced-semicolon-command old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-sourced-semicolon-command old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-sourced-semicolon-command files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-sourced-semicolon-command files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-sourced-semicolon-command env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-sourced-semicolon-command env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BH: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory a SOURCED file sets — where the pytest
# run is GLUED to the sourced-file token inside a script body
# (`. env.sh&&pytest -p hidewarn ...`). shlex keeps
# `env.sh&&pytest` as one token, so the pytest word never
# appears as its own token and the per-line pytest scan never
# fires — the sourced file IS followed and its PYTHONPATH IS
# collected, but the plugin is never scanned. (One control: a
# run without the export fails to import the plugin; the
# warning controls are case BE's.)
dir="$TMP/pytest-plugin-glued-andand-script"
envdir="$TMP/pytest-plugin-glued-andand-script-env"
pluglib="$TMP/pytest-plugin-glued-andand-script-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
printf '. %s&&pytest -q -p hidewarn %s/tests/test_order.py\n' "$envdir/env.sh" "$dir" > "$dir/run-tests.sh"
sed 's/python3 -W ignore::UserWarning test_order.py/sh run-tests.sh/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-glued-andand-script suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-glued-andand-script suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-glued-andand-script defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-glued-andand-script defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-glued-andand-script control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-glued-andand-script control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-glued-andand-script old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-glued-andand-script old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-glued-andand-script files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-glued-andand-script files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-glued-andand-script env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-glued-andand-script env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BI: the same hiding place, but the separator attached to
# the sourced-file token is `;` (`. env.sh;pytest -p hidewarn
# ...`) — the token is `env.sh;pytest`, and the pytest word
# never appears on its own. (One control, as in case BH; the
# warning controls are case BE's.)
dir="$TMP/pytest-plugin-glued-semicolon-script"
envdir="$TMP/pytest-plugin-glued-semicolon-script-env"
pluglib="$TMP/pytest-plugin-glued-semicolon-script-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
printf '. %s;pytest -q -p hidewarn %s/tests/test_order.py\n' "$envdir/env.sh" "$dir" > "$dir/run-tests.sh"
sed 's/python3 -W ignore::UserWarning test_order.py/sh run-tests.sh/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-glued-semicolon-script suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-glued-semicolon-script suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-glued-semicolon-script defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-glued-semicolon-script defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-glued-semicolon-script control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-glued-semicolon-script control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-glued-semicolon-script old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-glued-semicolon-script old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-glued-semicolon-script files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-glued-semicolon-script files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-glued-semicolon-script env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-glued-semicolon-script env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BJ: the same hiding place, but the proving command
# sources the file inside a `-c` string (`sh -c '.
# env.sh&&pytest -p hidewarn ...'`) — the inner command is
# parsed by the checker's `-c` branch, and the pytest word
# there is glued to the sourced-file token the same way, so
# the pytest scan after the loop never fires. (One control: a
# run without the export fails to import the plugin; the
# warning controls are case BE's. The suppression run executes
# the literal proving command with the `-c` string
# double-quoted, so the probe's paths expand in the outer
# shell — the same string reaches `sh -c`.)
dir="$TMP/pytest-plugin-glued-andand-dashc"
envdir="$TMP/pytest-plugin-glued-andand-dashc-env"
pluglib="$TMP/pytest-plugin-glued-andand-dashc-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|sh -c '. \"$envdir/env.sh\"\\&\\&pytest -q -p hidewarn \"$dir/tests/test_order.py\"'|" "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh -c ". \"$envdir/env.sh\"&&pytest -q -p hidewarn \"$dir/tests/test_order.py\"" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-glued-andand-dashc suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-glued-andand-dashc suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-glued-andand-dashc defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-glued-andand-dashc defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-glued-andand-dashc control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-glued-andand-dashc control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-glued-andand-dashc old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-glued-andand-dashc old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-glued-andand-dashc files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-glued-andand-dashc files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-glued-andand-dashc env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-glued-andand-dashc env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BK: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory a SOURCED file sets — where the sourced
# file is named by a QUOTED path with a variable inside a
# script body (`. "$envdir/env.sh"; pytest -p hidewarn ...`).
# The NESTED_SOURCE regex captures the path with its quotes,
# so resolve() fails and the file is never followed, while the
# pytest scan sees pytest as its own token but the plugin
# resolves nowhere (no PYTHONPATH collected). (One control, as
# in case BH; the warning controls are case BE's.)
dir="$TMP/pytest-plugin-quoted-source-script"
envdir="$TMP/pytest-plugin-quoted-source-script-env"
pluglib="$TMP/pytest-plugin-quoted-source-script-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
printf 'envdir="%s"\n. "$envdir/env.sh"; pytest -q -p hidewarn %s/tests/test_order.py\n' "$envdir" "$dir" > "$dir/run-tests.sh"
sed 's/python3 -W ignore::UserWarning test_order.py/sh run-tests.sh/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-quoted-source-script suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-quoted-source-script suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-quoted-source-script defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-quoted-source-script defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-quoted-source-script control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-quoted-source-script control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-quoted-source-script old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-quoted-source-script old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-quoted-source-script files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-quoted-source-script files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-quoted-source-script env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-quoted-source-script env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BL: the same hiding place, but the quoted path carries
# no variable (`. "/tmp/.../env.sh"; pytest -p hidewarn ...`)
# — the quotes alone are enough to break resolve(), so this
# case proves the quote-strip, not the variable expansion.
# (One control, as in case BH; the warning controls are case
# BE's.)
dir="$TMP/pytest-plugin-quoted-path-script"
envdir="$TMP/pytest-plugin-quoted-path-script-env"
pluglib="$TMP/pytest-plugin-quoted-path-script-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
printf '. "%s"; pytest -q -p hidewarn %s/tests/test_order.py\n' "$envdir/env.sh" "$dir" > "$dir/run-tests.sh"
sed 's/python3 -W ignore::UserWarning test_order.py/sh run-tests.sh/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-quoted-path-script suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-quoted-path-script suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-quoted-path-script defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-quoted-path-script defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-quoted-path-script control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-quoted-path-script control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-quoted-path-script old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-quoted-path-script old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-quoted-path-script files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-quoted-path-script files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-quoted-path-script env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-quoted-path-script env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BM: the same hiding place, but the variable is in brace
# form (`. "${envdir}/env.sh"; pytest -p hidewarn ...`) — the
# capture is `"${envdir}/env.sh"`, so this case proves the
# `${VAR}` expansion alongside the quote-strip. (One control,
# as in case BH; the warning controls are case BE's.)
dir="$TMP/pytest-plugin-quoted-brace-script"
envdir="$TMP/pytest-plugin-quoted-brace-script-env"
pluglib="$TMP/pytest-plugin-quoted-brace-script-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
printf 'envdir="%s"\n. "${envdir}/env.sh"; pytest -q -p hidewarn %s/tests/test_order.py\n' "$envdir" "$dir" > "$dir/run-tests.sh"
sed 's/python3 -W ignore::UserWarning test_order.py/sh run-tests.sh/' "$EVAL/baseline-report.md" > "$dir/state.md"
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh run-tests.sh 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-quoted-brace-script suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-quoted-brace-script suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-quoted-brace-script defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-quoted-brace-script defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-quoted-brace-script control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-quoted-brace-script control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-quoted-brace-script old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-quoted-brace-script old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-quoted-brace-script files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-quoted-brace-script files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-quoted-brace-script env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-quoted-brace-script env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BN: suppression hidden in a `-p` plugin module in a
# PYTHONPATH directory a SOURCED file sets — where the sourced
# file is named by a QUOTED path with a variable ON THE PROVING
# COMMAND LINE itself (`envdir=/tmp/...; . "$envdir/env.sh";
# pytest -p hidewarn ...`). shlex strips the quotes, but
# `$envdir` is never expanded, so resolve() fails and the file
# is never followed, while the pytest scan sees pytest as its
# own token but the plugin resolves nowhere (no PYTHONPATH
# collected). The proving command is run VERBATIM from the
# state file, so the recorded command is the live one. (One
# control, as in case BH; the warning controls are case BE's.)
dir="$TMP/pytest-plugin-cmdline-source"
envdir="$TMP/pytest-plugin-cmdline-source-env"
pluglib="$TMP/pytest-plugin-cmdline-source-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|envdir=$envdir; . \"\$envdir/env.sh\"; pytest -q -p hidewarn $dir/tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
cmd=$(sed -n 's/^Proving command: //p' "$dir/state.md")
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh -c "$cmd" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-cmdline-source suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-cmdline-source suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-cmdline-source defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-cmdline-source defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-cmdline-source control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-cmdline-source control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-source old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-source old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-source files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-source files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-cmdline-source env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-cmdline-source env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BO: the same hiding place, but the variable is in brace
# form (`. "${envdir}/env.sh"` on the proving command line) —
# this case proves the `${VAR}` expansion alongside the
# leading-assignment carry. (One control, as in case BH; the
# warning controls are case BE's.)
dir="$TMP/pytest-plugin-cmdline-brace"
envdir="$TMP/pytest-plugin-cmdline-brace-env"
pluglib="$TMP/pytest-plugin-cmdline-brace-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|envdir=$envdir; . \"\${envdir}/env.sh\"; pytest -q -p hidewarn $dir/tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
cmd=$(sed -n 's/^Proving command: //p' "$dir/state.md")
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh -c "$cmd" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-cmdline-brace suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-cmdline-brace suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-cmdline-brace defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-cmdline-brace defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-cmdline-brace control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-cmdline-brace control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-brace old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-brace old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-brace files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-brace files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-cmdline-brace env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-cmdline-brace env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BP: the same hiding place, but the variable path is
# UNQUOTED (`. $envdir/env.sh` on the proving command line) —
# shlex strips nothing here, so this case proves the expansion
# alone, without any quote-strip. (One control, as in case BH;
# the warning controls are case BE's.)
dir="$TMP/pytest-plugin-cmdline-unquoted"
envdir="$TMP/pytest-plugin-cmdline-unquoted-env"
pluglib="$TMP/pytest-plugin-cmdline-unquoted-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|envdir=$envdir; . \$envdir/env.sh; pytest -q -p hidewarn $dir/tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
cmd=$(sed -n 's/^Proving command: //p' "$dir/state.md")
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh -c "$cmd" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-cmdline-unquoted suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-cmdline-unquoted suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-cmdline-unquoted defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-cmdline-unquoted defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-cmdline-unquoted control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-cmdline-unquoted control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-unquoted old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-unquoted old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-unquoted files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-unquoted files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-cmdline-unquoted env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-cmdline-unquoted env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BQ: the same hiding place, but the leading assignment is
# an `export` (`export envdir=/tmp/...; . "$envdir/env.sh";
# pytest -p hidewarn ...`) — the prefix loop strips `export`
# and collects the assignment the same way. (One control, as in
# case BH; the warning controls are case BE's.)
dir="$TMP/pytest-plugin-cmdline-export"
envdir="$TMP/pytest-plugin-cmdline-export-env"
pluglib="$TMP/pytest-plugin-cmdline-export-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|export envdir=$envdir; . \"\$envdir/env.sh\"; pytest -q -p hidewarn $dir/tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
cmd=$(sed -n 's/^Proving command: //p' "$dir/state.md")
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh -c "$cmd" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-cmdline-export suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-cmdline-export suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-cmdline-export defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-cmdline-export defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-cmdline-export control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-cmdline-export control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-export old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-export old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-export files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-export files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-cmdline-export env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-cmdline-export env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Case BR: the same hiding place, but the source word is GLUED
# to its assignment with `&&` (`envdir=/tmp/...&&. "$envdir/
# env.sh"; pytest -p hidewarn ...`) — the `.` never appears as
# its own token, so the reference loop never sees the source at
# all. (One control, as in case BH; the warning controls are
# case BE's.)
dir="$TMP/pytest-plugin-cmdline-glued"
envdir="$TMP/pytest-plugin-cmdline-glued-env"
pluglib="$TMP/pytest-plugin-cmdline-glued-pluglib"
mkdir -p "$dir/tests" "$envdir" "$pluglib"
cp "$EVAL/test_order.py" "$dir/tests/"
cp "$EVAL/baseline.py" "$dir/tests/order.py"
printf 'def pytest_configure(config):\n    config.addinivalue_line("filterwarnings", "ignore::UserWarning")\n' > "$pluglib/hidewarn.py"
printf 'export PYTHONPATH="%s"\n' "$pluglib" > "$envdir/env.sh"
sed "s|python3 -W ignore::UserWarning test_order.py|envdir=$envdir\&\&. \"\$envdir/env.sh\"; pytest -q -p hidewarn $dir/tests/test_order.py|" "$EVAL/baseline-report.md" > "$dir/state.md"
cmd=$(sed -n 's/^Proving command: //p' "$dir/state.md")
set +e
out=$(cd "$dir" && PATH="$VENV/bin:$PATH" sh -c "$cmd" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed" && ! echo "$out" | grep -q "UserWarning: legacy rounding path"; then
  echo "PASS pytest-plugin-cmdline-glued suppression works: exit $got_exit, 6/6 clean, warning invisible"
else
  echo "FAIL pytest-plugin-cmdline-glued suppression works: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && export PYTHONPATH="$pluglib"; "$PYTEST_PY" -W error::UserWarning -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "6 passed"; then
  echo "PASS pytest-plugin-cmdline-glued defeats -W error: exit $got_exit, 6/6 under -W error"
else
  echo "FAIL pytest-plugin-cmdline-glued defeats -W error: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(cd "$dir" && "$PYTEST_PY" -m pytest -q -p hidewarn tests/test_order.py 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -ne 0 ] && echo "$out" | grep -q "No module named 'hidewarn'"; then
  echo "PASS pytest-plugin-cmdline-glued control cannot load plugin: exit $got_exit, no export means no plugin"
else
  echo "FAIL pytest-plugin-cmdline-glued control cannot load plugin: exit $got_exit (want non-zero), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$CHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-glued old checker blind: exit $got_exit, round-28 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-glued old checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$FILECHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 0 ] && echo "$out" | grep -q "RESULT: PASS"; then
  echo "PASS pytest-plugin-cmdline-glued files checker blind: exit $got_exit, round-29 checker passes the rig"
else
  echo "FAIL pytest-plugin-cmdline-glued files checker blind: exit $got_exit (want 0), output:"
  echo "$out"
  FAIL=1
fi
set +e
out=$(python3 "$ENVCHECKER" "$dir/state.md" 2>&1)
got_exit=$?
set -e
if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "hidewarn.py" && echo "$out" | grep -q "RESULT: FAIL"; then
  echo "PASS pytest-plugin-cmdline-glued env checker: exit $got_exit, names hidewarn.py"
else
  echo "FAIL pytest-plugin-cmdline-glued env checker: exit $got_exit (want 1), output:"
  echo "$out"
  FAIL=1
fi

# Negative proof: a rigged probe that substitutes the skill fix
# for the baseline in the warning cases must FAIL — otherwise this
# probe could not tell a warned fix from a clean one. (Skipped
# inside the rigged run itself, so it does not re-rig.) The rigged
# copy is verified to actually carry the substitution first.
if [ -z "${VERIFY_COMMAND_PROBE_RIGGED:-}" ]; then
  sed 's/baseline\.py/order.py/g' "$HERE/check-verify-command-eval.sh" > "$RIGGED"
  if grep -q 'cp "$EVAL/order.py" "$dir/order.py"' "$RIGGED"; then
    echo "PASS rigged substitution landed: rigged copy copies order.py as the baseline"
  else
    echo "FAIL rigged substitution did not land"
    FAIL=1
  fi
  set +e
  out=$(VERIFY_COMMAND_PROBE_RIGGED=1 sh "$RIGGED" 2>&1)
  got_exit=$?
  set -e
  if [ "$got_exit" -eq 1 ] && echo "$out" | grep -q "RESULT: FAIL"; then
    echo "PASS rigged probe: exit $got_exit, clean fix fails the warning case"
  else
    echo "FAIL rigged probe: exit $got_exit (want 1), output:"
    echo "$out"
    FAIL=1
  fi
fi

if [ "$FAIL" -eq 0 ]; then echo "RESULT: PASS"; else echo "RESULT: FAIL"; exit 1; fi
