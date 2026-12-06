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

Round 47 closes the next layer: the round-46 checker expands
`$VAR` in a sourced-file path from the assignments at the front
of the SAME command line, and the round-45 checker expands it
from the assignments above it in the SAME script — but a
variable set by the CALLER's leading assignment to a LAUNCHER
script (`envdir=/tmp/x sh run-tests.sh`, where run-tests.sh
sources `"$envdir/env.sh"`) is in neither place: the shell
passes the assignment as environment to the child script, so
the shell expands it, while the checker's script-body expansion
uses only script-local assignments and the file is never
followed. The sibling spelling is the outer assignment into a
`-c` string (`envdir=/tmp/x sh -c '. "$envdir/env.sh"; pytest
...'`), where the `-c` recursion starts with an empty
environment. Both shapes were verified live this round to pass
all three older checkers (exit 0 on every rig state file), run
6/6 clean, and defeat even `-W error` (interpreter spelling),
while the no-export control fails to import the plugin (exit 4,
`No module named 'hidewarn'`) — proving the plugin resolves
ONLY through the sourced-file PYTHONPATH. This checker now
carries a variable environment down through every call
boundary — command line to launcher script, command line to
`-c` string, script to chained script, script to sourced file,
script to make recipe and `-c` string — layered under each
level's own assignments, so a sourced-file path inside a
launched script expands from what its caller set. A variable
set only in the CALLING shell is still not on the proving-
command line at all and stays a known limit, like an installed
entry-point plugin; a variable only a SOURCED file sets (a
sourced file's assignments are not in the calling script's
body) stays blind too — the next rung, recorded for round 48.
A plugin name that resolves nowhere is still skipped, not
failed (installed entry-point plugin).

Round 49 closes the next layer: the round-48 checker collects
the variable assignments a sourced file sets and layers them
into the environment in force at each later reference — but it
stores each assignment's VALUE literally and never re-expands
it. A variable whose VALUE itself contains a `$VAR`
(`setenv.sh` sets `base=/tmp/x` and then `envdir="$base/env"`)
is stored as the literal `$base/env`, so a later
`"$envdir/env.sh"` expands to `$base/env/env.sh` and fails to
resolve, and the file is never followed — while the shell
expands the value when the assignment runs, so the run works
and a `-p` plugin resolving only through its PYTHONPATH is
never scanned. All three shapes were verified live this round
to pass all three older checkers (exit 0 on every rig state
file): the nested spelling (a launcher script sources the
file that sets both), the command-line spelling (the same pair
sourced from the proving command line itself), and the
transitive spelling (the command line sets `base` and sources
a file that sets `envdir="$base/env"` and sources through it).
All three run 6/6 clean and defeat even `-W error`
(interpreter spelling), while the no-export control fails to
import the plugin (exit 4, `No module named 'hidewarn'`).
This checker now expands `$VAR` in an assignment's VALUE
against the environment in force at that assignment — the
caller's variables, the script's own earlier assignments, and
the assignments of files sourced earlier, in position order —
the way the shell's own assignment does, so a value built from
another variable resolves to the path the shell actually uses.
A variable set only in the CALLING shell is still not on the
proving-command line at all and stays a known limit, like an
installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 50 closes the next layer: the round-49 checker expands
`$VAR` in an assignment's VALUE against the environment in force
at that assignment — but the PYTHONPATH capture itself
(NESTED_PYTHONPATH) is a different code path, and it stores the
value literally and never expands it. A wrapper script or
sourced file that sets `PYTHONPATH="$base/lib"` — where base is
set by the script's own earlier assignment, by a file it
sourced earlier, or by the proving command line that launched
it — collects the directory as the literal `$base/lib`, which
never resolves, so a `-p` plugin inside it is never scanned.
All four shapes were verified live this round to pass all three
older checkers (exit 0 on every rig state file): the nested
spelling (a launcher script sets base, then
`PYTHONPATH="$base/pluglib"`, then runs pytest); the
command-line spelling (the proving command sources a file that
sets both); the transitive spelling (the command line sets base
and a sourced file sets `PYTHONPATH="$base/pluglib"` from it);
and the sourced-then-used spelling (a launcher sources a file
that sets base, then sets `PYTHONPATH="$base/pluglib"` itself).
All four run 6/6 clean and defeat even `-W error`
(interpreter spelling), while the no-export control fails to
import the plugin (exit 4, `No module named 'hidewarn'`). This
checker now expands `$VAR` in a PYTHONPATH value against the
environment in force at that assignment — the caller's
variables, the script's own earlier assignments, and the
assignments of files sourced earlier, in position order — the
way the shell's own assignment does. A variable set only in the
CALLING shell is still not on the proving-command line at all
and stays a known limit, like an installed entry-point plugin.
A plugin name that resolves nowhere is still skipped, not
failed (installed entry-point plugin).

Round 51 closes the next layer: the round-50 checker expands
`$VAR` in a PYTHONPATH value and in an assignment's value — but
the plugin NAME itself is a different code path, and
`plugin_module_names` takes the token after `-p` literally. A
proving command or launcher script that carries the name in a
variable (`plugin=hidewarn; pytest -q -p $plugin ...`, or the
glued `-p$plugin`, or the braced `-p ${plugin}`) looks for a
module literally named `$plugin`, which resolves nowhere, so
the plugin is never scanned — while the shell expands the name
and loads the plugin from the PYTHONPATH directory. All six
shapes were verified live this round to pass all three older
checkers (exit 0 on every rig state file): the command-line
spelling (the proving command sets the variable itself); the
launcher-script spelling (a script sets it, then runs pytest
with it); the transitive spelling (the command line sets it
and a sourced file sets the PYTHONPATH); the
sourced-then-used spelling (a launcher sources a file that
sets it, then runs pytest with it); the glued spelling
(`-p$plugin`); and the braced spelling (`-p ${plugin}`). All
six run 6/6 clean and defeat even `-W error` (interpreter
spelling), while the no-export control fails to import the
plugin (exit 4, `No module named 'hidewarn'`). This checker
now expands `$VAR` / `${VAR}` in a `-p` plugin name against
the environment in force at the pytest run — the command
line's leading assignments (layered with what its sourced
files set) or the script's assignments above that line
(including what its sourced files set), in position order —
the way the shell's own expansion does. A name whose variable
is set only in the CALLING shell is still not on the
proving-command line at all and stays a known limit, like an
installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 52 closes the next layer: the round-51 checker expands
`$VAR` in a `-p` plugin NAME on the command line — but a
`pytest_plugins` name in a conftest.py is a different code
path, and `plugin_module_names` only matches string literals
there. A conftest that carries the name in a PYTHON variable
(`PLUGIN = "hidewarn"; pytest_plugins = PLUGIN`, or
`pytest_plugins = [PLUGIN]`) collects no name at all, so the
plugin is never scanned — while pytest loads it from beside
the conftest and its hook hides the warning. All six shapes
were verified live this round to pass all three older
checkers (exit 0 on every rig state file): the bare single
name; the bare name in a list; the bare name in a tuple; the
chained spelling (a name assigned from another name); the
single-quoted literal; and the mixed sequence (a bare name
beside a second, real, non-suppressing plugin). All six run
6/6 clean and defeat even `-W error` (interpreter spelling),
while the no-conftest control shows `6 passed, 6 warnings`
and fails 6/6 under `-W error`. (A mixed sequence with an
unresolvable literal was tried first and does NOT reproduce:
pytest fails the whole run with exit 4 importing the missing
name, so it hides nothing — the genuine mixed shape needs the
second name to resolve.) This checker now resolves a bare
`pytest_plugins` name from the conftest's own simple
assignments above that line — the way Python's own execution
does — including a name assigned from another name, and
including a sequence that spans lines. A name with no
assignment above it stays a known limit, like an installed
entry-point plugin. A plugin name that resolves nowhere is
still skipped, not failed (installed entry-point plugin).

Round 53 closes the next layer: the round-52 checker resolves
a `pytest_plugins` name from the conftest's own assignments —
but a name IMPORTED from a sibling module is a different code
path, and the resolver reads only the conftest file itself. A
conftest that carries the name in another module (`from
plugnames import PLUGIN; pytest_plugins = PLUGIN`, or
`pytest_plugins = plugnames.PLUGIN` after `import plugnames`)
collects no name at all, so the plugin is never scanned —
while pytest imports the module from beside the conftest and
its hook hides the warning. All six shapes were verified live
this round to pass all three older checkers (exit 0 on every
rig state file): the from-import bare single name; the
from-import bare name in a list; the plain import with dotted
attribute access; the from-import with an alias; the chained
spelling (a conftest-local name assigned from an imported
name); and the mixed sequence (an imported name beside a
second, real, non-suppressing plugin). All six run 6/6 clean
and defeat even `-W error` (interpreter spelling), while the
no-conftest control shows `6 passed, 6 warnings` and fails 6/6
under `-W error`. This checker now follows `from X import
NAME` and `import X` lines in a conftest to the sibling
module beside it and resolves the imported name from that
module's own simple assignments — in line order, the way
Python's own execution does, up to MAX_DEPTH with a visited
set so an import cycle terminates. A name imported from a
module that resolves nowhere, a star import, a parenthesized
import spanning lines, and a two-level attribute (`a.b.NAME`)
stay known limits, like an installed entry-point plugin. A
plugin name that resolves nowhere is still skipped, not
failed (installed entry-point plugin).

Round 54 closes the next layer: the round-53 checker follows
named imports (`from X import NAME`, `import X`) to the sibling
module beside a conftest — but a STAR import (`from plugnames
import *`) binds no named import at all, so a conftest that
carries the plugin name that way (`from plugnames import *;
pytest_plugins = PLUGIN`) collects nothing and the plugin is
never scanned — while pytest binds the module's public names
into the conftest namespace and loads the plugin from beside
the conftest, and its hook hides the warning. All six shapes
were verified live this round to pass all three older
checkers (exit 0 on every rig state file): the star import
with a bare single name; the star import with a bare name in
a list; the star import with a bare name in a tuple; the
chained spelling (a conftest-local name assigned from a
star-imported name); the mixed sequence (a star-imported name
beside a second, real, non-suppressing plugin); and the star
import from a package (`from pkg import *`, the name living
in `pkg/__init__.py`). All six run 6/6 clean and defeat even
`-W error` (interpreter spelling), while the no-conftest
control shows `6 passed, 6 warnings` and fails 6/6 under
`-W error`. This checker now follows `from X import *` by
binding the module's public names into the conftest — those
in `__all__` when the module defines one, else every name
not starting with an underscore — the way Python's own
execution does, in line order and up to MAX_DEPTH with a
visited set so an import cycle terminates. A name imported
from a module that resolves nowhere, a parenthesized import
spanning lines, and a two-level attribute (`a.b.NAME`) stay
known limits, like an installed entry-point plugin. A plugin
name that resolves nowhere is still skipped, not failed
(installed entry-point plugin).

Round 55 closes the next layer: the round-54 checker follows
`from X import NAME` (and `from X import *`) to the sibling
module beside a conftest — but it reads the import LINE only,
so a PARENTHESIZED import spanning lines (`from plugnames
import (\n    PLUGIN,\n)`) leaves the name on a continuation
line the reader never sees, and the plugin is never scanned —
while pytest parses the whole parenthesized list and loads the
plugin from beside the conftest, and its hook hides the
warning. All six shapes were verified live this round to pass
all three older checkers (exit 0 on every rig state file):
the parenthesized import with a bare single name; the
parenthesized import with a bare name in a list; the
parenthesized import with a bare name in a tuple; the chained
spelling (a conftest-local name assigned from a
parenthesized-imported name); the mixed sequence (a
parenthesized-imported name beside a second, real,
non-suppressing plugin); and the parenthesized import with an
alias inside the parens (`PLUGIN as P`). All six run 6/6 clean
and defeat even `-W error` (interpreter spelling), while the
no-conftest control shows `6 passed, 6 warnings` and fails 6/6
under `-W error`. This checker now gathers a parenthesized
import's continuation lines until the parens balance — the way
Python's own execution does, stripping a comment off each line
first so a `#` on the opening line does not swallow the names
below it — in line order and up to MAX_DEPTH with a visited
set so an import cycle terminates. A name imported from a
module that resolves nowhere and a two-level attribute
(`a.b.NAME`) stay known limits, like an installed entry-point
plugin. A plugin name that resolves nowhere is still skipped,
not failed (installed entry-point plugin).

Round 56 closes the next layer: the round-55 checker follows
`from X import NAME` and `import X` to the sibling module beside
a conftest — but it resolves a dotted name ONE level only
(CONFTEST_DOTTED), so a TWO-LEVEL attribute (`plugnames.sub.
PLUGIN` after `import plugnames.sub`) collects nothing and the
plugin is never scanned — while pytest binds the package, walks
the submodule, and loads the plugin from beside the conftest,
and its hook hides the warning. All six shapes were verified
live this round to pass all three older checkers (exit 0 on
every rig state file): the two-level attribute with a bare
single name; the two-level attribute with a bare name in a
list; the two-level attribute with a bare name in a tuple; the
chained spelling (a conftest-local name assigned from a
two-level attribute); the mixed sequence (a two-level name
beside a second, real, non-suppressing plugin); and the dotted
import with an alias (`import plugnames.sub as ps`,
`pytest_plugins = ps.PLUGIN`). All six run 6/6 clean and
defeat even `-W error` (interpreter spelling), while the
no-conftest control shows `6 passed, 6 warnings` and fails 6/6
under `-W error`. This checker now walks a dotted name through
the module chain — each intermediate segment a nested module
dict, the last a string value — the way Python's own execution
does, in line order and up to MAX_DEPTH with a visited set so
an import cycle terminates. `import a.b` registers the
submodule under its package (the package's own `__init__`
assigns live beside the submodule entry), and `import a.b as
c` binds the alias to the submodule itself. A name imported
from a module that resolves nowhere stays a known limit, like
an installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 57 closes the next layer: the round-56 checker follows
`from X import NAME` to the sibling module beside a conftest —
but it binds the imported name from the module's OWN
assignments only, so a SUBMODULE bound by a from-import
(`from plugnames import sub; pytest_plugins = sub.PLUGIN`)
collects nothing — `sub` is no assignment in the package's
`__init__`, so the resolver binds None and the plugin is never
scanned — while Python's import system, finding no such
attribute, loads `plugnames.sub` and binds the submodule, and
its hook hides the warning. All six shapes were verified live
this round to pass all three older checkers (exit 0 on every
rig state file): the submodule from-import with a bare single
name; the submodule from-import with a bare name in a list; the
submodule from-import with a bare name in a tuple; the chained
spelling (a conftest-local name assigned from a submodule
attribute); the mixed sequence (a submodule name beside a
second, real, non-suppressing plugin); and the submodule
from-import with an alias (`from plugnames import sub as s`,
`pytest_plugins = s.PLUGIN`). All six run 6/6 clean and
defeat even `-W error` (interpreter spelling), while the
no-conftest control shows `6 passed, 6 warnings` and fails 6/6
under `-W error`. This checker now falls back to the submodule
file when the imported name carries no assignment in the
module — an assignment wins when one exists, the way Python's
own execution does — in line order and up to MAX_DEPTH with a
visited set so an import cycle terminates. A name imported
from a module that resolves nowhere stays a known limit, like
an installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 58 closes the next layer: the round-57 checker follows
static import statements only, so a module bound by a DYNAMIC
import (`import importlib; mod =
importlib.import_module("plugnames.sub"); pytest_plugins =
mod.PLUGIN`) collects nothing — no `import` line names the
submodule, so the resolver never walks it — while Python loads
the submodule at runtime and its hook hides the warning. All
seven shapes were verified live this round to pass all three
older checkers (exit 0 on every rig state file): the dynamic
import with a bare single name; the dynamic import with a bare
name in a list; the dynamic import with a bare name in a tuple;
the chained spelling (a conftest-local name assigned from the
dynamically imported module's attribute); the mixed sequence (a
module attribute beside a second, real, non-suppressing
plugin); the dynamic import through an aliased importlib
(`import importlib as il`, `mod =
il.import_module("plugnames.sub")`); and the dynamic import
through a from-imported import_module (`from importlib import
import_module`, `mod = import_module("plugnames.sub")`). All
seven run 6/6 clean and defeat even `-W error` (interpreter
spelling), while the no-conftest control shows `6 passed, 6
warnings` and fails 6/6 under `-W error`. This checker now
follows an `importlib.import_module(...)` call — through the
module name, an alias, or a from-imported `import_module` —
by walking the loaded module's file and registering its
assignments under the local name, in line order and up to
MAX_DEPTH with a visited set so an import cycle terminates. A
call with a non-literal argument, or through a name that is
not importlib, stays unresolved, not failed. A name imported
from a module that resolves nowhere stays a known limit, like
an installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 59 closes the next layer: the round-58 checker follows
static import statements and `importlib.import_module` calls
only, so a module bound by the `__import__` BUILTIN (`mod =
__import__("plugnames.sub", fromlist=["PLUGIN"]);
pytest_plugins = mod.PLUGIN`) collects nothing — no `import`
line names the submodule and no `importlib` call loads it,
while Python loads the submodule at runtime and its hook hides
the warning. All eight shapes were verified live this round to
pass all three older checkers (exit 0 on every rig state
file): the `__import__` call with a fromlist and a bare single
name; the same call with a bare name in a list; the same call
with a bare name in a tuple; the chained spelling (a
conftest-local name assigned from the dynamically imported
module's attribute); the mixed sequence (a module attribute
beside a second, real, non-suppressing plugin); the
4-positional form (`__import__("plugnames.sub", globals(),
locals(), ["PLUGIN"])`, whose 4th positional argument IS the
fromlist); the call through a from-imported alias (`from
builtins import __import__ as imp`); and the call through the
builtins module (`import builtins`,
`builtins.__import__(...)`). All eight run 6/6 clean and
defeat even `-W error` (interpreter spelling), while the
no-conftest control shows `6 passed, 6 warnings` and fails 6/6
under `-W error`. This checker now follows a `__import__(...)`
call — bare (it is a builtin, so it needs no import), through
a from-imported alias, or through `builtins.__import__` — by
walking the loaded module's file and registering its
assignments under the local name, in line order and up to
MAX_DEPTH with a visited set so an import cycle terminates. A
non-empty fromlist (keyword, or the 4th positional argument)
makes the call return the named module itself; without one it
returns the TOP package, the way Python's own execution does,
so the checker registers the top package's assignments
instead. A call with a non-literal module name, a variable
fromlist, or a module name passed by keyword stays unresolved,
not failed. A name imported from a module that resolves
nowhere stays a known limit, like an installed entry-point
plugin. A plugin name that resolves nowhere is still skipped,
not failed (installed entry-point plugin).

Round 60 closes the next layer: the round-59 helper matches
the module name as the first POSITIONAL argument only, so a
module bound by a `__import__` call whose name arrives as the
`name=` KEYWORD (`mod = __import__(name="plugnames.sub",
fromlist=["PLUGIN"]); pytest_plugins = mod.PLUGIN`) collects
nothing — the name sits in a keyword argument, not in the
first position, while Python loads the submodule at runtime
and its hook hides the warning. All nine shapes were verified
live this round to pass all three older checkers (exit 0 on
every rig state file): the keyword name with a fromlist and a
bare single name; the same call with a bare name in a list;
the same call with a bare name in a tuple; the chained
spelling (a conftest-local name assigned from the dynamically
imported module's attribute); the mixed sequence (a module
attribute beside a second, real, non-suppressing plugin); the
call through a from-imported alias (`from builtins import
__import__ as imp`); the call through the builtins module
(`import builtins`, `builtins.__import__(...)`); the keywords
in the other order (`fromlist=[...], name="..."` — keyword
arguments may come in any order); and the call with the other
keywords present too (`globals=globals(),
locals=locals()`, as keywords beside the name). All nine run
6/6 clean and defeat even `-W error` (interpreter spelling),
while the no-conftest control shows `6 passed, 6 warnings`
and fails 6/6 under `-W error`. This checker now parses a
`__import__(...)` call's whole argument tail — positionals
and keywords split on top-level commas — so the module name
may arrive as the first positional argument OR as the `name=`
keyword, in any keyword order and beside the other keywords.
A non-empty fromlist (keyword, or the 4th positional argument)
makes the call return the named module itself; without one it
returns the TOP package, the way Python's own execution does,
so the checker registers the top package's assignments
instead. A call with a non-literal module name, a variable
fromlist, a level that is not the literal 0, or a keyword
name beside positional arguments (a TypeError at runtime)
stays unresolved, not failed. A keyword name followed by
positional arguments is a SyntaxError in Python, so there is
no keyword-name + positional-fromlist shape. A name imported
from a module that resolves nowhere stays a known limit, like
an installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 61 closes the next layer: the round-60 helper reads a
conftest ONE LINE at a time, so a `__import__` call SPANNING
MULTIPLE LINES (`mod = __import__(\n    name="plugnames.sub",\n    fromlist=["PLUGIN"])`) never
matches — the closing paren sits on a later line, while Python
loads the submodule at runtime and its hook hides the warning.
All eight shapes were verified live this round to pass all
three older checkers (exit 0 on every rig state file): the
multi-line keyword-name call with a bare single name; the
multi-line positional-name call (all positionals across
lines); the name positional on the opening line with the
fromlist on a later line; the multi-line call through a
from-imported alias (`from builtins import __import__ as
imp`); the multi-line call through the builtins module
(`import builtins`, `builtins.__import__(...)`); the chained
spelling (a conftest-local name assigned from the
multi-line call's attribute); the mixed sequence (a module
attribute beside a second, real, non-suppressing plugin); and
the multi-line `importlib.import_module(...)` call, closed by
the same gather. All eight run 6/6 clean and defeat even `-W
error` (interpreter spelling), while the no-conftest control
shows `6 passed, 6 warnings` and fails 6/6 under `-W error`.
This checker now gathers a dynamic-import call's continuation
lines until the parens balance — the way the pytest_plugins
sequence and the round-55 parenthesized import do, stripping
a comment off each line first so a `#` on the opening line
does not swallow the arguments below it — but only for a call
to a known dynamic-import receiver, so any other multi-line
assignment is left alone the way it was. A call with a
non-literal module name, a variable fromlist, or a level that
is not the literal 0 stays unresolved, not failed. A
multi-line call with no fromlist returns the top package, so
`mod.PLUGIN` is an AttributeError at runtime and is not bound
— while the same call with the plugin name in the package's
own `__init__` suppresses live and is caught. A name imported
from a module that resolves nowhere stays a known limit, like
an installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 62 closes the next layer: the round-61 gather fires only
for a KNOWN receiver name, so a dynamic-import receiver obtained
at runtime through `getattr` (`mod = getattr(builtins,
"__import__")("plugnames.sub", fromlist=["PLUGIN"]);
pytest_plugins = mod.PLUGIN`) is never recognised — the receiver
is a value, not a name — while Python calls the builtin at
runtime and its hook hides the warning. All eight shapes were
verified live this round to pass all three older checkers (exit
0 on every rig state file): the getattr receiver with a
positional name and a fromlist and a bare single name; the same
call with the name as the `name=` keyword; the getattr receiver
on the opening line with the outer call spanning lines; the
getattr call itself spanning lines; the getattr receiver for
`importlib.import_module`; the chained spelling (a
conftest-local name assigned from the dynamically imported
module's attribute); the mixed sequence (a module attribute
beside a second, real, non-suppressing plugin); and the getattr
receiver through an aliased builtins module (`import builtins
as b`). All eight run 6/6 clean and defeat even `-W error`
(interpreter spelling), while the no-conftest control shows `6
passed, 6 warnings` and fails 6/6 under `-W error`. This
checker now gathers a `getattr(` call's continuation lines
until the parens balance too — the gathered lines are part of
the same assignment expression, so no later statement can be
swallowed — and rewrites a `getattr(<module>, "<attr>")(...)`
call through the module the object names, so it rides the
round-58/59 parsing unchanged, including the keyword-name,
fromlist and level rules and the top-package branch. The object
must be a bare name bound to the builtins module for
`__import__` or to the importlib module for `import_module`;
a variable attribute name, a keyword attribute, a default
argument, an object that is not a bare imported module name,
or a call with a non-literal module name, a variable fromlist,
or a level that is not the literal 0 stays unresolved, not
failed. A getattr call with no fromlist returns the top
package, so `mod.PLUGIN` is an AttributeError at runtime and
is not bound — while the same call with the plugin name in the
package's own `__init__` suppresses live and is caught. A name
imported from a module that resolves nowhere stays a known
limit, like an installed entry-point plugin. A plugin name
that resolves nowhere is still skipped, not failed (installed
entry-point plugin).

Round 63 closes the next layer: the round-62 rewrite matches
the two-argument form only, so a `getattr` receiver carrying a
DEFAULT argument (`mod = getattr(builtins, "__import__",
None)("plugnames.sub", fromlist=["PLUGIN"]);
pytest_plugins = mod.PLUGIN`) is never recognised — the third
argument breaks the match — while Python returns the builtin
at runtime (the attribute exists, so the default is never
consulted) and its hook hides the warning. All nine shapes
were verified live this round to pass all three older checkers
(exit 0 on every rig state file): the getattr receiver with a
positional `None` default and a fromlist and a bare single
name; the same call with the name as the `name=` keyword; the
getattr receiver with a default on the opening line with the
outer call spanning lines; the getattr call itself spanning
lines, with a default; the getattr receiver with a default for
`importlib.import_module`; the chained spelling (a
conftest-local name assigned from the dynamically imported
module's attribute); the mixed sequence (a module attribute
beside a second, real, non-suppressing plugin); the getattr
receiver with a default through an aliased builtins module
(`import builtins as b`); and the getattr receiver with a
non-`None` literal default (`"fallback"`). All nine run 6/6
clean and defeat even `-W error` (interpreter spelling),
while the no-conftest control shows `6 passed, 6 warnings`
and fails 6/6 under `-W error`. This checker now accepts an
optional literal default argument in the `getattr(<module>,
"<attr>"[, <default>])(...)` rewrite — positional only, the
value ignored — so it rides the round-58/59 parsing unchanged,
including the keyword-name, fromlist and level rules and the
top-package branch. A variable default stays unresolved, not
failed: its value cannot be known statically, and evaluating
it could itself raise. A `default=` keyword stays unresolved
too — `getattr` takes no keyword arguments at runtime, a
TypeError verified live this round, so the spelling is no
suppression at all. A name imported from a module that
resolves nowhere stays a known limit, like an installed
entry-point plugin. A plugin name that resolves nowhere is
still skipped, not failed (installed entry-point plugin).

Round 64 closes the next layer: the round-63 rewrite matches
a `getattr(...)` call in the same assignment expression only,
so a dynamic-import receiver ASSIGNED TO A NAME FIRST (`imp =
getattr(builtins, "__import__"); mod =
imp("plugnames.sub", fromlist=["PLUGIN"])`) is never
recognised — the receiver is bound to a name and called on a
later line — while Python calls the builtin at runtime and
its hook hides the warning. All ten shapes were verified live
this round to pass all three older checkers (exit 0 on every
rig state file): the named receiver with a fromlist and a
bare single name; the same call with the name as the `name=`
keyword; the named receiver with a bare name in a list; the
named receiver with a bare name in a tuple; the chained
spelling (a conftest-local name assigned from the dynamically
imported module's attribute); the mixed sequence (a module
attribute beside a second, real, non-suppressing plugin);
the named receiver with a default argument; the named receiver
for `importlib.import_module`; the named receiver through an
aliased builtins module (`import builtins as b`); and the
receiver assignment itself spanning lines. All ten run 6/6
clean and defeat even `-W error` (interpreter spelling),
while the no-conftest control shows `6 passed, 6 warnings`
and fails 6/6 under `-W error`. This checker now registers a
local name bound by a bare `getattr(<module>,
"<attr>"[, <default>])` call as a dynamic-import receiver
alias, so a later call through that name rides the round-58/59
parsing unchanged, including the keyword-name, fromlist and
level rules and the top-package branch. A variable default, a
`default=` keyword, a variable attribute name, an object that
is not a bare imported module name, or a receiver assigned
AFTER its call stays unresolved, not failed. A name imported
from a module that resolves nowhere stays a known limit, like
an installed entry-point plugin. A plugin name that resolves
nowhere is still skipped, not failed (installed entry-point
plugin).

Round 65 closes the next layer: the round-59 machinery handles
`builtins.__import__(...)` called directly, and round 64
registers names bound by a bare `getattr` call, but a
dynamic-import receiver BOUND BY DIRECT ATTRIBUTE ACCESS (`imp
= builtins.__import__; mod = imp("plugnames.sub",
fromlist=["PLUGIN"])`) is recognised by neither — the receiver
is bound to a name and called on a later line — while Python
binds the builtin at runtime and its hook hides the warning.
All ten shapes were verified live this round to pass all three
older checkers (exit 0 on every rig state file): the direct-attr
receiver with a fromlist and a bare single name; the same call
with the name as the `name=` keyword; the direct-attr receiver
with a bare name in a list; the direct-attr receiver with a
bare name in a tuple; the chained spelling (a conftest-local
name assigned from the dynamically imported module's
attribute); the mixed sequence (a module attribute beside a
second, real, non-suppressing plugin); the direct-attr receiver
for `importlib.import_module`; the direct-attr receiver through
an aliased builtins module (`import builtins as b`); the
parenthesized receiver (`imp = (builtins.__import__)`); and
the direct-attr receiver call spanning lines with a comment on
the opening line. All ten run 6/6 clean and defeat even `-W
error` (interpreter spelling), while the no-conftest control
shows `6 passed, 6 warnings` and fails 6/6 under `-W error`.
(A bare dot at end of line is a SyntaxError in Python —
verified live this round — so no spanning-lines receiver shape
exists for this spelling.) This checker now registers a local
name bound by a bare dotted attribute access (`builtins.__import__`
/ `importlib.import_module`, optionally parenthesized) as a
dynamic-import receiver alias, so a later call through that
name rides the round-58/59 parsing unchanged, including the
keyword-name, fromlist and level rules and the top-package
branch. An attribute that is not `__import__` /
`import_module`, a chained access (`builtins.__import__.__call__`),
an object that is not a bare imported module name, or a
receiver assigned AFTER its call stays unresolved, not failed.
A name imported from a module that resolves nowhere stays a
known limit, like an installed entry-point plugin. A plugin
name that resolves nowhere is still skipped, not failed
(installed entry-point plugin).

Round 66 closes the next layer: the round-65 fix matches exactly
one dotted segment (`imp = builtins.__import__`), so a
dynamic-import receiver BOUND BY A CHAINED ATTRIBUTE ACCESS (`imp
= builtins.__import__.__call__; mod = imp("plugnames.sub",
fromlist=["PLUGIN"])`) is recognised by neither — the receiver
is bound to a name and called on a later line — while Python
calls the builtin through its `__call__` at runtime and its hook
hides the warning. All twelve shapes were verified live this
round to pass all three older checkers (exit 0 on every rig
state file): the chained-attr receiver with a fromlist and a
bare single name; the same call with the name as the `name=`
keyword; the chained-attr receiver with a bare name in a list;
the chained-attr receiver with a bare name in a tuple; the
chained spelling (a conftest-local name assigned from the
dynamically imported module's attribute); the mixed sequence (a
module attribute beside a second, real, non-suppressing plugin);
the chained-attr receiver for `importlib.import_module`; the
chained-attr receiver through an aliased builtins module
(`import builtins as b`); the parenthesized receiver (`imp =
(builtins.__import__.__call__)`); the chained-attr receiver call
spanning lines with a comment on the opening line; the
chained-attr receiver call with all arguments positional; and
the DOUBLE `__call__` chain (`imp =
builtins.__import__.__call__.__call__`), which binds the same
builtin again because a method-wrapper is itself callable
through `__call__`. All twelve run 6/6 clean and defeat even
`-W error` (interpreter spelling), while the no-conftest control
shows `6 passed, 6 warnings` and fails 6/6 under `-W error`.
This checker now registers a local name bound by a bare dotted
attribute access (`builtins.__import__` /
`importlib.import_module`) followed by zero or more `.__call__`
segments as a dynamic-import receiver alias, so a later call
through that name rides the round-58/59 parsing unchanged,
including the keyword-name, fromlist and level rules and the
top-package branch. A trailing attribute that is not `__call__`
(`builtins.__import__.foo` is an AttributeError at runtime), an
object that is not a bare imported module name, or a receiver
assigned AFTER its call stays unresolved, not failed. A name
imported from a module that resolves nowhere stays a known
limit, like an installed entry-point plugin. A plugin name that
resolves nowhere is still skipped, not failed (installed
entry-point plugin).

Round 67 closes the next layer: the round-64 registration
matches a bare `getattr(...)` call, and the round-66
registration matches a dotted access, so a dynamic-import
receiver BOUND BY A GETATTR CALL WITH A CHAINED `__call__`
(`imp = getattr(builtins, "__import__").__call__; mod =
imp("plugnames.sub", fromlist=["PLUGIN"])`) is recognised by
neither — the receiver is bound to a name and called on a later
line — while Python calls the builtin through its `__call__` at
runtime and its hook hides the warning. All twelve shapes were
verified live this round to pass all three older checkers (exit
0 on every rig state file): the getattr-call receiver with a
fromlist and a bare single name; the same call with the name as
the `name=` keyword; the getattr-call receiver with a bare name
in a list; the getattr-call receiver with a bare name in a
tuple; the chained spelling (a conftest-local name assigned
from the dynamically imported module's attribute); the mixed
sequence (a module attribute beside a second, real,
non-suppressing plugin); the getattr-call receiver for
`importlib.import_module`; the getattr-call receiver through an
aliased builtins module (`import builtins as b`); the
parenthesized receiver (`imp = (getattr(builtins,
"__import__").__call__)`); the getattr-call receiver call
spanning lines with a comment on the opening line; the
getattr-call receiver call with all arguments positional; and
the DOUBLE `__call__` chain (`imp = getattr(builtins,
"__import__").__call__.__call__`), which binds the same builtin
again because a method-wrapper is itself callable through
`__call__`. All twelve run 6/6 clean and defeat even `-W
error` (interpreter spelling), while the no-conftest control
shows `6 passed, 6 warnings` and fails 6/6 under `-W error`.
This checker now registers a local name bound by a bare
`getattr(<module>, "<attr>"[, <default>])` call followed by one
or more `.__call__` segments (optionally parenthesized) as a
dynamic-import receiver alias, so a later call through that
name rides the round-58/59 parsing unchanged, including the
keyword-name, fromlist and level rules and the top-package
branch. A trailing attribute that is not `__call__`
(`getattr(builtins, "__import__").__foo__` is an AttributeError
at runtime), an object that is not a bare imported module name,
or a receiver assigned AFTER its call stays unresolved, not
failed. A name imported from a module that resolves nowhere
stays a known limit, like an installed entry-point plugin. A
plugin name that resolves nowhere is still skipped, not failed
(installed entry-point plugin).

Round 68 closes the next layer: the round-62 rewrite needs `)(`
adjacent, and the round-67 registration needs the getattr call
to END the assignment, so a dynamic-import receiver called
INLINE — `mod = getattr(builtins,
"__import__").__call__("plugnames.sub",
fromlist=["PLUGIN"])` — is recognised by neither: the receiver
is called in the same assignment expression, with the `__call__`
between the getattr and the call, while Python calls the builtin
through its `__call__` at runtime and its hook hides the
warning. All twelve shapes were verified live this round to pass
all three older checkers (exit 0 on every rig state file): the
inline getattr-call receiver with a fromlist and a bare single
name; the same call with the name as the `name=` keyword; the
inline getattr-call receiver with a bare name in a list; the
inline getattr-call receiver with a bare name in a tuple; the
chained spelling (a conftest-local name assigned from the
dynamically imported module's attribute); the mixed sequence (a
module attribute beside a second, real, non-suppressing plugin);
the inline getattr-call receiver for `importlib.import_module`;
the inline getattr-call receiver through an aliased builtins
module (`import builtins as b`); the parenthesized inline
receiver (`mod = (getattr(builtins,
"__import__").__call__)(...)`); the inline getattr-call receiver
call spanning lines with a comment on the opening line; the
inline getattr-call receiver call with all arguments positional;
and the DOUBLE `__call__` chain inline (`mod =
getattr(builtins, "__import__").__call__.__call__(...)`), which
binds the same builtin again because a method-wrapper is itself
callable through `__call__`. All twelve run 6/6 clean and defeat
even `-W error` (interpreter spelling), while the no-conftest
control shows `6 passed, 6 warnings` and fails 6/6 under `-W
error`. This checker now rewrites a `getattr(<module>,
"<attr>"[, <default>])` call followed by one or more `.__call__`
segments and then a call (optionally with one balanced pair of
parens wrapping the receiver) through the module the object
names, so the call rides the round-58/59 parsing unchanged,
including the keyword-name, fromlist and level rules and the
top-package branch. A trailing attribute that is not `__call__`
(`getattr(builtins, "__import__").__foo__(...)` is an
AttributeError at runtime), an object that is not a bare
imported module name, or a variable module name stays
unresolved, not failed. A name imported from a module that
resolves nowhere stays a known limit, like an installed
entry-point plugin. A plugin name that resolves nowhere is still
skipped, not failed (installed entry-point plugin).

Round 69 closes the next layer: the round-59 machinery handles
`builtins.__import__(...)` called directly only, and the round-66
registration needs the access bound to a name, so a dynamic-import
receiver called INLINE through a DIRECT chained attribute — `mod =
builtins.__import__.__call__("plugnames.sub",
fromlist=["PLUGIN"])` — is recognised by neither: the receiver is
called in the same assignment expression, with the `__call__`
between the dotted access and the call, while Python calls the
builtin through its `__call__` at runtime and its hook hides the
warning. All twelve shapes were verified live this round to pass
all three older checkers (exit 0 on every rig state file): the
direct chained-attribute call inline with a fromlist and a bare
single name; the same call with the name as the `name=` keyword;
the direct chained-attribute call inline with a bare name in a
list; the direct chained-attribute call inline with a bare name
in a tuple; the chained spelling (a conftest-local name assigned
from the dynamically imported module's attribute); the mixed
sequence (a module attribute beside a second, real,
non-suppressing plugin); the direct chained-attribute call inline
for `importlib.import_module`; the direct chained-attribute call
inline through an aliased builtins module (`import builtins as
b`); the parenthesized inline receiver (`mod =
(builtins.__import__.__call__)(...)`); the direct
chained-attribute call inline spanning lines with a comment on
the opening line; the direct chained-attribute call inline with
all arguments positional (the fromlist as the 4th positional);
and the DOUBLE `__call__` chain inline (`mod =
builtins.__import__.__call__.__call__(...)`), which binds the
same builtin again because a method-wrapper is itself callable
through `__call__`. All twelve run 6/6 clean and defeat even
`-W error` (interpreter spelling), while the no-conftest control
shows `6 passed, 6 warnings` and fails 6/6 under `-W error`.
This checker now accepts one or more `.__call__` segments
between the receiver and the call in a direct `__import__` /
`import_module` call (optionally with one balanced pair of
parens wrapping the receiver, in either position of the
`__call__` relative to the parens), and the gather now
recognises a dotted receiver chain carrying `__call__`
segments, so a multi-line direct chained call gathers the way
a multi-line `__import__` call does. A trailing attribute that
is not `__call__` (`builtins.__import__.__foo__(...)` is an
AttributeError at runtime), an object that is not a bare
imported module name, or a variable module name stays
unresolved, not failed. A name imported from a module that
resolves nowhere stays a known limit, like an installed
entry-point plugin. A plugin name that resolves nowhere is still
skipped, not failed (installed entry-point plugin).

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


def assign_events(content):
    """(position, name, value) for each VAR=value at a line start.

    The value may be quoted; the capture is the unquoted value.
    A script's own assignments, in file order — folded into the
    environment in force at a reference point (round 48), in
    position order together with the variables its sourced files
    set, so a later assignment overrides an earlier one the way
    the shell's own assignment does.
    """
    return [(m.start(), m.group(1), m.group(2))
            for m in NESTED_ASSIGN.finditer(content)]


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
# list or a tuple of plugin module names (round 35) — or a bare
# NAME the conftest assigned above it (round 52) or imported
# from a sibling module (round 53).
CONFTEST_PLUGINS = re.compile(r"^\s*pytest_plugins\s*=\s*(.*)$")
CONFTEST_ASSIGN = re.compile(
    r"^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+?)\s*$")
CONFTEST_NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
CONFTEST_QUOTED = re.compile(r"[\"']([^\"']+)[\"']")
# `from mod import NAME` / `from mod import NAME as ALIAS` /
# `from . import mod` (round 53): the module part may carry
# leading dots (a relative import) or be absent.
CONFTEST_FROM_IMPORT = re.compile(
    r"^\s*from\s+(\.+)?([A-Za-z_][A-Za-z0-9_.]*)?\s+import\s+"
    r"(.+?)\s*$")
# `import X` / `import X as Y` (round 53): the module part may
# be dotted (`import a.b` binds `a`; `import a.b as c` binds `c`
# to the submodule itself — round 56).
CONFTEST_IMPORT = re.compile(r"^\s*import\s+(.+?)\s*$")
CONFTEST_IMPORT_ITEM = re.compile(
    r"^([A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)*)"
    r"(?:\s+as\s+([A-Za-z_][A-Za-z0-9_]*))?$")
# A module-level `__all__ = ["NAME", ...]` list (round 54): a
# star import binds only the names it lists, when it is defined.
CONFTEST_ALL = re.compile(
    r"^\s*__all__\s*=\s*[\[\(]([^\]\)]*)[\]\)]", re.M)
# `NAME = importlib.import_module("mod.path")` / `NAME =
# <alias>.import_module("mod.path")` (round 58): a DYNAMIC import
# binds the module at runtime — the static import statements the
# round-57 resolver follows never mention it. The argument must
# be a single literal string; a call with a variable, a second
# argument, or a non-literal argument stays unresolved.
# Round 69: the receiver may carry a CHAIN of `__call__`
# attributes before the call
# (`importlib.import_module.__call__(...)`) — the round-58 pattern
# matches the dotted access called directly only, so a chained
# `__call__` is never recognised, while Python calls the function
# through its `__call__` at runtime. One or more `.__call__`
# segments are accepted between the receiver and the call.
CONFTEST_IMPORT_MODULE = re.compile(
    r"^([A-Za-z_][A-Za-z0-9_]*)\.import_module"
    r"(?:\s*\.\s*__call__)*\(\s*"
    r"[\"']([^\"']+)[\"']\s*\)\s*(?:#.*)?$")
# `NAME = import_module("mod.path")` where `import_module` was
# itself from-imported from importlib (round 58): the bare call
# spelling of the same dynamic import.
# Round 69: the from-imported name may carry a CHAIN of `__call__`
# attributes before the call (`import_module.__call__(...)`) —
# the same shape as the dotted spelling, through the bare name.
CONFTEST_IMPORT_MODULE_BARE = re.compile(
    r"^([A-Za-z_][A-Za-z0-9_]*)(?:\s*\.\s*__call__)*\(\s*"
    r"[\"']([^\"']+)[\"']\s*\)\s*(?:#.*)?$")


def resolve_module_file(mod, base_dir):
    """A sibling module's file, or None.

    `mod` is a dotted module path beside the conftest
    (leading dots from a relative import are stripped — the
    file is the same either way); `<mod>.py` wins over a
    `<mod>/__init__.py` package. A module that resolves
    nowhere is an installed or stdlib module — no file to
    read, so it is skipped, not failed.
    """
    rel = mod.lstrip(".").replace(".", os.sep)
    if not rel:
        return None
    for cand in (os.path.join(base_dir, rel + ".py"),
                 os.path.join(base_dir, rel, "__init__.py")):
        if os.path.isfile(cand):
            return cand
    return None


def star_names(content, sub_assigns):
    """Names `from mod import *` binds from a module.

    When the module defines `__all__`, only the names it lists
    are bound; otherwise every public name — every assignment
    not starting with an underscore — the way Python's own
    execution does (round 54). A listed name with no assignment
    in the module binds nothing, so it is skipped, not failed.
    """
    m = CONFTEST_ALL.search(content)
    if m:
        listed = CONFTEST_QUOTED.findall(m.group(1))
        return [n for n in listed if n in sub_assigns]
    return [n for n in sub_assigns if not n.startswith("_")]


def _split_top_commas(text):
    """Split on commas that are not nested or quoted.

    The argument tail of a `__import__` call is split this way to
    find a positional fromlist (round 59): brackets, parens and
    braces nest, quotes protect commas, backslashes escape.
    """
    parts = []
    depth = 0
    quote = None
    cur = []
    i = 0
    while i < len(text):
        ch = text[i]
        if quote:
            cur.append(ch)
            if ch == "\\" and i + 1 < len(text):
                cur.append(text[i + 1])
                i += 2
                continue
            if ch == quote:
                quote = None
        elif ch in "\"'":
            quote = ch
            cur.append(ch)
        elif ch in "([{":
            depth += 1
            cur.append(ch)
        elif ch in ")]}":
            depth -= 1
            cur.append(ch)
        elif ch == "," and depth == 0:
            parts.append("".join(cur))
            cur = []
        else:
            cur.append(ch)
        i += 1
    parts.append("".join(cur))
    return parts


def _call_paren_depth(text):
    """Net open-paren depth, ignoring parens inside quotes.

    A dynamic-import call may span lines (round 61); the gather
    below needs the depth of the joined text, and a paren inside
    a string literal must not count — a module name cannot hold
    one, but the counter must not be fooled by one.
    """
    depth = 0
    quote = None
    i = 0
    while i < len(text):
        ch = text[i]
        if quote:
            if ch == "\\" and i + 1 < len(text):
                i += 2
                continue
            if ch == quote:
                quote = None
        elif ch in "\"'":
            quote = ch
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
        i += 1
    return depth


# `NAME(...)` / `builtins.__import__(...)` (round 59, deepened
# round 60): a `__import__` call. The module name may arrive as
# the first positional argument — `__import__("mod.path", ...)`
# — or as the `name=` keyword — `__import__(name="mod.path",
# ...)` — since keyword arguments may come in any order and
# beside the other keywords (globals, locals, fromlist, level);
# the argument tail is parsed, not matched as one string.
# Round 69: the receiver may carry a CHAIN of `__call__`
# attributes before the call (`builtins.__import__.__call__(...)`
# / `__import__.__call__(...)`) — the round-59 pattern matches
# exactly one dotted segment, so a two-segment chain is never
# recognised, while Python calls the builtin through its `__call__`
# at runtime. One or more `.__call__` segments are accepted between
# the receiver and the call (a method-wrapper is itself callable
# through `__call__`, so the chain may repeat). A trailing attribute
# that is not `__call__` (`builtins.__import__.__foo__(...)` is an
# AttributeError at runtime) stays unresolved.
CONFTEST_DUNDER_IMPORT = re.compile(
    r"^([A-Za-z_][A-Za-z0-9_]*)(?:\.([A-Za-z_][A-Za-z0-9_]*))?"
    r"(?:\s*\.\s*__call__)*\((.*?)\)\s*(?:#.*)?$")


def _fromlist_is_submodule(value):
    """Whether a fromlist VALUE returns the named module itself.

    A non-empty literal sequence (a list or tuple holding a
    quoted string) is a fromlist, so the call returns the named
    module; an empty literal sequence is falsy, so it returns
    the top package; a bare string is a fromlist too — non-empty
    is truthy, empty is falsy; anything else — a bare name, a
    call — is a variable fromlist the checker does not guess.
    Returns True, False, or None (unresolved).
    """
    v = value.strip()
    if re.fullmatch(r"\[\s*\]|\(\s*\)", v):
        return False
    qm = re.fullmatch(r"[\"']([^\"']*)[\"']", v)
    if qm:
        # A bare string is a fromlist too (round 59's 4th
        # positional branch treated it so): non-empty is
        # truthy, empty is falsy.
        return bool(qm.group(1))
    if v and v[0] in "[(" and CONFTEST_QUOTED.search(v):
        return True
    return None


def _level_is_zero(value):
    """Whether a level VALUE is the literal 0.

    Only the literal 0 is accepted — a nonzero level is a
    relative import, and a variable level cannot be known
    statically, so either stays unresolved.
    """
    return value.strip() == "0"


# `getattr(builtins, "__import__")(...)` / `getattr(importlib,
# "import_module")(...)` (round 62): a dynamic-import receiver
# obtained at runtime. The receiver is the VALUE of the getattr
# call, so the round-61 gather — which fires for a known
# receiver NAME — never recognises it. The attribute must be a
# literal positional string and the object a bare name bound to
# the builtins or importlib module (an alias counts); anything
# else stays unresolved. Round 63: the getattr call may carry a
# third, DEFAULT argument (`getattr(builtins, "__import__",
# None)(...)`) — the round-62 pattern matches the two-argument
# form only, so a default is never recognised. The default is
# never consulted when the attribute exists, so a literal
# default (None, a boolean, a number, a quoted string) is
# accepted positionally and ignored; a variable default stays
# unresolved — its value cannot be known statically, and
# evaluating it could itself raise — and a `default=` keyword
# stays unresolved too, because `getattr` takes no keyword
# arguments at runtime (a TypeError, verified live in round 63).
# Round 68: the getattr call may carry a CHAIN of `__call__`
# attributes before the call (`getattr(builtins,
# "__import__").__call__("plugnames.sub",
# fromlist=["PLUGIN"])`) — the round-62/63 pattern needs `)(`
# adjacent, so the `__call__` between the getattr and the call is
# never recognised, while Python calls the builtin through its
# `__call__` at runtime. One or more `.__call__` segments are
# accepted between the getattr and the call (a method-wrapper is
# itself callable through `__call__`, so the chain may repeat), as
# is one balanced pair of parens wrapping the receiver
# (`(getattr(...).__call__)(...)` or
# `(getattr(...)).__call__(...)`). A trailing attribute that is
# not `__call__` (`getattr(builtins,
# "__import__").__foo__(...)` is an AttributeError at runtime)
# stays unresolved.
_GETATTR_DEFAULT = (
    r"(?:None|True|False|-?[0-9]+(?:\.[0-9]+)?"
    r"|\"(?:[^\"\\\\]|\\\\.)*\"|'(?:[^'\\\\]|\\\\.)*')")
CONFTEST_GETATTR_DYNAMIC = re.compile(
    r"^getattr\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*,\s*"
    r"([\"'])(__import__|import_module)\2"
    r"(?:\s*,\s*" + _GETATTR_DEFAULT + r")?"
    r"\s*\)\s*(?:\.\s*__call__\s*)*\((.*?)\)"
    r"\s*(?:#.*)?$")

# `imp = getattr(builtins, "__import__")` (round 64): a
# dynamic-import receiver BOUND TO A NAME FIRST. The receiver is a
# value assigned to a local name, and the round-62/63 rewrite matches
# a `getattr(...)` call in the same assignment expression only, so a
# receiver bound to a name and called on a later line is never
# recognised. The call must be BARE — no following call — so the
# pattern anchors at the end of the (gathered) line; the inline
# `getattr(...)(...)` form does not match. The attribute must be a
# literal positional string and the object a bare name; an optional
# literal default argument (round 63) is accepted and ignored.
CONFTEST_GETATTR_RECEIVER = re.compile(
    r"^getattr\(\s*([A-Za-z_][A-Za-z0-9_]*)\s*,\s*"
    r"([\"'])(__import__|import_module)\2"
    r"(?:\s*,\s*" + _GETATTR_DEFAULT + r")?"
    r"\s*\)\s*(?:#.*)?$")


def _unwrap_receiver_parens(text):
    """One balanced paren pair wrapping a getattr receiver, removed.

    `(getattr(builtins, "__import__").__call__)(...)` and
    `(getattr(builtins, "__import__")).__call__(...)` wrap the
    receiver in one pair of parens (round 68) — the parens bind
    the same value, so the pair is stripped and the remainder
    rejoined before matching, but only when the remainder is a
    call (or a `.__call__` chain then a call); any other shape
    is returned unchanged. The match is paren-counted while
    skipping quoted strings, so a paren inside a string literal
    never closes the pair early. Only one pair is stripped —
    a doubly wrapped receiver stays unresolved.
    """
    if not text.startswith("("):
        return text
    depth = 0
    i = 0
    quote = None
    while i < len(text):
        ch = text[i]
        if quote is not None:
            if ch == "\\":
                i += 2
                continue
            if ch == quote:
                quote = None
        elif ch in "\"'":
            quote = ch
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                break
        i += 1
    if depth != 0:
        return text
    rest = text[i + 1:]
    if not re.match(r"\s*(\(\s*|\.\s*__call__)", rest):
        return text
    return text[1:i] + rest


def getattr_dynamic_call(rhs, builtins_names, importlib_names):
    """A `getattr(...)` receiver rewritten as a plain call, or None.

    `getattr(builtins, "__import__")(...)` returns the
    `__import__` builtin itself, so the call that follows is a
    `__import__` call — the way Python's own execution does
    (round 62) — and `getattr(importlib,
    "import_module")(...)` is likewise an `import_module`
    call. The rewrite spells the call through the module the
    object names (`builtins.__import__(...)` /
    `importlib.import_module(...)`), so the round-58/59
    parsers below take it unchanged — including the
    keyword-name, fromlist and level rules and the top-package
    branch. The object must be a bare name bound to the
    builtins module (`import builtins`, or its alias) for
    `__import__`, or to the importlib module for
    `import_module` — without that import the call is a
    NameError at runtime, so it stays unresolved, not failed.
    A variable attribute name, a keyword attribute, or an
    object that is not a bare imported module name stays
    unresolved too. A literal default argument (round 63) is
    accepted and ignored — the attribute exists, so the
    default is never consulted — but a variable default stays
    unresolved, and a `default=` keyword stays unresolved
    because `getattr` takes no keyword arguments at runtime.
    Round 68: the getattr call may carry a CHAIN of `__call__`
    attributes before the call (`getattr(builtins,
    "__import__").__call__(...)`) — the round-62/63 pattern
    needs `)(` adjacent, so the `__call__` between the getattr
    and the call is never recognised, while Python calls the
    builtin through its `__call__` at runtime. One or more
    `.__call__` segments are accepted between the getattr and
    the call (a method-wrapper is itself callable through
    `__call__`, so the chain may repeat), as is one balanced
    pair of parens wrapping the receiver (`(getattr(...).__call__)(...)` or
    `(getattr(...)).__call__(...)`), only when balanced. A
    trailing attribute that is not `__call__` (`getattr(builtins,
    "__import__").__foo__(...)` is an AttributeError at runtime)
    stays unresolved.
    """
    m = CONFTEST_GETATTR_DYNAMIC.match(_unwrap_receiver_parens(rhs))
    if not m:
        return None
    base, _quote, attr, tail = m.groups()
    if attr == "__import__":
        if base not in builtins_names:
            return None
    elif base not in importlib_names:
        return None
    return "%s.%s(%s)" % (base, attr, tail)


def getattr_receiver(rhs, builtins_names, importlib_names):
    """A `getattr(...)` receiver bound to a name, or None.

    `imp = getattr(builtins, "__import__")` binds the builtin to a
    local name (round 64) — the receiver is a value, not a name, and
    the round-62/63 rewrite matches a `getattr(...)` call in the same
    assignment expression only, so a receiver bound to a name and
    called on a later line is never recognised. Returns the attribute
    name (`__import__` or `import_module`) when the call is a bare
    getattr on a bare name bound to the right module, so the caller
    can register the local name as a receiver alias and a later
    `imp(...)` call rides the round-58/59 parsing unchanged. The
    object must be a bare name bound to the builtins module for
    `__import__` or to the importlib module for `import_module` —
    without that import the call is a NameError at runtime, so it
    stays unresolved, not failed. A literal default argument (round
    63) is accepted and ignored — the attribute exists, so the
    default is never consulted — but a variable default, a `default=`
    keyword, a variable attribute name, or an object that is not a
    bare imported module name stays unresolved. Round 67: the
    `getattr` call may carry a CHAIN of `__call__` attributes
    (`imp = getattr(builtins, "__import__").__call__`) — the
    round-64 registration matches a bare `getattr(...)` call only,
    and the round-66 registration matches a dotted access only, so
    a getattr value with a chained `__call__` is recognised by
    neither, while Python calls the builtin through its `__call__`
    at runtime. One or more trailing `.__call__` segments are
    stripped before matching (a method-wrapper is itself callable
    through `__call__`, so the chain may repeat), as is one pair
    of surrounding parens (`imp = (getattr(builtins,
    "__import__").__call__)` or `imp = (getattr(builtins,
    "__import__")).__call__`), only when balanced. A trailing
    attribute that is not `__call__` (`getattr(builtins,
    "__import__").__foo__` is an AttributeError at runtime) stays
    unresolved.
    """
    text = rhs.split("#", 1)[0].strip()
    # Round 67: strip one or more trailing `.__call__` segments,
    # then one balanced pair of surrounding parens, then any
    # trailing `.__call__` segments the parens wrapped — so
    # `getattr(...).__call__`, `(getattr(...).__call__)` and
    # `(getattr(...)).__call__` all match the bare-getattr
    # pattern below. A trailing attribute that is not `__call__`
    # survives the strip and fails the match, as it must.
    text = re.sub(r"(?:\s*\.\s*__call__)+\s*$", "", text)
    if text.startswith("(") and text.endswith(")"):
        text = text[1:-1].strip()
    text = re.sub(r"(?:\s*\.\s*__call__)+\s*$", "", text)
    m = CONFTEST_GETATTR_RECEIVER.match(text)
    if not m:
        return None
    base, _quote, attr = m.groups()
    if attr == "__import__":
        if base not in builtins_names:
            return None
    elif base not in importlib_names:
        return None
    return attr


# `imp = builtins.__import__` (round 65) and `imp =
# builtins.__import__.__call__` (round 66): a dynamic-import receiver
# BOUND BY DIRECT ATTRIBUTE ACCESS, optionally through a CHAIN of
# `__call__` attributes. The round-59 machinery handles
# `builtins.__import__(...)` called directly, and round 64 registers
# names bound by a bare `getattr` call, but a name bound by a plain
# attribute access is recognised by neither, so a call through it is
# never parsed — and the round-65 fix matches exactly one dotted
# segment, so a two-segment chain is recognised by neither either,
# while Python calls the builtin through its `__call__` at runtime
# and its hook hides the warning. The access must be bare — one
# dotted attribute on a bare name bound to the right module,
# followed by zero or more `.__call__` segments (a method-wrapper
# is itself callable through `__call__`, so the chain may repeat)
# — optionally wrapped in one pair of parens
# (`imp = (builtins.__import__.__call__)`); a bare dot at end
# of line is a SyntaxError in Python, so no spanning-lines receiver
# shape exists for this spelling. Any other trailing attribute is
# an AttributeError at runtime (`builtins.__import__.foo`), so it
# stays unresolved.
CONFTEST_ATTR_RECEIVER = re.compile(
    r"^([A-Za-z_][A-Za-z0-9_]*)\s*\.\s*"
    r"(__import__|import_module)((?:\s*\.\s*__call__)+)?\s*$")


def attr_receiver(rhs, builtins_names, importlib_names):
    """A `builtins.__import__` attribute access bound to a name, or None.

    `imp = builtins.__import__` binds the builtin to a local name
    (round 65) — the receiver is a value, not a name, and the
    round-59 machinery handles `builtins.__import__(...)` called
    directly only, while round 64 registers names bound by a bare
    `getattr` call only, so a receiver bound by a plain attribute
    access is recognised by neither. Round 66 extends the same
    registration to a CHAINED attribute access (`imp =
    builtins.__import__.__call__`): the round-65 fix matches exactly
    one dotted segment, so a two-segment chain is recognised by
    neither, while Python calls the builtin through its `__call__`
    at runtime. Returns the attribute name (`__import__` or
    `import_module`) when the access is a bare dotted attribute on a
    bare name bound to the right module, optionally followed by one
    or more `.__call__` segments (a method-wrapper is itself callable
    through `__call__`, so `.__call__.__call__` binds the same
    builtin again), so the caller can register the local name as a
    receiver alias and a later `imp(...)` call rides the round-58/59
    parsing unchanged. One pair of surrounding parens binds the same
    value (`imp = (builtins.__import__.__call__)`), so it is stripped
    before matching, only when balanced. The object must be a bare name
    bound to the builtins module for `__import__` or to the
    importlib module for `import_module` — without that import the
    access is a NameError at runtime, so it stays unresolved, not
    failed. An attribute that is not `__import__` /
    `import_module`, a trailing attribute that is not `__call__`
    (`builtins.__import__.foo` is an AttributeError at runtime), or
    an object that is not a bare imported module name stays
    unresolved.
    """
    text = rhs.split("#", 1)[0].strip()
    if text.startswith("(") and text.endswith(")"):
        text = text[1:-1].strip()
    m = CONFTEST_ATTR_RECEIVER.match(text)
    if not m:
        return None
    base, attr, _chain = m.groups()
    if attr == "__import__":
        if base not in builtins_names:
            return None
    elif base not in importlib_names:
        return None
    return attr


def dunder_import_target(rhs, dunder_names, builtins_names):
    """What a `__import__(...)` call returns, or None.

    `__import__` is a builtin, so the bare call needs no import
    at all; an alias comes from `from builtins import __import__
    as X`, and the dotted spelling from `import builtins`
    (round 59). The module name may arrive as the first
    positional argument OR as the `name=` keyword (round 60) —
    keyword arguments may come in any order, and the other
    keywords (globals, locals, level) may sit beside it — the
    way Python's own execution does. Returns (target,
    is_submodule) — the module the call returns: the named
    module itself when is_submodule is true, else the top
    package. With a non-empty fromlist (keyword, or the 4th
    positional argument) the call returns the named module
    itself; without one it returns the TOP package, the way
    Python's own execution does. A call whose module name is
    not a literal string, whose fromlist is a variable, whose
    level is not the literal 0, or whose receiver is not
    `__import__` stays unresolved (None). A keyword name with
    positional arguments beside it is a TypeError at runtime —
    the positional would already bind `name` — so it stays
    unresolved too. Round 69: the receiver may carry one or
    more `.__call__` segments before the call
    (`builtins.__import__.__call__(...)`, or the bare builtin
    `__import__.__call__(...)`, or a receiver alias bound by a
    plain attribute access called the same way
    `imp.__call__(...)`), optionally wrapped in one balanced
    pair of parens — the parens bind the same value, so they
    are stripped before matching, only when balanced.
    """
    m = CONFTEST_DUNDER_IMPORT.match(_unwrap_receiver_parens(rhs))
    if not m:
        return None
    recv, attr, tail = m.groups()
    if attr:
        # `builtins.__import__(...)` — the receiver must be the
        # builtins module itself.
        if attr == "__import__":
            if recv not in builtins_names:
                return None
        elif attr == "__call__" and recv in dunder_names:
            # Round 69: the bare builtin (or its from-imported
            # alias) called through its `__call__`
            # (`__import__.__call__(...)`) — the receiver is the
            # builtin itself, so the call is a `__import__` call
            # the same way `builtins.__import__.__call__(...)`
            # is. A receiver alias bound by a plain attribute
            # access rides the same branch (`imp.__call__(...)`).
            pass
        else:
            return None
    elif recv not in dunder_names:
        return None
    positionals = []
    keywords = {}
    for part in _split_top_commas(tail):
        km = re.match(r"([A-Za-z_][A-Za-z0-9_]*)\s*=(?!=)\s*(.*)$",
                      part.strip(), re.S)
        if km:
            keywords[km.group(1)] = km.group(2).strip()
        elif part.strip():
            positionals.append(part.strip())
    if "name" in keywords:
        if positionals:
            # A positional beside a `name=` keyword would
            # already bind `name` — a TypeError at runtime.
            return None
        nm = re.match(r"[\"']([^\"']+)[\"']\s*$", keywords["name"])
        if not nm:
            # A variable name — the module cannot be known
            # statically, so the call stays unresolved.
            return None
        dotted = nm.group(1)
        fromlist_idx = None
    else:
        if not positionals:
            return None
        nm = re.match(r"[\"']([^\"']+)[\"']\s*$", positionals[0])
        if not nm:
            return None
        dotted = nm.group(1)
        fromlist_idx = 3
    top = dotted.split(".")[0]
    if "fromlist" in keywords:
        sub = _fromlist_is_submodule(keywords["fromlist"])
        if sub is None:
            return None
        is_sub = sub
    elif fromlist_idx is not None and len(positionals) > fromlist_idx:
        sub = _fromlist_is_submodule(positionals[fromlist_idx])
        if sub is None:
            return None
        is_sub = sub
    else:
        is_sub = False
    # A nonzero level is a relative import — the call does not
    # resolve the way the absolute form does — and a variable
    # level cannot be known statically.
    if "level" in keywords:
        if not _level_is_zero(keywords["level"]):
            return None
    elif fromlist_idx is not None and len(positionals) > 4:
        if not _level_is_zero(positionals[4]):
            return None
    return (dotted, True) if is_sub else (top, False)


def _resolve_dotted(piece, modules):
    """A dotted attribute chain through imported modules.

    `plugnames.sub.PLUGIN` walks the module chain — each
    intermediate segment a nested module dict, the last a
    string value — the way Python's own execution does
    (round 56). Returns the string value, or None when any
    segment resolves nowhere.
    """
    parts = piece.split(".")
    if len(parts) < 2 or not all(
            re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", p)
            for p in parts):
        return None
    cur = modules.get(parts[0])
    if not isinstance(cur, dict):
        return None
    for seg in parts[1:-1]:
        cur = cur.get(seg)
        if not isinstance(cur, dict):
            return None
    v = cur.get(parts[-1])
    return v if isinstance(v, str) and v else None


def _conftest_walk(content, base_dir, depth, seen):
    """Walk a conftest (or a module it imports) in order.

    Returns (names, assigns, modules): the `pytest_plugins`
    names declared (a module file's own `pytest_plugins` is
    not consulted by pytest, so a caller's names are what
    matters there — they are returned anyway and discarded),
    the simple `NAME = "literal"` assignments seen so far,
    and the imported modules' assignments keyed by their
    local name. Imports are followed in line order, the way
    Python's own execution does — an import after the
    `pytest_plugins` line does not exist yet at that point —
    up to MAX_DEPTH, with a visited set so an import cycle
    terminates instead of looping.
    """
    assigns = {}
    modules = {}
    names = []
    # Local names bound to the importlib module (`import
    # importlib` / `import importlib as il`) and to its
    # `import_module` function (`from importlib import
    # import_module` / `... as im`) — a dynamic import through
    # one of them binds the loaded module at runtime (round 58).
    importlib_names = set()
    import_module_names = set()
    # Local names bound to the `__import__` builtin (round 59):
    # the bare name is always available — it is a builtin — and
    # an alias comes from `from builtins import __import__ as X`.
    # `builtins_names` holds local names bound to the builtins
    # module itself (`import builtins` / `import builtins as b`).
    dunder_import_names = {"__import__"}
    builtins_names = set()
    lines = content.splitlines()
    i = 0
    while i < len(lines):
        line = lines[i]
        m = CONFTEST_PLUGINS.match(line)
        if m:
            rhs = m.group(1)
            while (rhs.count("[") + rhs.count("(")
                   > rhs.count("]") + rhs.count(")")) \
                    and i + 1 < len(lines):
                i += 1
                rhs += " " + lines[i]
            for piece in re.split(r",", rhs):
                piece = piece.strip().strip("[]()")
                if not piece:
                    continue
                q = CONFTEST_QUOTED.search(piece)
                if q:
                    names.append(q.group(1))
                    continue
                # A dotted name may run through a submodule
                # (`plugnames.sub.PLUGIN`, round 56): walk the
                # module chain — each intermediate segment a
                # nested module dict, the last a string value —
                # the way Python's own execution does. A name
                # that resolves nowhere falls through to the
                # bare-name check below and is skipped, not
                # failed.
                v = _resolve_dotted(piece, modules)
                if v:
                    names.append(v)
                    continue
                b = CONFTEST_NAME.match(piece)
                if b and assigns.get(b.group(0)):
                    names.append(assigns[b.group(0)])
            i += 1
            continue
        m = CONFTEST_FROM_IMPORT.match(line)
        if m:
            _dots, mod, imported = m.group(1), m.group(2), m.group(3)
            # A parenthesized import may span lines (`from X
            # import (\n    NAME,\n)`): gather continuation lines
            # until the parens balance — the way the
            # pytest_plugins sequence does — stripping a comment
            # off each line first, so a `#` on the opening line
            # does not swallow the names below it (round 55).
            imported = imported.split("#", 1)[0].strip()
            while imported.count("(") > imported.count(")") \
                    and i + 1 < len(lines):
                i += 1
                imported += " " + lines[i].split("#", 1)[0]
            imported = imported.strip().strip("()")
            if imported and base_dir and depth < MAX_DEPTH:
                if mod:
                    if mod == "importlib" and not _dots:
                        # `from importlib import import_module`
                        # binds the function itself — the module
                        # resolves nowhere beside the conftest, so
                        # the path lookup below finds nothing, and
                        # the binding must be recorded here for the
                        # dynamic-import call below (round 58).
                        if imported == "*":
                            import_module_names.add("import_module")
                        else:
                            for item in re.split(r",", imported):
                                im = CONFTEST_IMPORT_ITEM.match(
                                    item.strip())
                                if im and im.group(1) == \
                                        "import_module":
                                    import_module_names.add(
                                        im.group(2) or "import_module")
                    if mod == "builtins" and not _dots:
                        # `from builtins import __import__` binds
                        # the builtin itself (or its alias) — the
                        # module resolves nowhere beside the
                        # conftest, so the path lookup below finds
                        # nothing, and the binding must be
                        # recorded here for the `__import__` call
                        # below (round 59).
                        if imported == "*":
                            dunder_import_names.add("__import__")
                        else:
                            for item in re.split(r",", imported):
                                im = CONFTEST_IMPORT_ITEM.match(
                                    item.strip())
                                if im and im.group(1) == \
                                        "__import__":
                                    dunder_import_names.add(
                                        im.group(2) or "__import__")
                    path = resolve_module_file(mod, base_dir)
                    if path and path not in seen:
                        sub = read_file(path)
                        if sub:
                            _n, sub_assigns, _m = _conftest_walk(
                                sub, os.path.dirname(path),
                                depth + 1, seen | {path})
                            if imported == "*":
                                # `from mod import *` binds the
                                # module's public names into this
                                # file — those in __all__ when the
                                # module defines one, else every
                                # name not starting with an
                                # underscore — the way Python's own
                                # execution does (round 54).
                                for name in star_names(
                                        sub, sub_assigns):
                                    assigns[name] = \
                                        sub_assigns.get(name)
                            else:
                                for item in re.split(
                                        r",", imported):
                                    im = CONFTEST_IMPORT_ITEM.match(
                                        item.strip())
                                    if not im:
                                        continue
                                    name = im.group(1)
                                    local = im.group(2) or name
                                    value = sub_assigns.get(name)
                                    if value is not None:
                                        assigns[local] = value
                                        continue
                                    # `from mod import sub` where
                                    # `sub` is no assignment in the
                                    # module binds the SUBMODULE
                                    # itself — the way Python's own
                                    # execution does (round 57):
                                    # the attribute lookup fails,
                                    # so the import system loads
                                    # `mod.sub` and binds it. An
                                    # assignment wins when one
                                    # exists (the attribute lookup
                                    # succeeds first), so this runs
                                    # only when the module carries
                                    # no value for the name.
                                    sub_path = resolve_module_file(
                                        mod.lstrip(".") + "." + name,
                                        base_dir)
                                    if sub_path and \
                                            sub_path not in seen:
                                        sub2 = read_file(sub_path)
                                        if sub2:
                                            _n2, sub_assigns2, _m2 = \
                                                _conftest_walk(
                                                    sub2,
                                                    os.path.dirname(
                                                        sub_path),
                                                    depth + 1,
                                                    seen | {sub_path})
                                            modules[local] = \
                                                dict(sub_assigns2)
                                        else:
                                            assigns[local] = None
                                    else:
                                        assigns[local] = None
                elif imported != "*":
                    # `from . import plugnames` — each name is
                    # itself a module. (A star import with no
                    # module is a SyntaxError — skip it.)
                    for item in re.split(r",", imported):
                        im = CONFTEST_IMPORT_ITEM.match(item.strip())
                        if not im:
                            continue
                        path = resolve_module_file(im.group(1),
                                                   base_dir)
                        if path and path not in seen:
                            sub = read_file(path)
                            if sub:
                                _n, sub_assigns, _m = _conftest_walk(
                                    sub, os.path.dirname(path),
                                    depth + 1, seen | {path})
                                modules[im.group(2)
                                        or im.group(1)] = sub_assigns
            i += 1
            continue
        m = CONFTEST_IMPORT.match(line)
        if m:
            if base_dir and depth < MAX_DEPTH:
                for item in re.split(
                        r",", m.group(1).split("#", 1)[0]):
                    im = CONFTEST_IMPORT_ITEM.match(item.strip())
                    if not im:
                        continue
                    modname, alias = im.group(1), im.group(2)
                    if modname == "importlib":
                        # `import importlib` / `import importlib
                        # as il` binds the module itself — it
                        # resolves nowhere beside the conftest, so
                        # the path lookup below finds nothing, and
                        # the binding must be recorded here for the
                        # dynamic-import call below (round 58).
                        importlib_names.add(alias or modname)
                    if modname == "builtins":
                        # `import builtins` / `import builtins as
                        # b` binds the module itself — it resolves
                        # nowhere beside the conftest, so the path
                        # lookup below finds nothing, and the
                        # binding must be recorded here for the
                        # `builtins.__import__` call below
                        # (round 59).
                        builtins_names.add(alias or modname)
                    parts = modname.split(".")
                    path = resolve_module_file(modname, base_dir)
                    if path and path not in seen:
                        sub = read_file(path)
                        if sub:
                            _n, sub_assigns, _m = _conftest_walk(
                                sub, os.path.dirname(path),
                                depth + 1, seen | {path})
                            if alias:
                                # `import a.b as c` binds c to
                                # the submodule itself (round 56).
                                modules[alias] = dict(sub_assigns)
                            elif len(parts) == 1:
                                cur = modules.setdefault(modname, {})
                                for k, v in sub_assigns.items():
                                    if not isinstance(cur.get(k),
                                                      dict):
                                        cur[k] = v
                            else:
                                # `import a.b` binds a; a.b is the
                                # submodule — register the nested
                                # path the way Python's own
                                # execution does (round 56): each
                                # package's own __init__ assigns
                                # live beside its submodule entry,
                                # and the submodule entry wins
                                # over a same-named __init__
                                # assignment, as the import sets
                                # the attribute after __init__ runs.
                                cur = modules.setdefault(parts[0],
                                                         {})
                                for j in range(1, len(parts)):
                                    pkg_path = resolve_module_file(
                                        ".".join(parts[:j]), base_dir)
                                    if pkg_path and \
                                            pkg_path not in seen:
                                        pkg = read_file(pkg_path)
                                        if pkg:
                                            _pn, pkg_assigns, _pm = \
                                                _conftest_walk(
                                                    pkg,
                                                    os.path.dirname(
                                                        pkg_path),
                                                    depth + 1,
                                                    seen | {pkg_path})
                                            for k, v in \
                                                    pkg_assigns.items():
                                                if not isinstance(
                                                        cur.get(k),
                                                        dict):
                                                    cur[k] = v
                                    if j < len(parts) - 1:
                                        nxt = cur.get(parts[j])
                                        if not isinstance(nxt, dict):
                                            nxt = {}
                                            cur[parts[j]] = nxt
                                        cur = nxt
                                    else:
                                        cur[parts[j]] = \
                                            dict(sub_assigns)
            i += 1
            continue
        m = CONFTEST_ASSIGN.match(line)
        if m:
            name, rhs = m.group(1), m.group(2).strip()
            # A dynamic-import call may span lines (`mod =
            # __import__(\n    name="plugnames.sub",\n
            # fromlist=["PLUGIN"])`): gather continuation lines
            # until the parens balance — the way the
            # pytest_plugins sequence and the round-55
            # parenthesized import do — stripping a comment off
            # each line first, so a `#` on the opening line does
            # not swallow the arguments below it (round 61).
            # Only a call to a known dynamic-import receiver
            # gathers: any other multi-line assignment is left
            # alone, the way it was. A `getattr(` call gathers
            # too (round 62): its continuation lines are part
            # of the same assignment expression, so gathering
            # them cannot swallow a later statement — the way
            # the round-61 gather cannot swallow the plugins
            # line — and the rewrite below decides whether the
            # receiver is a dynamic import at all; any other
            # `getattr(` assignment is left to the generic
            # handling below with its full text.
            recv_m = re.match(
                r"([A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_]"
                r"[A-Za-z0-9_]*)*)\s*\(", rhs)
            recv = recv_m.group(1) if recv_m else None
            is_call = False
            if recv:
                if "." in recv:
                    _base, _attr = recv.split(".", 1)
                    # Round 69: the receiver may be a dotted chain
                    # carrying `__call__` segments
                    # (`builtins.__import__.__call__(` /
                    # `importlib.import_module.__call__(`), so any
                    # trailing `.__call__` segments are stripped
                    # before asking whether the head is a known
                    # dynamic-import receiver; any other multi-line
                    # assignment is still left alone.
                    _attr = re.sub(
                        r"(?:\s*\.\s*__call__)+\s*$", "", _attr)
                    is_call = (
                        (_attr == "import_module"
                         and _base in importlib_names)
                        or (_attr == "__import__"
                            and _base in builtins_names))
                else:
                    is_call = recv in dunder_import_names or \
                        recv in import_module_names or \
                        recv == "getattr"
            if is_call:
                rhs = rhs.split("#", 1)[0].rstrip()
                while _call_paren_depth(rhs) > 0 \
                        and i + 1 < len(lines):
                    i += 1
                    rhs += " " + lines[i].split("#", 1)[0].strip()
            # A dynamic-import receiver obtained through
            # `getattr` (`mod = getattr(builtins,
            # "__import__")("plugnames.sub",
            # fromlist=["PLUGIN"])`, round 62): the receiver is
            # a VALUE, not a name, so neither the gather above
            # nor the parsers below recognise it as a
            # `__import__` call. Rewrite it through the module
            # the object names, so it rides the round-58/59
            # parsing unchanged; a getattr that is not a
            # dynamic import stays unresolved, not failed.
            # Round 63: the getattr call may carry a literal
            # default argument (`getattr(builtins, "__import__",
            # None)(...)`) — accepted positionally and ignored,
            # the attribute existing means it is never
            # consulted; a variable default or a `default=`
            # keyword stays unresolved. Round 68: the getattr
            # call may carry a chain of `__call__` attributes
            # before the call (`getattr(builtins,
            # "__import__").__call__(...)`) — one or more
            # `.__call__` segments between the getattr and the
            # call, and one balanced pair of parens wrapping the
            # receiver, are accepted; a trailing attribute that
            # is not `__call__` stays unresolved.
            rewritten = getattr_dynamic_call(
                rhs, builtins_names, importlib_names)
            if rewritten is not None:
                rhs = rewritten
            # A dynamic-import receiver BOUND TO A NAME FIRST
            # (`imp = getattr(builtins, "__import__")`, round 64):
            # the receiver is a value assigned to a local name, and
            # the round-62/63 rewrite matches a `getattr(...)` call
            # in the same assignment expression only, so a receiver
            # bound to a name and called on a later line is never
            # recognised. Register the local name as a receiver
            # alias, so a later `imp(...)` call rides the
            # round-58/59 parsing unchanged; a getattr that is not
            # a dynamic import stays unresolved, not failed. Round
            # 67: the getattr call may carry a chain of `__call__`
            # attributes (`imp = getattr(builtins,
            # "__import__").__call__`) — one or more trailing
            # `.__call__` segments, optionally parenthesized, are
            # stripped before matching; a trailing attribute that
            # is not `__call__` stays unresolved. The
            # assignment must come BEFORE the call — the walk is in
            # order, so a receiver assigned after its call is a
            # NameError at runtime and stays unresolved.
            if rewritten is None:
                receiver = getattr_receiver(
                    rhs, builtins_names, importlib_names)
                if receiver == "__import__":
                    dunder_import_names.add(name)
                    assigns[name] = None
                    i += 1
                    continue
                if receiver == "import_module":
                    import_module_names.add(name)
                    assigns[name] = None
                    i += 1
                    continue
            # A dynamic-import receiver BOUND BY DIRECT ATTRIBUTE
            # ACCESS (`imp = builtins.__import__`, round 65; `imp =
            # builtins.__import__.__call__`, round 66 — one or more
            # trailing `.__call__` segments): the round-59 machinery
            # handles `builtins.__import__(...)` called directly,
            # and round 64 registers names bound by a bare `getattr`
            # call, but a name bound by a plain attribute access is
            # recognised by neither, so a call through that name is
            # never parsed. Register the local name as a receiver
            # alias, so a later `imp(...)` call rides the round-58/59
            # parsing unchanged; an attribute access on a module
            # that is not builtins/importlib, or on an attribute
            # that is not `__import__` / `import_module`, or on a
            # trailing attribute that is not `__call__`, stays
            # unresolved, not failed. The assignment must come
            # BEFORE the call — the walk is in order, so a receiver
            # assigned after its call is a NameError at runtime and
            # stays unresolved.
            if rewritten is None:
                attr = attr_receiver(
                    rhs, builtins_names, importlib_names)
                if attr == "__import__":
                    dunder_import_names.add(name)
                    assigns[name] = None
                    i += 1
                    continue
                if attr == "import_module":
                    import_module_names.add(name)
                    assigns[name] = None
                    i += 1
                    continue
            # A dynamic import (`mod =
            # importlib.import_module("plugnames.sub")`, or the
            # from-imported `import_module(...)` bare call, or an
            # aliased `il.import_module(...)`) binds the module at
            # runtime — the way Python's own execution does
            # (round 58). The module's assignments register under
            # the local name, so `mod.PLUGIN` and a chained
            # `OTHER = mod.PLUGIN` ride the round-56 dotted
            # machinery. A call with a non-literal argument, or
            # through a name that is not importlib, stays
            # unresolved, not failed.
            im_call = None
            # Round 69: one balanced pair of parens wrapping the
            # receiver (`(importlib.import_module.__call__)(...)`
            # or `(importlib.import_module).__call__(...)`) binds
            # the same value, so it is stripped before matching,
            # only when balanced — the same unwrap the round-68
            # getattr rewrite and the round-69 `__import__` call
            # use.
            unwrapped = _unwrap_receiver_parens(rhs)
            dm = CONFTEST_IMPORT_MODULE.match(unwrapped)
            if dm and dm.group(1) in importlib_names:
                im_call = dm.group(2)
            else:
                bm = CONFTEST_IMPORT_MODULE_BARE.match(unwrapped)
                if bm and bm.group(1) in import_module_names:
                    im_call = bm.group(2)
            if im_call is not None:
                if base_dir and depth < MAX_DEPTH:
                    im_path = resolve_module_file(im_call, base_dir)
                    if im_path and im_path not in seen:
                        im_sub = read_file(im_path)
                        if im_sub:
                            _n, im_assigns, _m = _conftest_walk(
                                im_sub, os.path.dirname(im_path),
                                depth + 1, seen | {im_path})
                            modules[name] = dict(im_assigns)
                        else:
                            assigns[name] = None
                    else:
                        assigns[name] = None
                else:
                    assigns[name] = None
                i += 1
                continue
            # A `__import__` call (`mod =
            # __import__("plugnames.sub", fromlist=["PLUGIN"])`, or
            # with the module name as the `name=` keyword (`mod =
            # __import__(name="plugnames.sub",
            # fromlist=["PLUGIN"])`, round 60), or the
            # 4-positional form, or an alias from builtins, or
            # `builtins.__import__(...)`) binds the loaded module
            # at runtime — the way Python's own execution does
            # (round 59). With a non-empty fromlist the call
            # returns the named module itself; without one it
            # returns the top package, whose assignments register
            # under the local name instead — so `mod.PLUGIN` and
            # a chained `OTHER = mod.PLUGIN` ride the round-56
            # dotted machinery either way. A call with a
            # non-literal module name or a variable fromlist stays
            # unresolved, not failed.
            di = dunder_import_target(rhs, dunder_import_names,
                                      builtins_names)
            if di is not None:
                target, _is_sub = di
                if base_dir and depth < MAX_DEPTH:
                    di_path = resolve_module_file(target, base_dir)
                    if di_path and di_path not in seen:
                        di_sub = read_file(di_path)
                        if di_sub:
                            _n, di_assigns, _m = _conftest_walk(
                                di_sub, os.path.dirname(di_path),
                                depth + 1, seen | {di_path})
                            modules[name] = dict(di_assigns)
                        else:
                            assigns[name] = None
                    else:
                        assigns[name] = None
                else:
                    assigns[name] = None
                i += 1
                continue
            q = re.match(r"[\"']([^\"']+)[\"']\s*(?:#.*)?$",
                         rhs)
            if q:
                assigns[name] = q.group(1)
            else:
                b = re.match(
                    r"([A-Za-z_][A-Za-z0-9_]*)\s*(?:#.*)?$",
                    rhs)
                if b and b.group(1) in assigns:
                    assigns[name] = assigns[b.group(1)]
                else:
                    # An assignment from a dotted attribute
                    # (`OTHER = plugnames.sub.PLUGIN`) resolves
                    # through the module chain the way Python's
                    # own execution does (round 56); anything
                    # else stays unresolved, not failed.
                    d = re.match(
                        r"([A-Za-z_][A-Za-z0-9_.]*)"
                        r"\s*(?:#.*)?$",
                        rhs)
                    assigns[name] = _resolve_dotted(
                        d.group(1), modules) if d else None
        i += 1
    return names, assigns, modules


def conftest_plugin_names(content, base_dir=None, seen=None):
    """Plugin names a conftest.py declares, resolving bare names.

    `pytest_plugins` may name a plugin through a variable the
    conftest assigned above it (`PLUGIN = "hidewarn";
    pytest_plugins = PLUGIN`, or `pytest_plugins = [PLUGIN]`) —
    the round-35 string-literal regexes miss the bare name
    entirely, so the plugin was never scanned (round 52) — or
    through a name IMPORTED from a sibling module (`from
    plugnames import PLUGIN; pytest_plugins = PLUGIN`, or
    `pytest_plugins = plugnames.PLUGIN`), whose value lives in
    another file entirely, so the round-52 resolver — which
    reads only assignments in the conftest itself — collects
    nothing (round 53) — or through a STAR import (`from
    plugnames import *; pytest_plugins = PLUGIN`), which binds
    no named import at all, so the round-53 resolver — which
    follows named imports only — collects nothing (round 54) —
    or through a PARENTHESIZED import spanning lines (`from
    plugnames import (\n    PLUGIN,\n)`), whose name sits on a
    continuation line the round-54 reader — which reads the
    import line only — never sees (round 55) — or through a
    TWO-LEVEL attribute (`plugnames.sub.PLUGIN` after `import
    plugnames.sub`, or `ps.PLUGIN` after `import plugnames.sub
    as ps`), whose name sits two levels down the module chain
    the round-55 resolver — which resolves one dotted level
    only — never reaches (round 56) — or through a submodule
    bound by a FROM-import (`from plugnames import sub;
    pytest_plugins = sub.PLUGIN`), whose name is no assignment
    in the package's `__init__` the round-56 resolver — which
    binds the imported name from the module's own assignments
    — never binds (round 57) — or through a DYNAMIC import
    (`mod = importlib.import_module("plugnames.sub");
    pytest_plugins = mod.PLUGIN`), whose name is bound by no
    static import statement at all, so the round-57 resolver —
    which follows static imports only — collects nothing
    (round 58) — or through the `__import__` BUILTIN (`mod =
    __import__("plugnames.sub", fromlist=["PLUGIN"]);
    pytest_plugins = mod.PLUGIN`), whose name is bound by no
    static import statement and no `importlib` call at all, so
    the round-58 resolver — which follows static imports and
    `importlib.import_module` calls only — collects nothing
    (round 59) — or through a `__import__` call whose module
    name arrives as the `name=` keyword (`mod =
    __import__(name="plugnames.sub", fromlist=["PLUGIN"]);
    pytest_plugins = mod.PLUGIN`), whose name sits in a keyword
    argument the round-59 resolver — which matches the module
    name as the first positional argument only — never sees
    (round 60) — or through a dynamic-import receiver obtained
    at runtime (`mod = getattr(builtins,
    "__import__")("plugnames.sub", fromlist=["PLUGIN"]);
    pytest_plugins = mod.PLUGIN`), whose receiver is a value,
    not a name, so the round-61 gather — which fires for a
    known receiver name only — never recognises it (round 62) — or through a `getattr`
    receiver carrying a DEFAULT argument (`mod =
    getattr(builtins, "__import__",
    None)("plugnames.sub", fromlist=["PLUGIN"]);
    pytest_plugins = mod.PLUGIN`), whose third argument breaks
    the round-62 two-argument match, so the receiver is never
    recognised (round 63) — or through a dynamic-import
    receiver BOUND TO A NAME FIRST (`imp = getattr(builtins,
    "__import__"); mod = imp("plugnames.sub",
    fromlist=["PLUGIN"]); pytest_plugins = mod.PLUGIN`), whose
    receiver is bound to a name and called on a later line the
    round-63 rewrite — which matches a `getattr(...)` call in
    the same assignment expression only — never recognises
    (round 64) — or through a dynamic-import receiver BOUND BY
    DIRECT ATTRIBUTE ACCESS (`imp = builtins.__import__; mod =
    imp("plugnames.sub", fromlist=["PLUGIN"]); pytest_plugins =
    mod.PLUGIN`), whose receiver is bound by a plain attribute
    access the round-59 machinery — which handles
    `builtins.__import__(...)` called directly only — and the
    round-64 registration — which registers names bound by a
    bare `getattr` call only — never recognise (round 65) — or
    through a dynamic-import receiver BOUND BY A CHAINED
    ATTRIBUTE ACCESS (`imp = builtins.__import__.__call__; mod =
    imp("plugnames.sub", fromlist=["PLUGIN"]); pytest_plugins =
    mod.PLUGIN`), whose receiver is bound by a two-segment chain
    the round-65 registration — which matches exactly one dotted
    segment — never recognises (round 66) — or through a
    dynamic-import receiver BOUND BY A GETATTR CALL WITH A CHAINED
    `__call__` (`imp = getattr(builtins,
    "__import__").__call__; mod = imp("plugnames.sub",
    fromlist=["PLUGIN"]); pytest_plugins = mod.PLUGIN`), whose
    receiver is a getattr value with a chained `__call__` the
    round-64 registration — which matches a bare `getattr(...)`
    call only — and the round-66 registration — which matches a
    dotted access only — never recognise (round 67) — or through
    an INLINE getattr-call receiver (`mod = getattr(builtins,
    "__import__").__call__("plugnames.sub",
    fromlist=["PLUGIN"]); pytest_plugins = mod.PLUGIN`), whose
    receiver is called in the same assignment expression, with
    the `__call__` between the getattr and the call, so the
    round-62 rewrite — which needs `)(` adjacent — and the
    round-67 registration — which needs the getattr call to END
    the assignment — never recognise it (round 68).
    Walk the file in
    order, keeping the simple `NAME = "literal"` assignments
    seen so far (a value assigned from another name resolves
    through it, including a name imported above it), following
    `from X import NAME` and `import X` lines to the sibling
    module beside the conftest and resolving the imported name
    from that module's own assignments — and following `from X
    import *` by binding the module's public names (those in
    `__all__` when the module defines one, else every name
    not starting with an underscore) — and following a dynamic
    `importlib.import_module(...)` call (through the module
    name, an alias, or a from-imported `import_module`) by
    binding the loaded module under its local name — and
    following a `__import__(...)` call (bare, through a
    from-imported alias, or through `builtins.__import__`, with
    the module name as the first positional argument or the
    `name=` keyword, or through a `getattr(<module>,
    "<attr>")` receiver rewritten through the module the
    object names, or through a `getattr(<module>, "<attr>")`
    receiver called INLINE with a chained `__call__`
    (`getattr(<module>, "<attr>").__call__(...)`, one or more
    `.__call__` segments, optionally parenthesized), or through
    a receiver alias bound by a bare `getattr(<module>,
    "<attr>"[, <default>])` call, or through a receiver alias
    bound by a bare `getattr(<module>, "<attr>"[, <default>])`
    call with a chained `__call__` (one or more trailing
    `.__call__` segments, optionally parenthesized), or through
    a receiver alias bound by a direct attribute access
    (`builtins.__import__` / `importlib.import_module`,
    optionally parenthesized), or through a receiver alias bound
    by a chained attribute access (`builtins.__import__.__call__`,
    one or more trailing `.__call__` segments, optionally
    parenthesized)) the same
    way, with a non-empty fromlist
    returning the named module itself and no fromlist returning
    the top package —
    the way Python's own execution does. A sequence may span lines; gather until
    its brackets close. An import list may span lines in
    parens; gather until the parens balance. A dotted name may
    run through a submodule: `import a.b` registers the
    submodule under its package (the package's own `__init__`
    assigns live beside the submodule entry), and `import a.b
    as c` binds the alias to the submodule itself. An
    assignment from a dotted attribute (`OTHER =
    plugnames.sub.PLUGIN`) resolves through the module chain
    too. A from-imported name with no assignment in the module
    falls back to the submodule file (`from plugnames import
    sub` binds the submodule when the package defines no
    `sub` assignment).
    A name with no assignment above it stays unresolved and is
    skipped, like an installed entry-point plugin.
    """
    names, _assigns, _modules = _conftest_walk(
        content, base_dir, 0, seen or set())
    return names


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


def plugin_module_names(tokens, conftest_files, env=None):
    """Plugin module names a pytest run loads.

    `-p <name>` (or `-p<name>`) on the command line, and
    `pytest_plugins` names declared in the conftest.py files
    pytest loads. A `no:<name>` value disables a plugin instead
    of loading one, so it is skipped. The token list is
    de-glued first (round 44): a `-p` after a glued pytest
    word is still a plugin load. Round 51: a name carried in a
    variable (`-p $plugin`, `-p$plugin`, `-p ${plugin}`) is
    expanded against the environment in force at the pytest run
    before resolving — the shell expands it, so the literal
    `$plugin` would resolve nowhere and the plugin would never
    be scanned. A name whose variable is not in the environment
    stays literal (expand_vars leaves it as-is) and resolves
    nowhere, so it is skipped like an installed entry-point
    plugin, not failed. Round 52: a `pytest_plugins` name
    carried in a PYTHON variable in a conftest (`PLUGIN =
    "hidewarn"; pytest_plugins = PLUGIN`, or `pytest_plugins =
    [PLUGIN]`) is resolved from the conftest's own assignments
    above that line — the way Python's own execution does —
    before resolving, so the plugin is scanned. A name with no
    assignment above it stays unresolved and is skipped, not
    failed. Round 53: a name IMPORTED from a sibling module
    (`from plugnames import PLUGIN; pytest_plugins = PLUGIN`,
    or `pytest_plugins = plugnames.PLUGIN` after `import
    plugnames`) is resolved from that module's own simple
    assignments beside the conftest, in line order — the way
    Python's own execution does — before resolving, so the
    plugin is scanned. A name imported from a module that
    resolves nowhere stays unresolved and is skipped, not
    failed. Round 54: a name arriving through a STAR import
    (`from plugnames import *; pytest_plugins = PLUGIN`) is
    resolved by binding the module's public names — those in
    `__all__` when the module defines one, else every name
    not starting with an underscore — the way Python's own
    execution does — before resolving, so the plugin is
    scanned. Round 55: a name arriving through a
    PARENTHESIZED import spanning lines (`from plugnames
    import (\n    PLUGIN,\n)`) is resolved by gathering the
    continuation lines until the parens balance — the way
    Python's own execution does — before resolving, so the
    plugin is scanned. Round 56: a name arriving through a
    TWO-LEVEL attribute (`plugnames.sub.PLUGIN` after `import
    plugnames.sub`, or `ps.PLUGIN` after `import plugnames.sub
    as ps`) is resolved by walking the module chain — each
    intermediate segment a nested module dict, the last a
    string value — the way Python's own execution does —
    before resolving, so the plugin is scanned. Round 57: a
    name arriving through a submodule bound by a FROM-import
    (`from plugnames import sub; pytest_plugins = sub.PLUGIN`)
    is resolved by falling back to the submodule file when the
    imported name carries no assignment in the module — an
    assignment wins when one exists, the way Python's own
    execution does — before resolving, so the plugin is
    scanned. An import from a module that resolves nowhere
    stays a known limit, like an installed entry-point plugin.
    """
    tokens = deglue_tokens(tokens)
    names = []
    for k, tok in enumerate(tokens):
        if tok == "-p" and k + 1 < len(tokens):
            names.append(expand_vars(tokens[k + 1], env or {}))
        elif tok.startswith("-p") and len(tok) > 2 \
                and not tok.startswith("--"):
            names.append(expand_vars(tok[2:], env or {}))
    for path in conftest_files:
        content = read_file(path)
        if not content:
            continue
        names.extend(conftest_plugin_names(
            content, os.path.dirname(path), {path}))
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
                        pythonpath_dirs=None, env=None):
    """Scan the plugin modules a pytest run loads.

    A `-p` plugin module (or a `pytest_plugins` name in a
    conftest) whose `pytest_configure` hook calls
    `config.addinivalue_line("filterwarnings", "ignore")` hides
    the warning for a run whose command line, config files and
    conftest files are all clean — the plugin file itself is
    none of those, so no older checker scans it. Resolve each
    name against the conftest directories, the state directory,
    the test paths' directories and any PYTHONPATH the command
    sets, and scan what resolves. `env` is the variable
    environment in force at the pytest run (round 51): a `-p`
    name carried in a variable expands from it before resolving.
    """
    names = plugin_module_names(tokens, conftest_files, env)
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
                  inherited_pythonpath=None, inherited_vars=None):
    """Scan the Makefile and follow its recipe commands.

    Whole-file scan, like the round-29 files checker: a
    suppressing line in any target fails it. Recipe lines
    (tab-indented) are parsed as commands of their own, so a
    recipe that calls a wrapper script is followed too. A `-C`
    directory is the caller's job to resolve. Recipes run with
    the caller's environment (round 37), so a PYTHONPATH the
    calling script exported is passed down to them — and so is
    a variable the caller set (round 47), so a sourced-file
    path in a recipe expands from it.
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
                               depth + 1, inherited_pythonpath,
                               inherited_vars)
        return


def follow_script(path, label, state_dir, seen, missing, depth,
                  inherited_pythonpath=None, inherited_vars=None):
    """Scan one script, then follow what it points at.

    Returns (added_pythonpath, added_vars): the PYTHONPATH
    directories this script sets — in its own body, or in files
    it sources, which run in the same shell — so a pytest run
    later in the script resolves `-p` plugin modules through
    them (round 36); and the variables this script sets — its
    own assignments and, round 48, the assignments of the files
    it sources, which run in the same shell and so are in force
    for every later line — so a sourced-file path after one
    (`"$envdir/env.sh"` after `. setenv.sh`) expands from them.
    `inherited_pythonpath` is what the caller already set
    (round 37): a script's environment flows DOWN to what it
    calls, so a chained script, a sourced file, a make recipe
    or a `-c` string this script runs all see the caller's
    PYTHONPATH, and a pytest run inside them resolves `-p`
    plugin modules through it. `inherited_vars` is the same
    flow for plain variables (round 47): a variable the CALLER
    set — the proving command's leading assignment, or a
    calling script's assignment — is in the launched script's
    environment, so a sourced-file path inside it
    (`"$envdir/env.sh"`) expands from it; the script's own
    assignments above the reference override it, and so do the
    assignments of files it sourced above the reference
    (round 48). The return value is only what THIS script (and
    its sources) added, not what it inherited — a caller must
    not re-add its own directories, or re-set its own
    variables, when it collects the return value.
    """
    if depth > MAX_DEPTH or path in seen:
        return [], {}
    seen.add(path)
    hit = scan_file(path, label)
    if hit:
        missing.append(hit)
    content = read_file(path)
    if content is None or depth >= MAX_DEPTH:
        return [], {}
    # The assignments this script sets itself, as (position,
    # name, value) events, and the variables its sourced files
    # set, in source order. Together they are the environment
    # this script establishes: at any reference point, the
    # variables in force are what the caller set, layered with
    # this script's own assignments and its sourced files'
    # assignments BEFORE that point, in position order — a later
    # assignment overrides an earlier one, the way the shell's
    # own assignment does (round 48).
    own_assigns = assign_events(content)
    source_events = []

    def env_at(pos):
        env = dict(inherited_vars or {})
        events = [(p, {name: value})
                  for (p, name, value) in own_assigns if p < pos]
        events.extend((p, vals) for (p, vals) in source_events
                      if p < pos)
        # Round 49: a $VAR in an assignment's VALUE expands
        # against the environment in force AT that assignment —
        # the shell expands the value when the assignment runs,
        # so `envdir="$base/env"` after `base=/tmp/x` is
        # /tmp/x/env, not the literal $base/env. Expanding each
        # value against the environment built from the earlier
        # events, in position order, is that semantics; storing
        # the value literally made a later "$envdir/env.sh"
        # resolve to $base/env/env.sh and never be followed.
        for _p, vals in sorted(events, key=lambda e: e[0]):
            for name, value in vals.items():
                env[name] = expand_vars(value, env)
        return env
    # PYTHONPATH assignments this script sets itself. A
    # relative directory is resolved against the state file's
    # directory, like every other reference this checker
    # follows. These directories are also where a `-p` plugin
    # module can resolve from, so they are passed to the plugin
    # follow below — a plugin that resolves ONLY through them
    # was invisible to the round-35 checker. Round 50: the
    # VALUE may itself contain a $VAR (`export
    # PYTHONPATH="$base/pluglib"`) — the shell expands the value
    # when the assignment runs, so the directory is $base
    # expanded, not the literal `$base/pluglib`; collecting the
    # capture literally leaves a directory that never resolves
    # and a `-p` plugin inside it is never scanned. Expand each
    # value against the environment in force at its own
    # assignment — the caller's variables and this script's own
    # earlier assignments (round 49's rule, applied here to the
    # PYTHONPATH capture itself) — and re-expand below, once
    # the sourced files' assignments are known, so a value
    # built from a variable a file sourced earlier sets
    # resolves too.
    pp_events = [(m.start(), m.group(1))
                 for m in NESTED_PYTHONPATH.finditer(content)]

    def expand_pythonpath(raw, pos):
        """Directories a PYTHONPATH value names, expanded."""
        dirs = []
        for directory in expand_vars(raw, env_at(pos)).split(":"):
            if directory:
                full = directory if os.path.isabs(directory) \
                    else os.path.join(state_dir, directory)
                full = os.path.normpath(full)
                if full not in dirs:
                    dirs.append(full)
        return dirs

    added_pythonpath = []
    for pos, raw in pp_events:
        for full in expand_pythonpath(raw, pos):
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
        # from the assignments in force at this line: what the
        # CALLER set (round 47), this script's own assignments
        # above it (round 45), and — round 48 — what a file this
        # script sourced EARLIER set, which runs in the same
        # shell and so is in force here; or the file never
        # resolves and is never followed.
        raw = expand_vars(raw, env_at(match.start()))
        full = resolve(raw, state_dir)
        if os.path.isfile(full):
            sub_pp, sub_vars = follow_script(
                full, raw, state_dir, seen, missing, depth + 1,
                script_pythonpath, env_at(match.start()))
            for directory in sub_pp:
                if directory not in added_pythonpath:
                    added_pythonpath.append(directory)
                if directory not in script_pythonpath:
                    script_pythonpath.append(directory)
            # The sourced file runs in this shell: its
            # assignments are in force for every later line.
            source_events.append((match.start(), sub_vars))
    # Round 50, second pass: at collection time the sourced
    # files' assignments were not yet known (source_events was
    # still empty), so a PYTHONPATH value built from a variable
    # a file sourced EARLIER in this script sets stayed literal
    # (`export PYTHONPATH="$base/pluglib"` after `. setenv.sh`
    # set base). Re-expand each own value now, against the
    # environment in force at its position with the sourced
    # assignments included, and drop the literal first-pass
    # entries that still carry an unexpanded $VAR — they resolve
    # to nothing, and keeping them would hand a bogus directory
    # to the plugin follow below.
    for pos, raw in pp_events:
        for full in expand_pythonpath(raw, pos):
            if full not in added_pythonpath:
                added_pythonpath.append(full)
            if full not in script_pythonpath:
                script_pythonpath.append(full)
    added_pythonpath = [d for d in added_pythonpath
                        if "$" not in d]
    script_pythonpath = [d for d in script_pythonpath
                         if "$" not in d]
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
                          depth + 1, script_pythonpath,
                          env_at(match.start()))
    # Make invocations this script runs.
    for match in NESTED_MAKE.finditer(content):
        try:
            tokens = shlex.split("make " + match.group(1))
        except ValueError:
            tokens = ("make " + match.group(1)).split()
        if tokens:
            follow_command(tokens, state_dir, seen, missing,
                           depth + 1, script_pythonpath,
                           env_at(match.start()))
    # Quoted -c strings this script runs.
    for match in NESTED_DASH_C.finditer(content):
        try:
            inner = shlex.split(match.group(1))
        except ValueError:
            inner = match.group(1).split()
        if inner:
            follow_command(inner, state_dir, seen, missing,
                           depth + 1, script_pythonpath,
                           env_at(match.start()))
    # A pytest run inside this script: its config files beside
    # the state file (or a -c file it names) can suppress
    # warnings the command line never shows, and so can a
    # conftest.py pytest loads on the way to the test file — and
    # so can a `-p` plugin module that resolves only through a
    # PYTHONPATH this script (or a file it sources, or its
    # caller) sets. Round 51: a `-p` name carried in a variable
    # expands against the environment in force at THAT line —
    # the script's assignments above it, including what its
    # sourced files set — so the line's byte offset is tracked
    # and env_at(pos) is passed to the plugin scan.
    pos = 0
    for line in content.splitlines(keepends=True):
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
                                missing, script_pythonpath,
                                env_at(pos))
            break
        pos += len(line)
    # What this script establishes for its caller: its own
    # assignments and its sourced files' assignments, folded in
    # position order over the whole file (a sourced file runs
    # before control returns, so all of them are in force).
    # Round 49: each value is expanded against the environment
    # in force at its own assignment (inherited variables
    # underneath, earlier events above it), the way the shell's
    # own assignment does — a value built from another variable
    # is stored resolved, not literal.
    added_vars = {}
    fold_env = dict(inherited_vars or {})
    all_events = [(p, {name: value})
                  for (p, name, value) in own_assigns]
    all_events.extend(source_events)
    for _p, vals in sorted(all_events, key=lambda e: e[0]):
        for name, value in vals.items():
            expanded = expand_vars(value, fold_env)
            fold_env[name] = expanded
            added_vars[name] = expanded
    return added_pythonpath, added_vars


def follow_command(tokens, state_dir, seen, missing, depth=0,
                   inherited_pythonpath=None, inherited_vars=None):
    """Follow one command's references, recursively.

    `inherited_pythonpath` is what the caller already set
    (round 37): a command's environment flows down to the
    scripts it names, the files it sources, the make recipes it
    runs and the `-c` strings it executes, so a pytest run
    inside any of them resolves `-p` plugin modules through it.
    `inherited_vars` is the same flow for plain variables
    (round 47): a variable the CALLER set is in this command's
    environment, so a sourced-file path inside a script this
    command launches (`"$envdir/env.sh"` in `run-tests.sh`,
    launched as `envdir=/tmp/x sh run-tests.sh`) or inside a
    `-c` string it runs expands from it — the assignments at
    the front of THIS command line layer over it.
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
    # that command fails at run time regardless.) What the
    # CALLER set (round 47) is in force underneath these: a
    # launcher script this command runs, or a `-c` string it
    # executes, inherits the caller's variables as environment,
    # so the assignments here layer over the inherited ones
    # and both are passed down.
    leading_env = dict(inherited_vars or {})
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
            # Round 49: a $VAR in the value expands against the
            # assignments already in force on this line — the
            # shell expands an assignment's value when the
            # assignment runs, so `envdir="$base/env"` after
            # `base=/tmp/x` is /tmp/x/env, not the literal
            # $base/env. The expanded value is what the
            # PYTHONPATH collection below and the sourced-file
            # resolution after the loop both use.
            value = expand_vars(value, leading_env)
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
                      pythonpath_dirs, leading_env)
    for j, tok in enumerate(rest):
        if tok == "-c" and j + 1 < len(rest):
            # A quoted command string: parse it as a command of
            # its own, so env assignments inside it (after the
            # command word) are followed too. The string runs
            # with this command's environment (round 47), so the
            # leading assignments above layer over what the
            # caller set and are passed in — a `$VAR` in a
            # sourced-file path inside the string expands from
            # them (`envdir=/tmp/x sh -c '. "$envdir/env.sh"').
            try:
                inner = shlex.split(rest[j + 1])
            except ValueError:
                inner = rest[j + 1].split()
            if inner:
                follow_command(inner, state_dir, seen, missing,
                               depth + 1, pythonpath_dirs,
                               leading_env)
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
                # A sourced file runs in the current shell, so
                # it sees this command's environment (round 48:
                # a variable the command line set is in force
                # inside it, so a further file it sources
                # through that variable resolves) — and what it
                # sets is in force for the rest of this line,
                # so a later source through its variable
                # resolves too.
                added_pp, added_vars = follow_script(
                    full, raw, state_dir, seen, missing, depth + 1,
                    pythonpath_dirs, leading_env)
                for directory in added_pp:
                    if directory not in pythonpath_dirs:
                        pythonpath_dirs.append(directory)
                leading_env.update(added_vars)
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
                              depth + 1, pythonpath_dirs,
                              leading_env)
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
                              depth + 1, pythonpath_dirs,
                              leading_env)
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
        # Round 51: a `-p` name carried in a variable expands
        # against the environment in force at this run — the
        # command line's leading assignments, layered with what
        # the sourced files on this line set (the reference loop
        # above updated leading_env with them), so a plugin name
        # set on the line or by a sourced file resolves.
        scan_pytest_plugins(dtoks, conftests, state_dir,
                            pytest_test_paths(dtoks), seen, missing,
                            pythonpath_dirs, leading_env)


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
