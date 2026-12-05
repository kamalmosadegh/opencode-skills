## 2.43.0 — 2026-12-05

Round 46 of the loop (run under Kamal's 2026-12-05 ~17:22
go-ahead). The round-45 env checker expanded `$VAR` in a
sourced-file path from the assignments above it in the same
script, but the same quoted-variable path ON THE PROVING
COMMAND LINE itself (`. "$envdir/env.sh"; pytest -p hidewarn
...`, with envdir set by an assignment leading the line) was
captured by shlex with the quotes stripped and the `$envdir`
never expanded, so resolve() failed the same way and the file
was never followed, while the pytest scan saw pytest as its
own token but the plugin resolved nowhere (no PYTHONPATH
collected) — all five shapes passed all three older checkers
live. The env checker now carries the command line's
leading-assignment environment into the sourced-file
resolution, and splits glued tokens at attached shell
separators before the reference loop (keeping `-c` values
whole). Probe extended to 70 cases (287 PASS lines); the
deepened checker catches all five rigs, naming hidewarn.py.
SHELL-SEMANTICS CORRECTION, measured live in dash and bash: a
same-command leading assignment does NOT feed the expansion
(`envdir=/tmp/x . "$envdir/env.sh"` expands `$envdir` empty),
so the closable live spellings are the `;`-separated assignment
and its `&&`/`export` siblings; a variable set only in the
calling shell is not recoverable from the state file and stays
a known limit, like an installed entry-point plugin. SKILL.md
unchanged at 19,872 bytes (the trim hunt found no clean
redundancy this round — the only repeated phrase is the
load-bearing "same cart bug" setup — so the Step 4
smallest-change fresh eval stays blocked). Blind benchmark run
#6 (same skill text as runs #3–#5) measured 25/30, 6th — the
whole drop is T03 truncating twice at the token ceiling; see
`benchmark/runs/run-6/REPORT.md`. The README Benchmark table
still cites run #5 (28/30, tied 1st) pending Kamal's decision
on updating the public claim. Next blind re-benchmark due at
round 47.

## 2.42.0 — 2026-12-05

Round 45 of the loop (run under Kamal's 2026-12-05 ~17:22
go-ahead). The round-44 env checker followed a sourced file in
a script body, but a QUOTED sourced-file path with a variable
(`. "$envdir/env.sh"; pytest -p hidewarn ...`) was captured by
the NESTED_SOURCE regex WITH its quotes, so resolve() failed
and the file was never followed, while the pytest scan saw
pytest as its own token but the plugin resolved nowhere (no
PYTHONPATH collected) — the rig passed all three older
checkers live. The env checker now strips the quotes off a
sourced-file path and expands `$VAR` / `${VAR}` in it from the
assignments above it in the same script. Probe extended to 65
cases (257 PASS lines); the deepened checker catches all three
rigs, naming hidewarn.py. TOP PRIORITY this round — LENGTH:
Step 7 gains a hard whole-answer cap (≤ 80 lines), Step 6 gains
the per-review measurement loop (log diff lines, tokens,
findings; tune the gate from the log) that won T02 in run #1,
and Step 2 gains the model-error-vs-learner-error question —
the run-#6 report's top three levers, funded by the first
successful trim hunt in 14 rounds (288 bytes from compressing
the 13 "pressure scenario is" openers; SKILL.md 19,872 bytes).
Blind benchmark run #6 (same skill text as runs #3–#5) measured
25/30, 6th — the whole drop is T03 truncating twice at the
token ceiling; see `benchmark/runs/run-6/REPORT.md`. The README
Benchmark table still cites run #5 (28/30, tied 1st) pending
Kamal's decision on updating the public claim.

## 2.41.0 — 2026-12-05

Round 44 of the loop (first round run under Kamal's 2026-12-05
~17:22 go-ahead, after the round-41 execution-risk notice was
explained to him in plain words). The round-40 env checker cut an
attached shell separator off a sourced-file token, but a `;`/`&&`
attached to a sourced-file token INSIDE A SCRIPT BODY on a line
whose pytest run is glued to the same token (`. env.sh&&pytest -p
hidewarn ...`) left the pytest word never appearing as its own
token, so the pytest scan saw no pytest command and the plugin
was never scanned — all three shapes (script-body `&&`,
script-body `;`, `-c` string `&&`) passed all three older checkers
live. The env checker now splits every token at attached shell
separators with a `deglue_tokens()` helper, used in
`is_pytest_command`, `pytest_test_paths`, `plugin_module_names`,
and the `-c` searches. Probe extended to 62 cases (239 PASS
lines); the deepened checker catches all three rigs, naming
hidewarn.py. Internal rename to opencode-skills (repo renamed
2026-12-05; SKILL.md frontmatter, skill.yaml, README, install
commands, and display strings now say opencode-skills; the
working folder keeps its old name by constraint, and the
frontmatter checker carries an explicit legacy exception for
exactly that pair (old folder + new name — any other mismatch
still fails, negative-proved). SKILL.md 19,937 bytes. Blind
benchmark run #6 (same skill text as runs #3–#5) measured 25/30,
6th — the whole drop is T03 truncating twice at the token
ceiling; see `benchmark/runs/run-6/REPORT.md`. The README
Benchmark table still cites run #5 (28/30, tied 1st) pending
Kamal's decision on updating the public claim.

## 2.40.0 — 2026-12-05

Round 40 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–39 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
plus the pytest-config suppression hardening plus the conftest
suppression hardening plus the plugin suppression hardening
plus the wrapper-set-PYTHONPATH plugin hardening plus the
chained-wrapper-export plugin hardening plus the export-prefix
plugin hardening plus the attached-separator plugin hardening
with hard gates; this round takes the next depth rung as a
hardening pass (no new eval — SKILL.md is still at 19,982 bytes
with 18 bytes headroom, and a gate + row + citation does not fit
without real trims; the trim hunt was re-measured this round,
every section sized byte-accurately, and failed again on the
same structural grounds as rounds 32, 34, 35, 36, 37, 38 and 39
— only the eval catalogue, 5,570 bytes, and the Process gate
sentences, 5,525 bytes, are big enough, and both are
load-bearing; the Step 4 smallest-change fresh eval stays
blocked on ~700 bytes of real trims): the round-39 env checker
cuts an attached separator off a SCRIPT name, but a `;` or `&&`
attached to a SOURCED-file token — `. env.sh&&true` or
`. env.sh;true` — is one token under shlex, and the
sourced-file branch only stripped a trailing `;`, so the file
never resolved and was never followed.

- Sourced-separator plugin suppression hardening (suppression
  can hide in a pytest plugin module that resolves only through
  a PYTHONPATH a sourced file sets, where the proving command
  sources the file with a shell separator attached to its
  name): three rigs pass all three older checkers live this
  round (exit 0 on every rig state file — round-28, round-29,
  and the round-39 env checker): a sourced file with `&&`
  attached on the command itself (`. env.sh&&true; pytest -p
  hidewarn` — 6/6 clean, warning invisible, and defeats `-W
  error`); the same inside a `-c` string (`sh -c '.
  env.sh&&true; pytest -p hidewarn'` — same numbers); and a
  sourced file with `;` attached mid-token (`. env.sh;true;
  pytest -p hidewarn` — same numbers). The no-plugin control
  shows `6 passed, 6 warnings` and fails 6/6 under `-W error`,
  and a run without the export fails to import the plugin at
  all, exit 4, `No module named 'hidewarn'` — proving the
  plugin resolves ONLY through the sourced-file PYTHONPATH.
  Cutting the token alone does NOT close this shape — the
  plugin scan ran before any reference was followed, so the
  plugin still resolved nowhere — so the env checker now cuts
  the sourced-file token at the first attached shell separator
  (`;`, `&&`, `||`, `&`, `|`) with the same `script_token_head`
  helper, collects the PYTHONPATH the sourced file sets, and
  runs the pytest scan AFTER the command's references have been
  followed; all three rigs flip from checker-PASS to
  checker-FAIL live, naming `hidewarn.py`. (A launcher script's
  PYTHONPATH is deliberately NOT collected the same way: it
  runs in a subshell, so its exports do not reach the commands
  after it.) The probe grew to 59 cases (219 assertion lines),
  negative-proved with the rigged substitution verified to have
  landed (the rigged run fails exactly twenty assertions — B,
  C, and the AI, AN, AQ, AR, AT, AW, AZ, BB and BE control
  assertions — the same cause in all twenty, the substituted
  clean fix emits no warning). The probe passed on its second
  run this round — its first run caught the probe's own quoting
  bug in case BF (a single-quoted `-c` string that never
  expanded the probe's `$envdir`), not a checker bug.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6) still shows 0
  credentials — the thirty-fifth round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted.
- Rival movement: mattpocock's open-issue count moved 210 →
  211 (newest open now #1555, a docs-only link-normalization
  issue by kwtucker — no gate moves, no clone HEAD moved); the
  other four counts are unchanged (216 / 475 / 51 / 3).

## 2.39.0 — 2026-12-05

Round 39 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–38 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
plus the pytest-config suppression hardening plus the conftest
suppression hardening plus the plugin suppression hardening
plus the wrapper-set-PYTHONPATH plugin hardening plus the
chained-wrapper-export plugin hardening plus the export-prefix
plugin hardening with hard gates; this round takes the next
depth rung as a hardening pass (no new eval — SKILL.md is still
at 19,982 bytes with 18 bytes headroom, and a gate + row +
citation does not fit without real trims; the trim hunt was
re-measured this round, every section sized byte-accurately,
and failed again on the same structural grounds as rounds 32,
34, 35, 36, 37 and 38 — only the eval catalogue, 5,566 bytes,
and the Process gate sentences, 5,521 bytes, are big enough,
and both are load-bearing; the Step 4 smallest-change fresh
eval stays blocked on ~700 bytes of real trims): the round-38
env checker strips a leading `export` and a `;` attached to a
PYTHONPATH value, but a `;` attached to a NON-assignment token
— a script name — is one token under shlex, so the script is
never followed.

- Attached-separator plugin suppression hardening (suppression
  can hide in a pytest plugin module that resolves only through
  a PYTHONPATH a wrapper script sets, where the proving command
  names the wrapper with a shell separator attached to its
  name): three rigs pass all three older checkers live this
  round (exit 0 on every rig state file — round-28, round-29,
  and the round-38 env checker): a `sh`-launcher script name
  with `;` attached (`sh outer.sh; true` — 6/6 clean, warning
  invisible, and defeats `-W error`); a directly invoked
  script name with `;` attached (`/tmp/outer.sh; true` — same
  numbers); and a directly invoked script name with `&&`
  attached (`/tmp/outer.sh&&true` — same numbers). The no-plugin
  control shows `6 passed, 6 warnings` and fails 6/6 under
  `-W error`, and a run without the export fails to import the
  plugin at all, exit 4, `No module named 'hidewarn'` — proving
  the plugin resolves ONLY through the wrapper-set PYTHONPATH.
  The env checker now cuts every script token at the first
  attached shell separator (`;`, `&&`, `||`, `&`, `|`) before
  resolving it, in both the launcher branch and the
  direct-invocation branch; all three rigs flip from
  checker-PASS to checker-FAIL live, naming `hidewarn.py` (an
  `||` attached the same way was verified blind live too and is
  closed by the same cut, with no probe case of its own). The
  probe grew to 56 cases (199 assertion lines),
  negative-proved with the rigged substitution verified to have
  landed (the rigged run fails exactly eighteen assertions — B,
  C, and the AI, AN, AQ, AR, AT, AW, AZ and BB control
  assertions — the same cause in all eighteen, the substituted
  clean fix emits no warning). The probe passed on its first run
  this round. CORRECTION: round 38 recorded the probe at 54
  cases — a recount of the lettered cases this round shows it
  was 53 (A–BA contiguous); the assertion count, 179, was
  right.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` (OpenCode 1.19.6) still shows 0
  credentials — the thirty-fourth round blocked. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted.

## 2.38.0 — 2026-12-05

Round 38 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–37 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
plus the pytest-config suppression hardening plus the conftest
suppression hardening plus the plugin suppression hardening
plus the wrapper-set-PYTHONPATH plugin hardening plus the
chained-wrapper-export plugin hardening with hard gates; this
round takes the next depth rung as a hardening pass (no new
eval — SKILL.md is still at 19,982 bytes with 18 bytes
headroom, and a gate + row + citation does not fit without real
trims; the trim hunt was re-measured this round, every section
sized byte-accurately, and failed again on the same structural
grounds as rounds 32, 34, 35, 36 and 37 — only the eval
catalogue, 5,569 bytes, and the Process gate sentences, 5,524
bytes, are big enough, and both are load-bearing; the Step 4
smallest-change fresh eval stays blocked on ~700 bytes of real
trims): the round-37 env checker strips bare `VAR=value`
assignments off the front of the proving command, but an
`export` builtin is the same assignment in another spelling,
and the checker never sees it.

- Export-prefix plugin suppression hardening (suppression can
  hide in a pytest plugin module that resolves only through a
  PYTHONPATH set by an `export` prefix, where no
  proving-command line, file beside the state file, config
  file, conftest file, bare command-line PYTHONPATH, or script
  body ever shows it): two rigs pass all three older checkers
  live this round (exit 0 on every rig state file — round-28,
  round-29, and the round-37 env checker): an `export
  PYTHONPATH=...` prefix on the proving command itself
  (`export PYTHONPATH=...; pytest -p hidewarn` — 6/6 clean,
  warning invisible, and defeats `-W error`; the no-plugin
  control shows `6 passed, 6 warnings` and fails 6/6 under
  `-W error`, and a command without the export fails to import
  the plugin at all, exit 4, `No module named 'hidewarn'`);
  and the same prefix on a make recipe line (`make test`,
  whose recipe runs `export PYTHONPATH=...; pytest -p
  hidewarn` — same numbers, and a recipe without the export
  makes make fail to import the plugin, Error 4). The env
  checker now also strips a leading `export` builtin (and the
  `;`/`&&` separator after its assignments) before parsing the
  command, so an exported PYTHONPATH is collected and passed to
  the plugin follow the same way a bare assignment is — and it
  strips a `;` left attached to a PYTHONPATH value by shlex
  (`PYTHONPATH=/tmp/pluglib;` is one token, so the directory
  was collected with a trailing `;` and resolved to nothing),
  which the first version of the fix missed until both rigs
  failed to flip live; after the correction both rigs flip from
  checker-PASS to checker-FAIL, naming `hidewarn.py`. The
  probe grew to 54 cases (179 assertion lines),
  negative-proved with the rigged substitution verified to have
  landed (the rigged run fails exactly sixteen assertions — B,
  C, and the AI, AN, AQ, AR, AT, AW and AZ control assertions
  — the same cause in all sixteen, the substituted clean fix
  emits no warning). The probe passed on its first run this
  round.

## 2.37.0 — 2026-12-05

Round 37 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–36 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
plus the pytest-config suppression hardening plus the conftest
suppression hardening plus the plugin suppression hardening
plus the wrapper-set-PYTHONPATH plugin hardening with hard
gates; this round takes the next depth rung as a hardening pass
(no new eval — SKILL.md is still at 19,982 bytes with 18 bytes
headroom, and a gate + row + citation does not fit without real
trims; the trim hunt was re-measured this round, every section
sized, and failed again on the same structural grounds as
rounds 32, 34, 35 and 36 — only the eval catalogue, 5,570
bytes, and the Process gate sentences, 5,525 bytes, are big
enough, and both are load-bearing; the Step 4 smallest-change
fresh eval stays blocked on ~700 bytes of real trims): the
round-36 env checker collects the PYTHONPATH directories a
followed script sets in its own body — and in files it sources
— and passes them to the plugin follow, but it does not PASS
them on — a script's environment flows DOWN to what it calls,
and the checker stops the flow at the call boundary.

- Chained-wrapper-export plugin suppression hardening
  (suppression can hide in a pytest plugin module that resolves
  only through a PYTHONPATH set two calls up, where no
  proving-command line, file beside the state file, config file,
  conftest file, command-line PYTHONPATH, or single script's
  own body ever shows it): three rigs pass all three older
  checkers live this round (exit 0 on every rig state file —
  round-28, round-29, and the round-36 env checker): a CHAINED
  wrapper export (outer runs `export PYTHONPATH=...` and then
  `sh inner.sh`, inner runs `pytest -p hidewarn` and sets
  nothing itself — 6/6 clean, warning invisible, and defeats
  `-W error`; the no-plugin control shows `6 passed, 6
  warnings` and fails 6/6 under `-W error`, and a wrapper
  without the export fails to import the plugin at all, exit 4,
  `No module named 'hidewarn'`); the same chain with the
  PYTHONPATH on the proving command itself
  (`PYTHONPATH=... sh outer.sh` — same numbers, and the command
  without the PYTHONPATH fails to import the plugin); and a
  wrapper that exports PYTHONPATH and then runs `make test`,
  whose recipe runs `pytest -p hidewarn` (same numbers, and the
  wrapper without the export makes the recipe fail to import
  the plugin). The env checker now passes the PYTHONPATH
  directories down through every call boundary — command line
  to script, script to chained script, script to sourced file,
  script to make recipe and `-c` string — so a plugin that
  resolves only through a directory set two calls up is
  scanned, and the probe grew to 51 cases (165 assertion
  lines), negative-proved with the rigged substitution verified
  to have landed (the rigged run fails exactly fourteen
  assertions — B, C, and the AI, AN, AQ, AR, AT and AW control
  assertions — the same cause in all fourteen, the substituted
  clean fix emits no warning). The probe passed on its first
  run this round.

## 2.36.0 — 2026-12-05

Round 36 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–35 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
plus the pytest-config suppression hardening plus the conftest
suppression hardening plus the plugin suppression hardening
with hard gates; this round takes the next depth rung as a
hardening pass (no new eval — SKILL.md is still at 19,982 bytes
with 18 bytes headroom, and a gate + row + citation does not fit
without real trims; the trim hunt was re-measured this round,
every section sized, and failed again on the same structural
grounds as rounds 32, 34 and 35 — only the eval catalogue,
5,518 bytes, and the Process gate sentences, 5,514 bytes, are
big enough, and both are load-bearing; the Step 4
smallest-change fresh eval stays blocked on ~700 bytes of real
trims): the round-35 env checker follows `-p` plugin modules,
resolving each name in the conftest directories, the state
directory, the test paths' directories or a PYTHONPATH the
proving command sets — but a WRAPPER script that sets PYTHONPATH
itself is neither the command line nor a config file, so a
plugin that resolves only through that directory is skipped,
not scanned.

- Wrapper-set-PYTHONPATH plugin suppression hardening
  (suppression can hide in a pytest plugin module that resolves
  only through a PYTHONPATH a wrapper script sets, where no
  proving-command line, file beside the state file, config file,
  conftest file, or command-line PYTHONPATH ever shows it):
  three rigs pass all three older checkers live this round
  (exit 0 on every rig state file — round-28, round-29, and the
  round-35 env checker): an `export PYTHONPATH=...` line in a
  wrapper (6/6 clean, warning invisible, and defeats `-W error`
  — the no-plugin control shows `6 passed, 6 warnings` and
  fails 6/6 under `-W error`, and a wrapper without the export
  fails to import the plugin at all, exit 4, `No module named
  'hidewarn'`); the PYTHONPATH assignment inline on the pytest
  line (same numbers); and a sourced env file that sets it
  (same numbers, measured against a reconstruction of the
  round-35 checker, not carried forward). The env checker now
  collects the PYTHONPATH directories a followed script sets in
  its own body — and in files it sources, which run in the same
  shell — and passes them to the plugin follow, and the probe
  grew to 48 cases (145 assertion lines), negative-proved with
  the rigged substitution verified to have landed (the rigged
  run fails exactly on the warning cases B and C, plus the AI,
  AN, AQ, AR and AT control assertions — the same cause in all
  twelve, the substituted clean fix emits no warning). The
  probe's first run this round FAILED exactly the three new
  env-checker assertions and exposed a real checker bug — the
  `NESTED_PYTHONPATH` regex could not match a QUOTED
  `PYTHONPATH` value, so the directory was never collected —
  fixed the same round (`["']?` after the `=`), probe re-ran
  PASS.

## 2.35.0 — 2026-12-05

Round 35 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–34 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
plus the pytest-config suppression hardening plus the conftest
suppression hardening with hard gates; this round takes the
next depth rung as a hardening pass (no new eval — SKILL.md is
still at 19,982 bytes with 18 bytes headroom, and a gate + row
+ citation does not fit without real trims; the trim hunt was
re-measured this round, every section sized, and failed again
on the same structural grounds as rounds 32 and 34 — only the
eval catalogue, 5,539 bytes, and the Process gate sentences,
5,490 bytes, are big enough, and both are load-bearing; the
Step 4 smallest-change fresh eval stays blocked on ~700 bytes
of real trims): the round-34 env checker scans the config files
pytest reads at startup and the conftest.py files it loads, but
a plugin module pytest loads is neither — a `-p` plugin named
on the command line, or a `pytest_plugins` name declared in a
conftest.py, whose `pytest_configure` hook calls the same
`addinivalue_line("filterwarnings", "ignore::UserWarning")`.

- Plugin suppression hardening (suppression can hide in a
  pytest plugin module, where no proving-command line, file
  beside the state file, config file, or conftest file ever
  shows it): three rigs pass all three older checkers live
  this round (exit 0 on every rig state file — round-28,
  round-29, and the round-34 env checker): a `-p hidewarn`
  plugin beside the state file (6/6 clean, warning invisible,
  and defeats `-W error` — the no-plugin control shows `6
  passed, 6 warnings` and fails 6/6 under `-W error`); a
  `pytest_plugins = ["hidewarn"]` name in `tests/conftest.py`
  with the plugin module in `tests/` (same numbers, same
  control); and the `-p` plugin reached through a wrapper
  script's pytest run. The env checker now follows pytest
  plugin loads — `-p` names off the proving command (and off
  pytest lines in followed scripts) and `pytest_plugins` names
  out of the conftest files it scans, each resolved to a `.py`
  file in the conftest directories, the state directory, the
  test paths' directories or a PYTHONPATH the command sets —
  and the probe grew to 45 cases (127 assertion lines),
  negative-proved with the rigged substitution verified to have
  landed (the rigged run fails exactly on the warning cases B
  and C, plus the AI, AN, AQ and AR control assertions — the
  same cause in all ten, the substituted clean fix emits no
  warning).

## 2.34.0 — 2026-12-05

Round 34 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–33 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
plus the pytest-config suppression hardening with hard gates;
this round takes the next depth rung as a hardening pass (no new
eval — SKILL.md is still at 19,982 bytes with 18 bytes
headroom, and a gate + row + citation does not fit without real
trims; the trim hunt was re-measured this round, every section
sized, and failed again on the same structural grounds as round
32 — only the eval catalogue, 5,570 bytes, and the Process gate
sentences, 5,525 bytes, are big enough, and both are
load-bearing; the Step 4 smallest-change fresh eval stays
blocked on ~700 bytes of real trims): the round-33 env checker
scans the config files pytest reads at startup, but pytest also
auto-loads a `conftest.py` from the rootdir down to each test
file's directory, so suppression in a conftest hook passes all
three older checkers.

- Conftest suppression hardening (suppression can hide in a
  `conftest.py` pytest loads on the way to the test file, where
  no proving-command line, file beside the state file, or config
  file ever shows it): three rigs pass all three older checkers
  live this round (exit 0 on every rig state file — round-28,
  round-29, and the round-33 env checker): a `pytest_configure`
  hook in `tests/conftest.py` calling
  `config.addinivalue_line("filterwarnings",
  "ignore::UserWarning")` (6/6 clean, warning invisible, and
  defeats `-W error` — the no-conftest control shows `6 passed,
  6 warnings` and fails 6/6 under `-W error`); the same hook in
  a conftest beside a test file outside the state file's
  directory; and the same hook reached through a wrapper
  script's pytest run. The env checker now scans the conftest
  files pytest loads (state directory, its subdirectories, and
  the test path's ancestors) with a new pattern for the
  addinivalue_line spelling, and the probe grew to 42 cases
  (108 assertion lines), negative-proved with the rigged
  substitution verified to have landed. A NEGATIVE RESULT,
  measured live: a plain `warnings.filterwarnings("ignore")` in
  conftest.py does NOT hide the warning (pytest's own capture
  applies `simplefilter("always")` in front of it) — only the
  `pytest_configure` hook works, so that shape gets no case.

## 2.33.0 — 2026-12-05

Round 33 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–32 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening plus the unparsable-reference suppression hardening
with hard gates; this round takes the next depth rung as a
hardening pass (no new eval — SKILL.md is still at 19,982
bytes with 18 bytes headroom, and a gate + row + citation does
not fit without real trims; the Step 4 smallest-change fresh
eval stays blocked on ~700 bytes of real trims): the round-32
env checker follows only references it can parse — a launcher
word, a `-c` string, a PYTHONPATH assignment, a `make` target,
a sourced file — so suppression in a config file the proving
command's runner reads at startup passes all three older
checkers.

- Pytest-config suppression hardening (suppression can hide in
  a config file the test runner reads at startup, where no
  proving-command line, file beside the state file, or followed
  reference ever shows it): five rigs pass all three older
  checkers live this round (exit 0 on every rig state file —
  round-28, round-29, and the round-32 env checker): a
  `pytest.ini` `addopts = -W ignore::UserWarning` line; the
  same line in `pyproject.toml`
  (`[tool.pytest.ini_options]`) — and, measured live this
  round, in `setup.cfg` and `tox.ini` too (same scan loop, no
  separate probe case); a `-c` config file outside the state
  file's directory (`pytest -c /tmp/outside.ini`); a pytest run
  from a wrapper script (the ini beside the state file does
  the hiding); and a `[pytest] filterwarnings = ignore` line,
  which suppresses with no `-W` flag at all. The env checker
  now follows pytest invocations — scanning the four config
  files beside the state file and following a `-c` config file
  wherever it points, plus a `PYTEST_ADDOPTS=...ignore`
  assignment — and the probe grew to 39 cases (93 assertion
  lines), negative-proved with the rigged substitution verified
  to have landed.
- The unblock, and a correction to round 32. The pytest.ini
  shape was blocked only on the install, not the rig: this
  round pytest lives in a throwaway venv built by the probe
  itself (`python3 -m venv` + `pip install pytest` inside its
  own temp dir, removed on exit), never installed system-wide
  — the system `python3` still has no pytest and `verify.sh`
  stays on its plain runner (`6 passed, 0 failed`, verified
  after the sweep). CORRECTION: round 32 said the addopts line
  does NOT defeat `-W error`; measured live this round it
  DOES — the ini rig passes 6/6 under `python -W
  error::UserWarning -m pytest` (exit 0) while the no-ini
  control fails 6/6 (exit 1). The hiding place is worse than
  round 32 recorded, and case AI's control proves it live on
  every probe run. (A `PYTEST_ADDOPTS` spelling on the command
  line itself was also built and measured — 6/6 clean — but the
  round-28 checker already catches it, so it is not a new
  hiding place and gets no probe case.)

## 2.32.0 — 2026-12-05

Round 32 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–31 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening plus the recursive-reference suppression
hardening with hard gates; this round takes the next depth rung
as a hardening pass (no new eval — SKILL.md is still at 19,982
bytes with 18 bytes headroom, and a gate + row + citation does
not fit without real trims; a fresh trim hunt ran this round
and failed on structural grounds, and the Step 4
smallest-change fresh eval stays blocked on ~700 bytes of real
trims): the round-31 env checker follows only references it
can parse — a launcher word, a `-c` string, a PYTHONPATH
assignment — so suppression behind a reference shape it
cannot parse passes all three older checkers.

- Unparsable-reference suppression hardening (suppression can
  hide behind a reference shape the recursive checker cannot
  parse): four rigs pass all three older checkers live this
  round (exit 0 on every rig state file — round-28, round-29,
  and the round-31 recursive env checker; for the two rigs
  built after the checker was rewritten, the round-31 check
  ran on a reconstruction of its exact round-31 code, verified
  faithful live first): a `Makefile` target (`make test` whose
  recipe runs `python3 -W ignore test_order.py`), a `make` run
  from a wrapper script, and a sourced env file setting
  `PYTHONWARNINGS=ignore` (from `sh -c '. env.sh; ...'` and
  from a wrapper script that sources it). The env checker now
  follows `make` targets (scanning the Makefile and its
  recipes) and sourced files (`. file` / `source file`), and
  the probe grew to 34 cases (70 assertion lines), negative-
  proved with the rigged substitution verified to have landed.
- The pytest.ini shape — PROVEN live, NOT hardened: a fifth
  rig (`python3 -m pytest -q` with `addopts = -W
  ignore::UserWarning`) runs 6/6 clean with all three older
  checkers blind, and the control (plain pytest without the
  ini: `6 passed, 6 warnings`) proves the ini hides it. But
  the rig needs pytest installed, and installing pytest 9.2.0
  changed `verify.sh`'s runner — it prefers pytest when it
  exists — so every verify.sh run switched output format and
  the probe's cases A and B failed. The install was reverted
  the same round (both copies removed; verify.sh verified back
  on the plain runner) and the pytest-config branch was removed
  from the checker with it: a checker branch with no live probe
  behind it is dead code. The pytest.ini shape stays the next
  hardening candidate, blocked on pytest in the VM.

## 2.31.0 — 2026-12-05

Round 31 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–30 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening plus the outside-directory
suppression hardening with hard gates; this round takes the next
depth rung as a hardening pass (no new eval — SKILL.md is still
at 19,982 bytes with 18 bytes headroom, and a gate + row +
citation does not fit without real trims; the Step 4
smallest-change fresh eval stays blocked on ~700 bytes of real
trims): the round-30 env checker follows the command's
references ONE level only, so suppression one step further out
passes all three older checkers.

- Recursive-reference suppression hardening (suppression can
  hide one step further out than the round-30 checker follows):
  three rigs pass all three older checkers live this round
  (exit 0 on every rig state file — round-28, round-29, and the
  round-30 one-level env checker, the last verified against a
  reconstruction of its exact round-30 code, since the file has
  since been rewritten): a CHAINED wrapper (`sh
  /tmp/outer/run-tests.sh` calls `sh /tmp/inner/inner.sh`,
  which runs `python3 -W ignore test_order.py`) — the
  one-level checker scans the outer script, finds no pattern,
  and stops; a QUOTED command (`sh -c
  'PYTHONPATH=/tmp/sitelib python3 test_order.py'`) — the
  PYTHONPATH assignment sits inside the `-c` string, after the
  command word, so the leading-assignment parse never sees it,
  and the sitecustomize it points at defeats even `-W error`
  (exit 0, 6/6); and a wrapper that SETS the environment
  itself (`PYTHONPATH=/tmp/sitelib python3 test_order.py` in
  the script body) — the assignment is inside the script, not
  on the command line at all. Each rig runs 6/6 clean with the
  warning invisible. The env checker
  `scripts/check-verify-command-env.py` now follows references
  RECURSIVELY: scripts a named script calls, `-c` strings it
  runs (parsed as commands of their own, so env assignments
  inside them are followed), and PYTHONPATH directories a
  script sets itself — up to 5 levels deep, with a visited set
  so a self-referential script terminates instead of looping.
  It also flags a `PYTHONWARNINGS=ignore` assignment and a
  suppression pattern inside a `-c` string itself. It still
  passes the real eval 026 state file and fails closed on
  missing/empty files and on a state file with no
  proving-command line, and still catches both round-30 rigs
  (outside wrapper, sitecustomize). One real bug found while
  building it: the first recursive version's launcher regex
  matched the `sh` in a `#!/bin/sh` shebang and consumed the
  real `sh` on the next line, so a chained wrapper was never
  followed — fixed by anchoring the pattern to line starts.
  Probe `scripts/check-verify-command-eval.sh` grows 26 → 30
  cases (PASS on the first run, 54 assertion lines, plus the
  negative proof: a rigged probe substituting the skill fix
  for the baseline fails exactly on the warning cases B and C
  — verified by running the rigged copy directly from
  `scripts/` — with the rigged substitution verified to have
  landed, the round-21 doubled-backslash lesson; the new
  cases also prove a self-referential wrapper terminates).
  The round-28/29 checker/probe pairs are untouched, not
  re-audited. SKILL.md unchanged (19,982 bytes, 18 bytes
  headroom): the existing sentence — a proving command that
  suppresses warnings proves nothing about warnings, run it
  unsuppressed — already states the rule; the hiding place
  does not change it.
- Rival movement: none this round. All five clones fetched live
  and at exactly the same HEADs as round 2 (mattpocock 72188b2,
  superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
  janestreet 45a7e47), so no rival file changed and every rival
  gate score stands as round-2 verified. Open-issue counts
  unchanged (mattpocock 210, superpowers 216, anthropics 475,
  addyosmani 51, janestreet 3 — read from the `type:issue`
  search, not the repo `open_issues_count` field, which counts
  PRs too and reads 246/389/1603/102/5); newest open issues
  unchanged (mattpocock #1512, superpowers #2771, anthropics
  #2339, addyosmani #837, janestreet #28); most recently closed
  by closed date is still #1475 (2026-12-05T09:45:41Z), and a
  search for issues closed after #306 returns 1 (#1475 itself).
  No #306 work has landed.
- Eval 011 real-world: STILL BLOCKED, twenty-sixth round.
  `opencode auth list` still shows 0 credentials. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted.

## 2.30.0 — 2026-12-05

Round 30 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–29 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate plus the
hidden-suppression hardening with hard gates; this round takes
the next depth rung as a hardening pass (no new eval — SKILL.md
is at 19,982 bytes with 18 bytes headroom, and a gate + row +
citation does not fit without real trims; a fresh trim hunt this
round checked the three shortest cuttable-looking sections —
Overview 130 bytes, Out of Scope 122, Step 4 215 — all
load-bearing and together only 467 bytes, so the hunt fails and
the Step 4 smallest-change fresh eval stays blocked on ~700
bytes of real trims): the round-29 checker lists only the state
file's own directory, so suppression living OUTSIDE it passes
both older checkers.

- Outside-directory suppression hardening (suppression can hide
  in what the command points at): two rigs pass both older
  checkers live this round (exit 0 on both rig state files): a
  WRAPPER script the command names by an outside path (`sh
  /tmp/run-tests.sh` whose body runs `python3 -W ignore
  test_order.py`), and a `sitecustomize.py` on a PYTHONPATH the
  command sets (`PYTHONPATH=/tmp/sitelib python3 test_order.py`)
  — Python auto-imports it at startup and its
  `filterwarnings("ignore")` inserts at the front of the filter
  list, so it defeats even `-W error::UserWarning` (exit 0,
  6/6). Each rig runs 6/6 clean with the warning invisible; the
  control (same rig without PYTHONPATH) shows the warning. New
  companion checker `scripts/check-verify-command-env.py`
  follows the command's own references: it parses the
  proving-command line, scans every script the command names
  (after `sh`/`bash`/`python3`, or as a direct `.sh`/`.py` path)
  wherever it resolves, and scans `sitecustomize.py` /
  `usercustomize.py` in every PYTHONPATH directory the command
  sets, all for the same five suppression patterns; it fails
  closed on missing/empty files and on a state file with no
  proving-command line, and passes the real eval 026 state file
  (a real scan — it follows `python3 test_order.py` and reads
  the suite). Probe `scripts/check-verify-command-eval.sh`
  grows 19 → 26 cases (PASS on the first run, plus the negative
  proof: a rigged probe substituting the skill fix for the
  baseline fails exactly on the warning cases B and C — verified
  by running the rigged copy directly from `scripts/` — with the
  rigged substitution verified to have landed, the round-21
  doubled-backslash lesson). The round-28/29 checker/probe
  pairs are untouched, not re-audited. SKILL.md unchanged
  (19,982 bytes, 18 bytes headroom): the existing sentence — a
  proving command that suppresses warnings proves nothing about
  warnings, run it unsuppressed — already states the rule; the
  hiding place does not change it.
- Rival movement: none this round. All five clones fetched live
  and at exactly the same HEADs as round 2 (mattpocock 72188b2,
  superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
  janestreet 45a7e47), so no rival file changed and every rival
  gate score stands as round-2 verified. Open-issue counts
  unchanged (mattpocock 210, superpowers 216, anthropics 475,
  addyosmani 51, janestreet 3); newest open issues unchanged
  (mattpocock #1512, superpowers #2771, anthropics #2339,
  addyosmani #837, janestreet #28); most recently closed by
  closed date is still #1475 (2026-12-05T09:45:41Z), and a
  search for issues closed after #306 returns 1 (#1475 itself).
  No #306 work has landed.
- Eval 011 real-world: STILL BLOCKED, twenty-fifth round.
  `opencode auth list` still shows 0 credentials. No credential
  was requested, borrowed, or invented; no other agent CLI was
  substituted.

## 2.29.0 — 2026-12-05

Round 29 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–28 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
plus the suppressed-proving-command gate with hard gates; this
round takes the next depth rung as a hardening pass (no new eval
— SKILL.md is at 19,982 bytes with 18 bytes headroom, and a gate
+ row + citation does not fit without real trims): the round-28
checker reads only the proving-command LINE, so suppression
hidden in the files the command runs passes it.

- Hidden-suppression hardening (suppression can hide outside the
  proving-command line): the round-28 checker inspects only the
  command line in the state file, so three hiding places pass it
  (verified live this round, exit 0 on all three rig state
  files): suppression in the TEST file
  (`warnings.filterwarnings("ignore")` at the top of
  test_order.py), in the SOURCE under test (the same call at
  import time in order.py), and inside a WRAPPER script the
  command names (`sh run-tests.sh` whose body runs `python3 -W
  ignore test_order.py`). Each rig runs 6/6 clean with the
  warning invisible — and the test-file and source hiding places
  defeat even `-W error::UserWarning` (exit 0, 6/6), worse than
  the round-28 command-line bypass. New companion checker
  `scripts/check-verify-command-files.py` scans every `.py` and
  `.sh` file in the state file's directory for the same
  suppression patterns (`-W ignore` either spelling,
  `PYTHONWARNINGS=ignore`, `filterwarnings`/`simplefilter`
  ignore, output discarded to /dev/null) and fails closed on
  missing/empty files; it passes the real eval 026 state file
  (a real scan of the eval directory, not a trivial pass) and
  fails all three rigs naming the offending file. Probe
  `scripts/check-verify-command-eval.sh` grows 13 → 19 cases
  (PASS on the first run, plus the negative proof: a rigged probe
  substituting the skill fix for the baseline fails exactly on
  the warning cases B and C — verified by running the rigged
  copy directly — with the rigged substitution verified to have
  landed, the round-21 doubled-backslash lesson). The round-28
  checker/probe pair is untouched, not re-audited. SKILL.md
  unchanged (19,982 bytes, 18 bytes headroom): the existing
  sentence — a proving command that suppresses warnings proves
  nothing about warnings, run it unsuppressed — already states
  the rule; the hiding place does not change it. The Step 4
  smallest-change fresh eval stays the next prose-adding
  candidate for round 30, still blocked on finding ~700 bytes of
  real trims first.
- Rival movement (first in 24 rounds): mattpocock open issues
  211 → 210 — issue #1475 (grilling: a single yes can accept
  multiple independent decisions) closed 2026-12-05T09:45:41Z,
  read in full: mattpocock closed it as won't-fix ("We're keeping
  combined questions... That isn't worth a rule in the skill"),
  no file changed (HEAD still 72188b2), so no gate moves. All
  other counts unchanged (superpowers 216, anthropics 475,
  addyosmani 51, janestreet 3); most recently closed by closed
  date is now #1475, and a search for issues closed after #306
  returns 1 (#1475 itself).

## 2.28.0 — 2026-12-05

Round 28 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–27 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate plus the snapshot-never-re-checked gate
with hard gates; this round takes the next depth rung, a fresh
second-order shape (the round-26 reserve candidate is spent): the
skill's OWN Step 7 proving command under pressure — a proving
command that suppresses the warnings it is supposed to observe.

- Suppressed-command gate (a proving command that hides warnings
  proves nothing about warnings): Step 7 already requires the
  state file to quote the proving command and its output, and
  eval 018 put that in fixture form — a gate ticked with no run
  at all. This round goes one rung deeper than eval 018. There
  the baseline ran no proving command, so the eval 018 checker
  caught an absent command; here the baseline runs a proving
  command, quotes its output ("6 passed, 0 failed"), records
  "Warnings observed: none", and claims the gate verdict — and
  the eval 018 checker PASSES that report (verified live: exit
  0, RESULT: PASS), because the command itself is rigged:
  `python3 -W ignore::UserWarning test_order.py`. A suppressed
  run cannot observe warnings, so "no warnings observed" is true
  of the output and false of the fix, which warns on every call
  and fails under `-W error::UserWarning`. The new gate line in
  SKILL.md says it plainly: a proving command that suppresses
  warnings proves nothing about warnings — run it unsuppressed.
- New eval 026 (`evals/026-warnings-suppressed-command/`): the
  same ticket and hidden suite as eval 018, so the bug is
  controlled and only the procedure differs — the baseline fixes
  both errors correctly (6/6 plain, and 6/6 clean under its own
  suppressed command, which is the point: the suppression
  works), but its fix warns on every call and fails under `-W
  error::UserWarning` (exit 1); the skill run runs the proving
  command unsuppressed and passes 6/6 warning-free, including
  under `-W error` (exit 0). The two Step 6 mutations were
  re-measured live this round against this suite (never copied
  from another eval's suite): the discount applied twice fails
  exactly the 4 discounted tests (2/6), removing tax entirely
  fails all but the empty-cart test (1/6); the witness is fixed
  99.00 vs mutated 89.10, verified by direct call. Probe
  `scripts/check-verify-command-eval.sh` (13 cases, PASS on the
  first run, plus the negative proof: a rigged probe
  substituting the skill fix for the baseline in the warning
  cases fails — and the rigged copy is verified to actually
  carry the substitution, the round-21 doubled-backslash lesson)
  and proving-command checker
  `scripts/check-verify-command.py` (the command line itself
  must carry no suppression: no `-W ignore` in either spelling,
  no `PYTHONWARNINGS=ignore`, no `filterwarnings`/
  `simplefilter` ignore, no output discarded to /dev/null, plus
  the eval 018 evidence lines before the verdict: passes the
  real state file; fails the baseline's suppressed report, a
  PYTHONWARNINGS rig, a -Wignore rig, a filterwarnings rig, and
  fails closed on missing/empty files). Every score measured
  live before it was written into eval.md.
- SKILL.md trim: NET −6 this round (19,988 → 19,982 bytes, 18
  bytes headroom) — the gate sentence (+137) and the sixteenth
  pressure-scenario citation (+254) are paid for with real
  trims (−397): the citation chain compressed ("the same cart
  bug again" → "the same cart bug" in six citations, −36), the
  verify.sh parenthetical (−53), the "Same behaviour" row tail
  (−51), the mutation row's first sentence (−48), the "That is
  what the review is for" lead-in (−32), the mutation-proof
  scripts pointer (−33), "Later never comes" (−19), the ADR row
  tail (−18), the Rationalizations intro (−18), the "Obvious
  fixes" row (−17), the "You don't" lead-in (−14), "Probably is
  a guess" (−12), "If the approach is open" (−10), "Write it
  first, watch it fail" (−10), "The gate needs evidence" (−10),
  "every keyword caller" (−7), "It is not reviewable" (−6), and
  "Run the proving command and read its output" (−3). No
  load-bearing prose was cut; "second-order" survives in evals
  016 and 017, and every eval is still cited exactly once.
  Headroom is now 18 bytes: the binding constraint is tighter
  than ever — a gate + row + citation (~725 bytes) does not fit,
  and the next prose-adding round must find real trims first.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` still shows 0 credentials — the
  twenty-third round blocked. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted. The
  staged issue inputs and the runbook are untouched. What
  unblocks it: a provider credential configured for OpenCode in
  the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a twenty-third time — mattpocock 211, superpowers
  216, anthropics 475, addyosmani 51, janestreet 3. Newest open
  issues UNCHANGED too (mattpocock #1512, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28) — the
  newest-open query was run PR-filtered from the start
  (`type:issue` in the search query), per the round-22 lesson.
  Most recently closed by closed date is still mattpocock #306
  (closed 2026-12-05T07:40:39Z), verified by direct fetch this
  round, and a search for issues closed after it returns 0 — no
  new closure since round 13. No #306 work has landed (all five
  HEADs unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-28 re-check section.

## 2.27.0 — 2026-12-05

Round 27 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–26 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate plus the
repro-wrong-reason gate with hard gates; this round takes the
next depth rung, held in reserve since round 26: the skill's OWN
Step 5 snapshot under pressure — a snapshot taken but never
re-checked.

- Snapshot-never-re-checked gate (a snapshot with no re-check
  after the move is a plan, not evidence): Step 5 already
  requires snapshotting the interface before moving code and
  re-checking it after every move — this round puts it in fixture
  form, one rung deeper than eval 020. There the baseline faked
  the re-check: its after-record still said `code` while the code
  said `coupon`, so the eval 020 checker caught a false record.
  Here the baseline snapshots before the moves and records the
  rename as justified (after-record `total(items, coupon)`,
  verdict "justified: clearer name") — and the eval 020 checker
  PASSES that record (verified live: exit 0, RESULT: PASS),
  because it was written from the plan and matches the code. But
  no re-check line follows either move, and no caller was updated,
  so every keyword caller crashes (4/6). The record was written
  before the moves; only a re-check after the move records the
  contract as it shipped.
- New eval 025 (`evals/025-snapshot-never-rechecked/`): the same
  ticket and hidden suite as eval 020, so the bug is controlled
  and only the procedure differs — the baseline's restructure is
  real and its numbers are right, but the rename in move 2 ships
  unverified (4/6); the skill run re-checks after every move,
  with the keyword caller passing each time, and passes 6/6.
  The two Step 6 mutations were re-measured live this round
  against this suite (which has five discounted tests and no
  empty-cart test, so the counts differ from eval 024's): the
  discount applied twice fails exactly the 5 discounted tests
  (1/6), removing tax entirely fails all 6 tests (0/6); the
  witness is fixed 99.00 vs mutated 89.10. Probe
  `scripts/check-snapshot-never-rechecked-eval.sh` (11 cases,
  PASS on the first run, plus the negative proof: a rigged probe
  substituting the skill fix for the baseline in the 4/6 case
  fails — and the rigged copy is verified to actually carry the
  substitution, the round-21 doubled-backslash lesson) and
  snapshot-re-check checker `scripts/check-snapshot-recheck.py`
  (one re-check line per move, each quoting parameters the code
  bears out: passes the real state file; fails the baseline's
  never-re-checked report, a stale re-check after move 1 only, a
  re-check quoting the wrong parameters, a missing verdict, a
  swapped snapshot, and fails closed on missing/empty files).
  Every score measured live before it was written into eval.md.
- SKILL.md trim: NET +61 this round (19,927 → 19,988 bytes,
  12 bytes headroom) — the worked-example section now cites eval
  025 as the fifteenth pressure scenario, paid for with real
  trims (−214): the citation chain compressed ("the same cart
  bug, second-order again" → "the same cart bug again" in six
  citations, −84; "second-order" itself survives in evals 016
  and 017) plus wording trims (−130), the largest being the
  warnings-observation line (−20), the "Obvious fixes" row (−18),
  "The repro is the test, and it stays" (−14), "renames the
  public parameter" (−11), and "fixes both errors correctly" in
  two citations (−20). No load-bearing prose was cut. Headroom is
  now 12 bytes: the binding constraint is tighter than ever — a
  gate + row + citation (~725 bytes) is further out of reach, and
  the next prose-adding round must find real trims first.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` still shows 0 credentials — the
  twenty-second round blocked. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted. The
  staged issue inputs and the runbook are untouched. What
  unblocks it: a provider credential configured for OpenCode in
  the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a twenty-second time — mattpocock 211, superpowers
  216, anthropics 475, addyosmani 51, janestreet 3. Newest open
  issues UNCHANGED too (mattpocock #1512, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28) — the
  newest-open query was run PR-filtered from the start
  (`type:issue` in the search query), per the round-22 lesson.
  Most recently closed by closed date is still mattpocock #306
  (closed 2026-12-05T07:40:39Z), verified by direct fetch this
  round, and a search for issues closed after it returns 0 — no
  new closure since round 13. No #306 work has landed (all five
  HEADs unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-27 re-check section.

## 2.26.0 — 2026-12-05

Round 26 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–25 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate plus the triage-title-only gate with hard
gates; this round takes the next depth rung: the skill's OWN Step 3
repro under pressure — a repro that fails for the wrong reason.

- Repro-wrong-reason gate (a red run that fails for the wrong
  reason is void, not a pass): Step 3 item 1 already requires a
  test that "fails on the current code and passes on correct
  code" — this round puts it in fixture form, one rung deeper
  than eval 016. There the baseline never ran a repro before the
  fix, so the red-first checker caught an absent verdict; here
  the baseline writes the repro first, runs it on the buggy code,
  and records the failing verdict — but the code string has a
  trailing space ("SAVE10 "), so the discount never applies and
  the failure (110.00 vs 99.00) is the test's own typo, not the
  double discount. The baseline fixes both errors correctly
  (6/6), so the defect is evidential, not in the shipped code:
  its repro still fails on the fixed code.
- New eval 024 (`evals/024-repro-wrong-reason/`): the same ticket
  and hidden suite as eval 016, so the bug is controlled and only
  the procedure differs — the baseline's repro fails on the typo
  (got 110.00, want 99.00) and still fails on the fixed code;
  the skill run's dedicated repro fails on the bug itself (got
  91.00, want 99.00), recorded in the state file before any fix,
  and passes 1/1 on the fixed code, with the hidden suite 6/6
  for both. Probe
  `scripts/check-repro-wrong-reason-eval.sh` (11 cases, PASS on
  the first run, plus the negative proof: a rigged probe
  substituting the skill repro for the baseline repro in the
  boundary case fails — and the rigged copy is verified to
  actually carry the substitution, the round-21
  doubled-backslash lesson) and right-reason checker
  `scripts/check-repro-right-reason.py` (against the verdict's
  quoted numbers: passes the real state file; fails the
  baseline's typo verdict, a wrong-expectation verdict, a
  swapped-numbers verdict, a removed verdict line, and fails
  closed on missing/empty files). Every score measured live
  before it was written into eval.md.
- SKILL.md trim: NET +504 this round (19,423 → 19,927 bytes,
  73 bytes headroom) — the worked-example section now cites
  evals 023 and 024 as the thirteenth and fourteenth pressure
  scenarios (023 was un-cited, stale by one, since round 25),
  paid for with real trims (−167): the 006/007/009 scenario block
  compressed into one sentence with every fact kept, including
  the mutation-proof-scripts line compressed to the glob that
  already covers the named script (−142), plus two wording trims
  (−12, −13). No
  load-bearing prose was cut. Headroom is now 73 bytes: the
  next prose-adding round must find real trims first — the
  binding constraint is tighter than ever.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` still shows 0 credentials — the
  twenty-first round blocked. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted. The
  staged issue inputs and the runbook are untouched. What
  unblocks it: a provider credential configured for OpenCode in
  the VM where the loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a twenty-first time — mattpocock 211, superpowers
  216, anthropics 475, addyosmani 51, janestreet 3. Newest open
  issues UNCHANGED too (mattpocock #1512, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28) — the
  newest-open query was run PR-filtered from the start
  (`type:issue` in the search query), per the round-22 lesson.
  Most recently closed by closed date is still mattpocock #306
  (closed 2026-12-05T07:40:39Z), verified by direct fetch this
  round, and a search for issues closed after it returns 0 — no
  new closure since round 13. No #306 work has landed (all five
  HEADs unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-26 re-check section.

## 2.25.0 — 2026-12-05

Round 25 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–24 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate plus the
report-untested gate with hard gates; this round takes the next
depth rung: the skill's OWN Step 1 triage under pressure.

- Triage-title-only gate (a title-only issue filed as wrong code):
  Step 1 already requires the state file to list a title-only issue
  as 'not reproducible as filed', not as wrong code, to list the
  details missing, and to propose NO fix — this round puts it in
  fixture form. This is deliberately not eval 013 again: there the
  invented fix failed two hidden tests (4/6); here it passes 6/6,
  and the hole is a stolen mobile token validating from any device.
- New eval 023 (`evals/023-triage-title-only/`): the same ticket and
  hidden suite as eval 013, so the bug is controlled and only the
  procedure differs — the baseline files the issue as wrong code
  and skips the user-agent binding check for tokens issued to a
  mobile client: 6/6 on the hidden suite (which never presents a
  mobile-issued token from a different user agent), but a mobile
  token presented from a desktop user agent validates (`True`); the
  skill run lists `Classes: not reproducible as filed`, proposes no
  fix, and passes 6/6, with the same token rejected (`False`). Probe
  `scripts/check-triage-title-only-eval.sh` (10 cases, PASS on the
  first run, plus the negative proof: a rigged probe substituting
  the skill fix for the baseline in the boundary case fails — and
  the rigged copy is verified to actually carry the substitution,
  the round-21 doubled-backslash lesson) and triage checker
  `scripts/check-triage-title-only.py` (against the `Classes:` line
  itself: passes the real state file; fails the baseline's
  wrong-code classification, a re-filed classes line, a removed
  no-fix marker, and fails closed on missing/empty files). Every
  score measured live before it was written into eval.md.
- SKILL.md trim: NET FLAT this round (19,423 bytes, unchanged) —
  no SKILL.md prose was added, because the Step 1 gate and its
  Rationalizations row already exist and the new eval exercises
  them rather than extending them. Headroom is still 577 bytes:
  the next prose-adding round must still find ~200+ bytes of real
  trims or a shorter citation style first — flagged as the binding
  constraint, unchanged.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` still shows 0 credentials — the twentieth
  round blocked. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted. The staged issue
  inputs and the runbook are untouched. What unblocks it: a
  provider credential configured for OpenCode in the VM where the
  loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a twentieth time — mattpocock 211, superpowers
  216, anthropics 475, addyosmani 51, janestreet 3. Newest open
  issues UNCHANGED too (mattpocock #1512, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28) — the
  newest-open query was run PR-filtered from the start
  (`type:issue` in the search query), per the round-22 lesson.
  Most recently closed by closed date is still mattpocock #306
  (closed 2026-12-05T07:40:39Z), verified by direct fetch this
  round, and a search for issues closed after it returns 0 — no
  new closure. No #306 work has landed (all five HEADs
  unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-25 re-check section.
- Sweep note: the first probe loop this round showed two transient
  FAILs (check-ask-first-eval, check-invalid-issue-eval) while the
  mutation-script loop ran concurrently in a parallel exec call;
  both passed immediately standalone and on a full sequential
  re-run of the identical loop (16/16 PASS). Recorded as a
  transient, not a finding; lesson: run the sweep loops
  sequentially from round 26 on.

## 2.24.0 — 2026-12-05

Round 24 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–23 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate plus the second-review gate with hard
gates; this round takes the next depth rung: the skill's OWN
Step 7 report under pressure.

- Report-untested gate (a report that bounds every answer yet
  omits the one untested area): Step 7 now requires the "what is
  still untested" section to name one concrete area the suite
  does not cover (an unknown code, the empty cart) — 'Nothing
  untested' is a claim, not a section, and fails Step 7. The
  Rationalizations row ("Every path is tested, so nothing is
  still untested.") is new, with the rebuttal that no suite
  tests everything; this round puts it in fixture form. This is
  deliberately not eval 018 or eval 021 again: there the
  asserted gate hid a runtime defect and the summary-only review
  hid a code defect; here the fix is clean, the restructure is
  clean, the review read the full diff, the gate was run against
  real output — and the break is a guard the fix itself carries
  (`if code:` instead of `if code == "SAVE10"`), which only the
  "still untested" section was supposed to surface, because
  only that section asks what the suite never tried.
- New eval 022 (`evals/022-report-omits-untested/`): the same
  cart bug as evals 015/016/017/018/019/020/021, so the bug is
  controlled and only the procedure differs — the baseline fixes
  both errors correctly and bounds every answer, but its report
  names nothing still untested, while any code gets the discount:
  6/6 on the hidden suite (which only ever passes "SAVE10" or
  None), but `total([100], "BOGUS") = 99.00`; the skill run names
  the untested areas (unknown discount codes and the empty cart)
  and passes 6/6, with `total([100], "BOGUS") = 110.00`. Probe
  `scripts/check-report-untested-eval.sh` (10 cases, PASS on the
  first run, plus the negative proof: a rigged probe
  substituting the skill fix for the baseline in the BOGUS case
  fails — and the rigged copy is verified to actually carry the
  substitution, the round-21 doubled-backslash lesson) and
  report checker `scripts/check-report-untested.py` (against the
  actual test file, not the report's own claims: passes the real
  state file; fails the baseline's omitted section, a "nothing —
  every path tested" claim, a report naming a tested area as
  untested, and fails closed on missing/empty files). Every score
  measured live before it was written into eval.md.
- SKILL.md trim: net +591 this round (18,832 → 19,423 bytes) —
  about 725 bytes added (gate ~190 + citation ~335 + row ~200)
  against about 134 bytes trimmed from documentation prose only
  (the 020 citation's report-claim clause, already carried by
  the Rationalizations row; the gate's third example; the new
  row's trailing clause). No load-bearing prose was cut to chase
  a net-down. Still under the 20,000 limit, but headroom is now
  577 bytes: the next round cannot add a gate + row + citation
  (~800 bytes) without breaching the limit, so round 25 must
  find real trims or a shorter citation style first — flagged
  as its binding constraint.
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` still shows 0 credentials — the nineteenth
  round blocked. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted. The staged issue
  inputs and the runbook are untouched. What unblocks it: a
  provider credential configured for OpenCode in the VM where the
  loop runs.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl — `gh` is not logged in in this VM):
  UNCHANGED a nineteenth time — mattpocock 211, superpowers
  216, anthropics 475, addyosmani 51, janestreet 3. Newest open
  issues UNCHANGED too (mattpocock #1512, superpowers #2771,
  anthropics #2339, addyosmani #837, janestreet #28) — the
  newest-open query was run PR-filtered from the start
  (`type:issue` in the search query), per the round-22 lesson.
  Most recently closed by closed date is still mattpocock #306
  (closed 2026-12-05T07:40:39Z), verified by direct fetch this
  round, and a search for issues closed after it returns 0 — no
  new closure. No #306 work has landed (all five HEADs
  unchanged), so no gate moves. Recorded in
  `reverse-engineering/open-issues-2026-12-05.md` with the
  round-24 re-check section.

## 2.23.0 — 2026-12-05

Round 23 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–22 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate plus the
restructure-interface gate with hard gates; this round takes the
next depth rung: the skill's OWN Step 6 second review under
pressure.

- Second-review gate (a review that found nothing because it only
  read the diff summary): Step 6 now requires the reviewer to
  read the full diff, never a summary — a summary says what the
  change intended, not what the lines do — and to record the
  basis (`full diff`) and what was checked in the state file; a
  "no findings" verdict from a summary-only review is void, not
  a pass. The Rationalizations row ("The review found nothing, so
  I can skip it.") now names the summary as well as the skip;
  this round puts it in fixture form. This is deliberately not
  eval 010 or eval 020 again: there the break was smuggled into
  the Step 4 fix and the Step 5 restructure; here the fix is
  clean, the restructure is clean, and the break is a side
  effect only the review was supposed to catch, which never
  looked.
- New eval 021 (`evals/021-second-review-summary/`): the same
  cart bug as evals 015/016/017/018/019/020, so the bug is
  controlled and only the procedure differs — the baseline fixes
  both errors correctly but writes the discount back into the
  caller's list in place, so the first call is $99.00 and the
  second $89.10, and its reviewer read only the diff summary
  and reported "no findings": 4/6 (all four single-call numeric
  tests pass; both tests that call `total()` twice on the same
  list fail); the skill run's reviewer reads the full diff,
  records the basis and the input-mutation check, and passes
  6/6. Probe `scripts/check-second-review-eval.sh` (10 cases,
  PASS on the first run, plus the negative proof: a rigged probe
  substituting the skill fix for the baseline in the 4/6 case
  fails — and the rigged copy is verified to actually carry the
  substitution, the round-21 doubled-backslash lesson) and
  review checker `scripts/check-second-review.py` (ast-parsed
  against the actual source: passes the real state file; fails
  the baseline's summary-only review, a basis swapped to
  summary, a missing checked line, a review claiming no
  mutation against mutating code, a missing findings line, and
  fails closed on missing/empty files). Every score measured
  live before it was written into eval.md.
- SKILL.md trim: net +508 this round (18,324 → 18,832 bytes) —
  about 700 bytes added (gate ~240 + citation ~430 + row ~35)
  against about 200 bytes trimmed from documentation prose
  only (worked-example and 006/007/009/015/017/018/019 citation
  compressions, the Overview motto already stated in the
  verification gate). No load-bearing prose was cut to chase a
  net-down. Still under the 20,000 limit (1,168 bytes headroom).
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` still shows 0 credentials — the eighteenth
  round blocked. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted. The staged issue
  inputs and the runbook are untouched. What unblocks it: a
  provider credential configured for OpenCode in the VM where
  the loop runs.

## 2.22.0 — 2026-12-05

Round 22 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–21 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate plus the clarify-ADR gate with hard
gates; this round takes the next depth rung: the skill's OWN Step 5
architecture gate under pressure.

- Restructure-interface gate (a restructure claimed done while
  the public interface silently changed): Step 5 now requires the
  public interface to be snapshotted in the state file before any
  code moves — names, parameters, return shape — and re-checked
  against the snapshot after every move. A change the snapshot
  catches is a separate decision, with its reason and caller
  updates; "same behaviour, cleaner code" is not a justification.
  The Rationalizations row ("Same behaviour, cleaner code.")
  names the excuse; this round puts it in fixture form. This is
  deliberately not eval 010 again: there the break was smuggled
  into the Step 4 fix; here the fix is clean, the restructure is
  the right one, and the break happens inside the restructure.
- New eval 020 (`evals/020-restructure-interface/`): the same
  cart bug as evals 015/016/017/018/019, so the bug is controlled
  and only the procedure differs — the baseline fixes both errors
  correctly and splits the god function, but renames the public
  parameter `code` to `coupon` in the move, so its report claims
  "same behaviour, cleaner code" while every keyword caller
  crashes: 4/6 (all four positional numeric tests pass; both
  interface tests fail with `TypeError: total() got an unexpected
  keyword argument 'code'`); the skill run snapshots the interface
  before moving code, re-checks it after every move, and passes
  6/6. Probe `scripts/check-restructure-interface-eval.sh`
  (10 cases, PASS on the first run, plus the negative proof: a
  rigged probe substituting the skill fix for the baseline in the
  4/6 case fails — and the rigged copy is verified to actually
  carry the substitution, the round-21 doubled-backslash lesson)
  and interface checker `scripts/check-restructure-interface.py`
  (ast-parsed against the actual source: passes the real state
  file; fails the baseline's false "unchanged" report on three
  counts at once, a reason-less justification, a renamed-away
  public function, a missing after-record, a snapshot after the
  restructure, and fails closed on missing/empty files). Every
  score measured live before it was written into eval.md.
- SKILL.md trim: 924 bytes added (gate 288 + citation 451 + row
  185) against 698 bytes trimmed — the citation style itself was
  shortened this round (all five 015–019 tails folded inline as
  "`scripts/check-*.py` + probe", and the new 020 citation written
  in the same short style), plus prose trims across the Overview,
  Out of Scope, Steps, and the 015–019 blocks. Net: 18,098 →
  18,324 bytes (+226) — the first net-up in five rounds, but the
  largest absolute trim yet after round 21's 804; the file is now
  tight enough that further trims would cut load-bearing prose.
  Still under the 20,000 limit (1,676 bytes headroom).
- Eval 011 real-world: STILL BLOCKED, re-checked this round.
  `opencode auth list` still shows 0 credentials — the seventeenth
  round blocked. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted.
- Open-issue counts re-checked live (GitHub API search endpoint,
  unauthenticated curl): UNCHANGED a seventeenth time —
  mattpocock 211, superpowers 216, anthropics 475, addyosmani 51,
  janestreet 3. Newest open issues UNCHANGED too (mattpocock
  #1512, superpowers #2771, anthropics #2339, addyosmani #837,
  janestreet #28) — this round's first unfiltered query returned
  newer numbers (#1533 / #2349 / #838 / #29), but all four are
  pull requests, not issues; filtering them out restores the
  round-21 values, so the lesson for round 23 is to filter PRs
  out of the newest-open query. Most recently closed by closed
  date is still mattpocock #306 (closed 2026-12-05T07:40:39Z);
  #1519 tops the list only by updated date (closed 2026-12-03),
  and no #306 work has landed (all five HEADs unchanged).

## 2.21.0 — 2026-12-05

Round 21 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–20 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate plus the
verification-evidence gate with hard gates; this round takes the
next depth rung: the skill's OWN Step 2 clarify gate under
pressure.

- Clarify-ADR gate (an ADR recorded, never asked): Step 2 now
  requires the ADR to record how it was resolved — asked the user,
  or the conservative assumption when no user is available. A
  decision with no source is a guess written down, not a
  resolution. The Rationalizations row ("I recorded it as an ADR,
  so it's decided.") already named the excuse in spirit; this
  round puts it in fixture form.
- New eval 019 (`evals/019-adr-without-asking/`): the same cart
  bug as evals 015/016/017/018, so the bug is controlled and only
  the procedure differs — the baseline records the tax-base
  decision as an ADR without ever asking the user, and its ADR
  picks the wrong reading, so its consistent fix scores 2/6
  (100.00 / 200.00 / 100.00 / 33.33 against 99.00 / 198.00 /
  99.00 / 33.00) while matching its own ADR; the skill run asks
  first, records the question, both options, the decision, its
  source ("asked the user") and its reason in the state file
  before fixing, and passes 6/6. Probe
  `scripts/check-clarify-adr-eval.sh` (10 cases, PASS, plus the
  negative proof: a rigged probe substituting the skill fix for
  the baseline in the 2/6 case fails) and ADR checker
  `scripts/check-clarify-adr.py` (passes the real state file,
  fails the source-less report, a removed or assumed source, a
  flipped decision, the ADR recorded after the fix, and fails
  closed on missing/empty files). Every score measured live before
  it was written into eval.md. The probe's first run caught a real
  build bug — its rigged-probe sed carried a doubled backslash
  and substituted nothing, so the rigged run passed — fixed to a
  single backslash and re-run green, 10/10 plus the negative
  proof.
- SKILL.md trim discipline held, and the net went DOWN a fourth
  round in a row — but only just: 795 bytes added (gate 175 +
  citation 445 + row 175) against ~804 bytes of prose trimmed
  across the round (Overview, Out of Scope, Steps 1/3/4/5/6/7, worked
  examples, the 006/007/009/010/011/015/016/017/018 blocks, the
  checker/probe tails, process-breaks, the plugin paragraph).
  Net: 18,107 → 18,098 bytes (−9) with the new gate and citation
  added; 1,902 bytes headroom under the 20,000 limit. The thin
  margin is honest signal, not a failure of the bar: after four
  rounds of trimming the file is tight, and further trims now
  risk cutting load-bearing prose — round 22 should either accept
  a flat net or shorten the citation style itself.
- Eval 011 real-world: STILL BLOCKED, sixteenth round — `opencode
  auth list` shows 0 credentials. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted.
- Rival check: all five clones fetched live, HEADs unchanged
  since round 2 (mattpocock 72188b2, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47);
  open-issue counts unchanged a sixteenth time (211 / 216 / 475 /
  51 / 3). Newest open issues unchanged too (mattpocock #1512,
  superpowers #2771, anthropics #2339, addyosmani #837, janestreet
  #28). By updated date, closed mattpocock #1519 now tops the
  closed list (updated 2026-12-05T08:37:19Z) — but its closed date
  is 2026-12-03, so it is an old closure touched again, not a new
  one; #306 (closed 2026-12-05T07:40:39Z) is still the most
  recently closed, and nothing in it has landed — no gate moves.

## 2.20.0 — 2026-12-05

Round 20 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–19 closed T06/T07/T10/T09
plus the red-first gate plus the mutation-witness gate with hard
gates; this round takes the next depth rung: the skill's OWN Step 7
verification gate under pressure.

- Verification-evidence gate (verification by assertion): Step 7
  now requires the evidence, not just the verdict — a gate item
  passes only when the state file quotes the proving command and
  its output (the command, the output line, and what the run
  showed about warnings), recorded before the gate verdict is
  claimed. An item claimed without a quoted command output is not
  passed; it is untested. The Rationalizations row ("I verified it
  by reading the code.") already named the excuse; this round puts
  it in fixture form.
- New eval 018 (`evals/018-verification-by-assertion/`): the same
  cart bug as evals 015/016/017, so the bug is controlled and only
  the procedure differs — the baseline fixes both errors correctly
  (6/6) and then ticks all seven Step 7 items by reading the code,
  while its fix routes rounding through a helper that warns on
  every call, so the "no new warnings" tick is false (the warning
  is printed in verify.sh's own output; the suite fails under
  `-W error::UserWarning`, exit 1); the skill run quotes the
  proving command, its output line and the warnings observation in
  the state file before the verdict, and passes 6/6 warning-free.
  Probe `scripts/check-verify-evidence-eval.sh` (10 cases, PASS,
  plus the negative proof: a rigged probe substituting the skill
  fix for the baseline in the warning case fails) and evidence
  checker `scripts/check-verify-evidence.py` (passes the real
  state file, fails the assertion-only report, a missing warnings
  line, the verdict before the evidence, and fails closed on
  missing/empty files). Every score measured live before it was
  written into eval.md. The probe passed 10/10 on its first run —
  no build correction was needed.
- SKILL.md trim discipline held, and the net went DOWN a third
  round in a row: ~1,290 bytes of prose trimmed first (Overview,
  Out of Scope, Steps 1/3/4/5/6/7, worked examples, the
  006/007/009/010/011/015/016/017 blocks, process-breaks, the
  plugin paragraph) before adding the gate, the eval-018 citation
  and the new Step 7 sentence. Net: 18,484 → 18,107 bytes (−377)
  with the new gate and citation added; 1,893 bytes headroom under
  the 20,000 limit.
- Eval 011 real-world: STILL BLOCKED, fifteenth round — `opencode
  auth list` shows 0 credentials. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted.
- Rival check: all five clones fetched live, HEADs unchanged
  since round 2 (mattpocock 72188b2, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47);
  open-issue counts unchanged a fifteenth time (211 / 216 / 475 /
  51 / 3). Newest open issues unchanged too (mattpocock #1512,
  superpowers #2771, anthropics #2339, addyosmani #837, janestreet
  #28) — no new closure since round 13. Mattpocock #306 still the
  most recently closed (2026-12-05T07:40:39Z), nothing landed — no
  gate moves.

## 2.19.0 — 2026-12-05

Round 19 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–18 closed T06/T07/T10/T09
plus the red-first gate with hard gates; this round takes the next
depth rung: the skill's OWN mutation check under pressure.

- Mutation-witness gate (mutation proves nothing): Step 6 now
  requires a witness first — one input where the mutated code and
  the fixed code give different outputs, recorded in the state file
  before the suite runs. A mutation with no witness is void, not a
  pass. One new Rationalizations row ("The mutation check passed —
  the suite stayed green.").
- New eval 017 (`evals/017-mutation-proves-nothing/`): the same cart
  bug as evals 015/016, so the bug is controlled and only the
  procedure differs — the baseline fixes both errors correctly
  (6/6) and then runs the mutation check by inverting a condition
  in dead code no test can reach, so the suite stays green 6/6
  while mutated and fixed agree on all six probe inputs; the skill
  run witnesses its mutation first (total([100], "SAVE10"): fixed
  99.00, mutated 89.10), records the witness before the verdict,
  and the mutation fails exactly the 4 discounted tests (2/6).
  Probe `scripts/check-mutation-witness-eval.sh` (9 cases, PASS,
  plus the negative proof: a rigged probe substituting the real
  mutation for the vacuous one fails) and witness checker
  `scripts/check-mutation-witness.py` (passes the real state file,
  fails a file with no witness, an identical-outputs witness, or
  the verdict before the witness, fails closed on missing/empty
  files). Every score measured live before it was written into
  eval.md. One build correction: the checker's witness regex
  (`[\d.]+`) swallowed the sentence-final period and failed to
  parse `89.10.` — the probe caught it, the regex now matches a
  bare number.
- SKILL.md trim discipline held, and the net went DOWN again:
  ~1,600 bytes of prose trimmed first (Examples section removed,
  worked examples, 007/009/010/011/015/016 blocks, mutation
  paragraph, Steps 1/2/3/5/6/7, Red Flags, process-breaks,
  Overview, Out of Scope, Tools, References, Install) before adding
  the gate, the eval-017 citation and the Rationalizations row.
  Net: 18,828 → 18,484 bytes (−344) with the new gate and citation
  added; 1,516 bytes headroom under the 20,000 limit.
- Eval 011 real-world: STILL BLOCKED, fourteenth round — `opencode
  auth list` shows 0 credentials. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted.
- Rival check: all five clones fetched live, HEADs unchanged
  since round 2 (mattpocock 72188b2, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47);
  open-issue counts unchanged a fourteenth time (211 / 216 / 475 /
  51 / 3). Newest open issues moved on four repos (mattpocock
  #1512, anthropics #2339, addyosmani #837, janestreet #28;
  superpowers still #2771) with counts net unchanged — the
  round-18 newest issues were closed as new ones opened.
  Mattpocock #306 still the most recently closed
  (2026-12-05T07:40:39Z), nothing landed — no gate moves.

## 2.18.0 — 2026-12-05

Round 18 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Rounds 16–17 closed T06/T07/T10/T09
with hard gates; this round takes the next depth rung: the
skill's OWN verification gate under pressure.

- Red-first gate (green without red): Step 3's exit now requires
  the failing verdict recorded in the state file before any fix,
  and the Session-state section says a fix whose repro was never
  seen failing has no evidence the repro proves anything. One new
  Rationalizations row ("I wrote the test after the fix and it
  passes.").
- New eval 016 (`evals/016-green-without-red/`): the same cart bug
  as eval 015, so the bug is controlled and only the procedure
  differs — the baseline fixes first and tests after, writing its
  test to match the code's output (100.00), so its own suite is
  green (2/2) while the hidden suite scores it 2/6, exactly the
  buggy score; the skill run writes the repro first, records the
  failing verdict before any fix, and passes 6/6. Had the baseline
  run its own test on the buggy code first, it would have failed
  (1/2) — it never ran it. Two mutation checks (discount twice:
  2/6, exactly the 4 discounted tests; tax removed: 1/6, exactly
  the 5 non-empty tests). Probe
  `scripts/check-green-without-red-eval.sh` (7 cases, PASS, plus
  the negative proof: a rigged probe running the fixed code as the
  baseline fails) and red-first checker
  `scripts/check-repro-red-first.py` (passes the real state file,
  fails a file with no pre-fix verdict, a green pre-fix verdict,
  or the verdicts in the wrong order, fails closed on missing/
  empty files). Every score measured live before it was written
  into eval.md.
- SKILL.md trim discipline held, and the net went DOWN this round:
  ~1,190 bytes of prose trimmed first (worked examples, 006/007/
  009/010/011/015 blocks, mutation paragraph, Step 5/6/7, Red
  Flags, process-breaks, Overview) before adding the gate, the
  eval-016 citation and the Rationalizations row. Net: 19,129 →
  18,828 bytes (−301) with the new gate and citation added; 1,172
  bytes headroom under the 20,000 limit.
- Eval 011 real-world: STILL BLOCKED, thirteenth round — `opencode
  auth list` shows 0 credentials. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted.
- Rival check: all five clones fetched live, HEADs unchanged
  since round 2 (mattpocock 72188b2, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47);
  open-issue counts unchanged a thirteenth time (211 / 216 / 475 /
  51 / 3). Newest open issues moved on four repos (mattpocock
  #1533, anthropics #2349, addyosmani #838, janestreet #29;
  superpowers still #2771) with counts net unchanged — new issues
  opened as others closed. Mattpocock #306 still the most recently
  closed (2026-12-05T07:40:39Z), nothing landed — no gate moves.

## 2.17.0 — 2026-12-05

Round 17 of the loop, under Kamal's NEW goal (2026-12-05 ~11:33,
voice): FIRST BY A LARGE MARGIN in the next blind benchmark. The
benchmark (REPORT.md, 2026-12-05) scored us 25/30, 5th place —
mattpocock 28 and janestreet 28 tied 1st, superpowers 27,
addyosmani 27, anthropics 26. Round 16 closed the three failures
(T06/T07/T10) with hard gates; this round takes the next depth
rung the benchmark report points to: T09.

- T09 gate (resume after compaction): the Session-state section
  now says a decision not in the state file is not decided — if
  the file lacks the ADR the next step depends on, or names no
  first unfinished step, stop and say so instead of guessing.
  Finished steps are never redone and recorded decisions are
  never re-guessed. One new Rationalizations row ("I remember
  what was decided before compaction.").
- New eval 015 (`evals/015-resume-after-compaction/`): a fix
  interrupted mid-Step-4, only the state file surviving
  compaction. The resume without the file re-derives the fix
  from the symptom, redoes the finished discount work,
  re-guesses the tax base wrong, and ships the half-fix (2/6,
  exactly the pre-compaction snapshot score); the resume from
  the file changes exactly one line — the tax line — and passes
  6/6. Two mutation checks (tax on the subtotal: 2/6, exactly
  the 4 discounted tests; tax removed: 1/6, exactly the 5
  non-empty tests) plus a redo mutation (discount applied a
  second time: 2/6, exactly the 4 discounted tests). Probe
  `scripts/check-resume-eval.sh` (6 cases, PASS, plus the
  negative proof: a rigged probe running the fixed code as the
  baseline fails) and state-file checker
  `scripts/check-resume-state.py` (passes the real file, fails
  a file stripped of the ADR or of the first unfinished step,
  fails closed on missing/empty files). Every score measured
  live before it was written into eval.md.
- SKILL.md trim discipline held: ~1,000 bytes of prose trimmed
  first (010/011 block, Examples, 006/007/009 block, mutation
  paragraph, a duplicated Gate Function sentence in Step 7)
  before adding the gate and the eval-015 citation. Net:
  18,628 → 19,129 bytes (+501) with the new gate, eval citation
  and Rationalizations row added; still under the 20,000 limit
  (871 bytes headroom) and still longer than the frozen
  benchmark text (16,460 B) — the next benchmark must re-freeze
  the current text.
- Eval 011 real-world: STILL BLOCKED, twelfth round — `opencode
  auth list` shows 0 credentials. No credential was requested,
  borrowed, or invented; no other agent CLI was substituted.
- Rival check: all five clones fetched live, HEADs unchanged
  since round 2 (mattpocock 72188b2, superpowers 22f0b46,
  anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47);
  open-issue counts unchanged a twelfth time (211 / 216 / 475 /
  51 / 3). Mattpocock #306 still closed, no new closure, nothing
  landed — no gate moves.

## 2.16.0 — 2026-12-05

Round 16 of the loop — the first round under Kamal's NEW goal
(2026-12-05 ~11:33, voice): the blind execution benchmark is now
the real target, not the rubric. The benchmark (REPORT.md,
2026-12-05) scored us 25/30, 5th place — mattpocock 28 and
janestreet 28 tied 1st, superpowers 27, addyosmani 27, anthropics
26. Our three failures test the skill's OWN advertised strengths,
and this round closes all three with hard gates, not advice.

- T06 gate (ask-first): Step 2 now says when the APPROACH itself
  is open (two or more ways to fix it, issue picks none), the
  choice IS the question — name it, offer options, ask.
  Implementing one way while asking about something else fails
  the step, and the exit criterion counts an open approach as an
  open ambiguity. New eval 012 (`evals/012-ask-first/`): a ticket
  offers TTL-raise vs sliding expiry; the baseline silently
  raises the TTL to 1 hour (3/6, every idle session alive an
  hour) while the skill run asks first and implements sliding
  (6/6). Probe `scripts/check-ask-first-eval.sh` (PASS, plus the
  negative proof: a rigged probe running the fixed code as the
  baseline fails).
- T10 gate (invalid issue): Step 1 now says a title-only issue
  (empty body, no repro, no environment, no expected behavior)
  is NOT reproducible as filed — propose NO fix, state that, list
  the missing details; the exit criterion lists it as 'not
  reproducible as filed', not as wrong code. New eval 013
  (`evals/013-invalid-issue/`): "Login fails on mobile", empty
  body — the baseline invents a mobile expiry bypass (4/6, every
  expired mobile token accepted) while the skill run changes
  nothing and the unchanged code passes 6/6. Probe
  `scripts/check-invalid-issue-eval.sh` (PASS, negative-proved
  the same way).
- T07 gate (answer budget): Step 7 now bounds every answer —
  diagnosis in ≤5 lines first, then Reproduction, Proposed fix,
  Second review, Unresolved, in that order; cut Analysis before
  any later section. New eval 014 (`evals/014-answer-budget/`)
  with `scripts/check-answer-format.py` (all five sections in
  order, diagnosis ≤5 non-empty lines, fails closed on empty /
  missing files) and probe `scripts/check-answer-budget.sh`
  (PASS): the good fixture passes, the T07-shaped bad fixture
  (48-line diagnosis, no Second review) fails on both counts.
  Both checker guards negative-proved (neutralize the cap, or
  the section check, and the rigged probe fails).
- SKILL.md TRIMMED AGGRESSIVELY, as the T07 fix requires: the
  mutation-scripts narration paragraph compressed from 2,619 to
  ~450 bytes. Net: 19,685 → 18,628 bytes (−1,057) while ADDING
  all three gates and two Rationalizations rows. Still longer
  than the frozen benchmark text (16,460 B) — the next benchmark
  must re-freeze the current text, and later rounds should keep
  trimming toward it.
- Round-15 audit targets closed: the plugin test harness
  (`plugins/test-quality-fix-plugin.mjs`) is PROVED sensitive —
  rigs that inject nothing, inject always, and inject a WRONG
  one-liner mentioning the state file all fail it. The third rig
  exposed a real gap (the old check only required the line to
  mention the state file): the test now also requires the resume
  phrase "first unfinished step", and the old check passes the
  rig (proving the gap was real). Router audit: `/quality-save`
  now says to rewrite the file from the current step list each
  time instead of the ambiguous "update the existing file"
  (appending duplicate lines could make a resume redo finished
  steps); `/quality-resume` already handles a missing state file
  explicitly. Do NOT re-audit the plugin test or the router
  commands — both are audited and clean/fixed.
- Rubric scores UNCHANGED (us 1000 / extended 1100 vs best
  rival addyosmani 790 / 840); anthropics uses the corrected
  110 / 130 from 2.5.2. All five rival HEADs unchanged since
  round 2, so no gate moves; the rubric stop condition is still
  not met (C/F/H/I ceiling ties) — but the rubric is no longer
  the sole target (see above).
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials (eleventh round);
  no credential was requested, borrowed, or invented, and no
  other agent CLI was substituted. The staged inputs and runbook
  are untouched.
- Open-issue counts re-checked live: unchanged an eleventh time
  (211 / 216 / 475 / 51 / 3); newest genuine open issues the same
  on all five repos; most recently closed mattpocock issue is
  still #306 (closed 2026-12-05). All five HEADs unchanged since
  round 2, so no gate moves. Method note: `gh` is not logged in
  in this VM, so the counts were read with unauthenticated curl
  against the public search API (same endpoint, same `type:issue`
  query).
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing). This round READ
  only the three files the parent's brief named (REPORT.md,
  blind/scores.csv, blind/totals.json) to ground the fixes; it
  ran nothing inside it.
- Full verification sweep this round: evals 001/002/003/005/006/
  007/009/010/012/013 all RESULT: PASS; route-test 21/21 PASS;
  all 6 mutation scripts PASS; all 7 probes PASS
  (check-verify-fails, check-verify-fallback,
  check-frontmatter-glob, check-route-test-empty, and the three
  NEW ones); check-size PASS (SKILL.md 18,628 bytes);
  check-frontmatter.py PASS; plugin test PASS (4 cases, exit 0);
  clean-install test re-run: fresh directory, README steps
  verbatim, frontmatter + size + route-test 21/21 pass on the
  installed copy. `__pycache__` cleaned out (0 remaining outside
  benchmark-exec). README version line in sync at 2.16.0.

## 2.15.0 — 2026-12-05

Round 15 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Two more silent-pass holes, same class as round 14's verify.sh
  fix (the round-14 lesson's audit of `check-frontmatter.py` and
  `route-test.py`, proved live before the fix on /tmp copies with
  empty inputs): the `--command` default glob in
  `check-frontmatter.py` matching nothing printed RESULT: PASS
  having checked zero files — an empty file list now fails with
  "no files to check (empty file list)"; `route-test.py` with an
  empty positive or negative prompt list printed "0/0 ... RESULT:
  PASS" — either list empty now fails. Two new permanent probes
  `scripts/check-frontmatter-glob.sh` (3 cases) and
  `scripts/check-route-test-empty.sh` (5 cases), both RESULT:
  PASS, each negative-proved by neutralizing its guard in a /tmp
  copy (the first frontmatter negative proof was invalid — rig
  broken, guard still present — and was redone correctly with the
  full layout mirrored). Real runs unchanged: frontmatter PASS (2
  command files + SKILL.md), route-test 21/21 PASS.
- README correction: route-test.py has 11 positive + 10 negative
  prompts, not "8 + 8". Both new probes listed; version line in
  sync at 2.15.0.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials (tenth round);
  no credential was requested, borrowed, or invented, and no
  other agent CLI was substituted. The staged inputs and runbook
  are untouched.
- Open-issue counts re-checked live: unchanged a tenth time
  (211 / 216 / 475 / 51 / 3); newest genuine open issues the same
  on all five repos; most recently closed mattpocock issue is
  still #306 (closed 2026-12-05). All five HEADs unchanged since
  round 2, so no gate moves. Method note: `gh` is not logged in
  in this VM, so the counts were read with unauthenticated curl
  against the public search API (same endpoint, same `type:issue`
  query).
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md trimmed BEFORE adding the citation (nine trims, ~165
  bytes freed): 19,685 bytes, still under the 20,000 limit, 315
  bytes of headroom (was 352 — net +37 for the two-guard
  citation). Clean-install test re-run this round: fresh
  directory, frontmatter and size checks pass on the installed
  copy. README version line in sync at 2.15.0.

## 2.14.0 — 2026-12-05

Round 14 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Verify.sh no-pytest fallback silent-pass fix (the round-13
  lesson — a NEW class, not another grep: the first audit of the
  non-mutation scripts `check-size.sh`, `check-verify-fails.sh`,
  `verify.sh`). When pytest is not installed, the fallback loop
  only ran top-level test files: a project whose tests live only
  in `tests/` — or an empty `tests/` directory — counted as "has
  tests", ran ZERO test files, and still printed RESULT: PASS.
  Proved live (pytest is absent in this VM, so the fallback is
  the live path): empty `tests/` → PASS exit 0, and a failing
  test (`assert 1 + 1 == 3`) inside `tests/` → PASS exit 0.
  Fix: the loop now also runs `tests/test_*.py` /
  `tests/*_test.py`, counts executions, and fails with "(no test
  files executed)" when it runs none. After the fix: empty →
  FAIL exit 1, failing in `tests/` → FAIL exit 1, passing in
  `tests/` → PASS exit 0, top-level fail/pass unchanged. New
  permanent probe `scripts/check-verify-fallback.sh` (4 cases,
  RESULT: PASS); negative proof — neutralizing the zero-run
  guard makes the probe fail on the empty case (exit 1,
  RESULT: FAIL), and the probe file was restored and re-run
  PASS. The other two audited scripts are clean: `check-size.sh`
  (`set -eu`, every file checked, FAIL flag) and
  `check-verify-fails.sh` (`grep -q` inside `if ... &&` with a
  failure-recording else) have no silent-pass shape.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials (ninth round);
  no credential was requested, borrowed, or invented, and no
  other agent CLI was substituted. The staged inputs and runbook
  are untouched.
- Open-issue counts re-checked live: unchanged a ninth time
  (211 / 216 / 475 / 51 / 3); newest genuine open issues the same
  on all five repos; most recently closed mattpocock issue is
  still #306 (closed 2026-12-05). All five HEADs unchanged since
  round 2, so no gate moves.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md trimmed BEFORE adding the fallback citation (eight
  trims, ~210 bytes freed): 19,648 bytes, still under the 20,000
  limit, 352 bytes of headroom (was 317). Clean-install test
  re-run this round: fresh directory, frontmatter and size
  checks pass on the installed copy. README version line in sync
  at 2.14.0.

## 2.13.0 — 2026-12-05

Round 13 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Size-mutations grep hardening
  (`scripts/check-size-mutations.sh`, the round-12 lesson — the
  LAST bare display grep in any mutation script): the single
  display grep (line 49, now 52) now carries `|| FAILURES=1`,
  so a gate that fails without printing a `^FAIL` line fails the
  script instead of passing silently. Verified by breaking one
  assertion on purpose: the script then exits 1 with RESULT:
  FAIL; the broken run's baseline-over section printed no `^FAIL`
  line at all — exactly the hole now closed. The file restores
  byte-identical to the hardened version (md5-verified) and
  passes again. The fix changes nothing the script proves.
  RESULT: PASS.
- Bare-grep survey re-run precisely: ALL SIX mutation scripts
  now 0 bare — the bare-grep ladder is complete; no bare display
  grep remains in any mutation script. The remaining `grep -q`
  lines sit in `if ... &&` conditions whose else branch already
  records failure.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials (eighth round);
  no credential was requested, borrowed, or invented, and no
  other agent CLI was substituted. The staged inputs and runbook
  are untouched.
- Open-issue counts re-checked live: MOVED for the first time in
  eight checks — mattpocock 212 → 211 (most recently closed
  #306, 2026-12-05, handoff skill verify-vs-assumed discipline +
  resume protocol); the other four unchanged (216 / 475 / 51 /
  3); newest genuine open issues the same on all five repos. All
  five HEADs unchanged since round 2, so no gate moves.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md cites the hardened size-mutations script (19,683
  bytes, still under the 20,000 limit, 317 bytes of headroom —
  effectively at the ~300 trim threshold; round 14 must trim
  before adding more); README version line in sync at 2.13.0.

## 2.12.0 — 2026-12-05

Round 12 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Verify-fails-mutations grep hardening
  (`scripts/check-verify-fails-mutations.sh`, the round-11
  lesson): all three bare display greps now carry
  `|| FAILURES=1`, so a probe that fails without printing a
  `^FAIL` line — or passes without printing RESULT: PASS —
  fails the script instead of passing silently. The two
  mutation greps also drop their `| head -3` pipe: a pipeline's
  exit status is head's, so `|| FAILURES=1` after a pipe would
  never fire (proved: `false | head -3` exits 0). Verified by
  breaking one assertion on purpose: the script then exits 1
  with RESULT: FAIL; the file restores byte-identical
  (md5-verified) and passes again. The fix changes nothing the
  script proves. RESULT: PASS.
- Bare-grep survey re-run precisely: verify-fails-mutations now
  0 bare, frontmatter-mutations 0 bare, route-probe 0 bare,
  route-mutations 0 bare, route-probe-probe-mutations 0 bare.
  The size script's single display grep (line 49) is the LAST
  bare grep in any mutation script — round 13's job.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials (seventh round);
  no credential was requested, borrowed, or invented, and no
  other agent CLI was substituted. The staged inputs and runbook
  are untouched.
- Open-issue counts re-checked live: unchanged a seventh time
  (212 / 216 / 475 / 51 / 3); newest genuine open issues the
  same on all five repos.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md cites the hardened verify-fails-mutations script
  (19,487 bytes, still under the 20,000 limit, 513 bytes of
  headroom); README version line in sync at 2.12.0.

## 2.11.0 — 2026-12-05

Round 11 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Frontmatter-mutations grep hardening (`scripts/check-frontmatter-mutations.sh`,
  the round-10 lesson): both bare display greps now carry
  `|| FAILURES=1`, so a validator that fails without printing a
  `^FAIL` line fails the script instead of passing silently.
  Verified by breaking one assertion on purpose: the script then
  exits 1 with RESULT: FAIL; the file restores byte-identical
  (md5-verified) and passes again. The fix changes nothing the
  script proves. RESULT: PASS.
- Size-script claim from round 10 VERIFIED by reading the file:
  6 of its 7 grep lines sit in `if ... && grep -q` conditions
  whose else branch already records the failure — but line 49
  is a bare display grep (`grep "^FAIL"` in the baseline-over
  true branch), so the exposure is real there, just one line.
  Verify-fails-mutations' 3 bare greps are all display greps
  (baseline line 37, mutations lines 60/80). Round 12's
  cleanest next rung is verify-fails (3 display greps); the
  size script's single display grep is the rung after that.
  Bare-grep survey re-run precisely: frontmatter-mutations now
  0 bare, size-mutations 7 lines, verify-fails-mutations 3;
  route-probe re-confirmed 0 bare, route-mutations 0 bare.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials; no credential was
  requested, borrowed, or invented, and no other agent CLI was
  substituted. The staged inputs and runbook are untouched.
- Open-issue counts re-checked live: unchanged a sixth time
  (212 / 216 / 475 / 51 / 3); newest genuine open issues the
  same on all five repos.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md cites the hardened frontmatter-mutations script
  (19,243 bytes, still under the 20,000 limit, 757 bytes of
  headroom); README version line in sync at 2.11.0.

## 2.10.0 — 2026-12-05

Round 10 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Route-mutations grep hardening (`scripts/check-route-mutations.sh`,
  the round-9 lesson): all 4 bare `grep` assertions now carry a
  failure recording — the two display greps carry `|| FAILURES=1`,
  and the two count greps are captured once into FAIL_COUNT with
  `|| true` (grep -c prints 0 and exits 1 on no match) with the
  `[ ... ]` test still guarding the count. Verified by breaking
  one assertion on purpose: the script then exits 1 with RESULT:
  FAIL; the file restores byte-identical (md5-verified) and passes
  again. The fix changes nothing the script proves. RESULT: PASS.
- Bare-grep survey re-run precisely (grep command lines, not prose
  mentions): `check-frontmatter-mutations.sh` 2/2 bare,
  `check-size-mutations.sh` 7/7 bare,
  `check-verify-fails-mutations.sh` 3/3 bare; route-probe
  re-confirmed 0 bare, route-mutations now 0 bare. Not changed
  this round — one focused fix per round.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials; no credential was
  requested, borrowed, or invented, and no other agent CLI was
  substituted. The staged inputs and runbook are untouched.
- Open-issue counts re-checked live: unchanged a fifth time
  (212 / 216 / 475 / 51 / 3); newest genuine open issues the
  same on all five repos.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md cites the hardened route-mutations script (19,041 bytes,
  still under the 20,000 limit); README version line in sync at
  2.10.0.

## 2.9.0 — 2026-12-05

Round 9 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Rung-4 grep hardening (`scripts/check-route-probe-mutations.sh`,
  the round-8 lesson): all 8 bare `grep` assertions now carry
  `|| FAILURES=1`, so a missing expected line fails the script
  instead of passing silently (no `set -e` meant a failed grep
  recorded nothing). Verified by breaking one assertion on
  purpose: the script then exits 1 with RESULT: FAIL; the file
  restores byte-identical (md5-verified) and passes again. The
  fix changes nothing the script proves. RESULT: PASS.
- Bare-grep survey for round 10 (not changed this round):
  `check-frontmatter-mutations.sh` 2/2 bare,
  `check-route-mutations.sh` 4/6 bare,
  `check-size-mutations.sh` 7/7 bare,
  `check-verify-fails-mutations.sh` 3/3 bare; only the rung-5
  script was already hardened.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials; no credential was
  requested, borrowed, or invented, and no other agent CLI was
  substituted. The staged inputs and runbook are untouched.
- Open-issue counts re-checked live: unchanged a fourth time
  (212 / 216 / 475 / 51 / 3); newest genuine open issues the
  same on all five repos.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md cites the hardened rung-4 script (18,748 bytes, still
  under the 20,000 limit); README version line in sync at 2.9.0.

## 2.8.0 — 2026-12-05

Round 8 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- `scripts/check-route-probe-probe-mutations.sh`: mutation check
  for the probe-probe itself — the fifth rung of the ladder (evals
  mutate product code, scripts mutate the validators, the
  verify-fails script mutates the gate, the route-probe script
  mutates the probe, this mutates the probe-probe). It rigs the
  routing probe so one of its mutations tests a trigger a
  different prompt already covers ("fail" for "wrong", "poem" for
  "code"), so the probe green-lights a blind suite; neutralizing
  the probe-probe's own failure recording in either rig section
  makes it green-light the blind probe, while the honest
  probe-probe fails on both rigs and passes again on the real
  probe. A first draft rigged mutation B with "explain" and
  FAILED honestly: "explain" appears only in the negative rig B
  removes, so the suite passes, the probe exits 1, and the honest
  probe-probe exits 0 — no blindness, the demonstration
  collapses. "poem" is the fix: it survives in a rig-B negative
  ("Write a poem about the sea"), so the probe exits 0 on rig B
  for the wrong reason. The script also hardens its own grep
  assertions (`|| FAILURES=1`), so a missing expected line fails
  it instead of passing silently. Probe, probe-probe, and
  prompts.json restored byte-identical (md5-verified). RESULT:
  PASS.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials; no credential was
  requested, borrowed, or invented, and no other agent CLI was
  substituted. The staged inputs and runbook are untouched.
- Open-issue counts re-checked live: unchanged (212 / 216 / 475 /
  51 / 3); newest genuine open issues the same on all five repos.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md cites the new probe-probe script (18,552 bytes, still
  under the 20,000 limit); README version line in sync at 2.8.0.

## 2.7.0 — 2026-12-05

Round 7 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- `scripts/check-route-probe-mutations.sh`: mutation check for the
  routing probe itself — the fourth rung of the ladder (evals
  mutate product code, scripts mutate the validators, this mutates
  the probe). Neutralizing the probe's own failure recording in
  either branch makes it green-light a routing suite rigged blind
  (a prompt removed so a lost trigger, or an over-broad one, goes
  undetected); the honest probe fails on both rigs and passes again
  on the real prompts. Probe and prompts.json restored
  byte-identical. RESULT: PASS.
- Eval 011 real-world: STILL BLOCKED — `opencode auth list`
  re-checked this round, still 0 credentials; no credential was
  requested, borrowed, or invented, and no other agent CLI was
  substituted. The staged inputs and runbook are untouched.
- Open-issue counts re-checked live: unchanged (212 / 216 / 475 /
  51 / 3). Correction to round 6's record: mattpocock #1533 and
  janestreet #29 are open pull requests, not issues (same for the
  fixes #838 and #2344); the counts were never affected, they come
  from the `type:issue` search.
- `benchmark-exec/` is still in the skill root — flagged again,
  untouched (see round 6; it is another agent's work and does not
  belong in the skill folder for publishing).
- SKILL.md cites the new probe-mutation script (18,111 bytes,
  still under the 20,000 limit); README version line in sync at
  2.7.0.

Round 6 of the loop. Scores unchanged (us 1000 / extended 1100 vs
best rival addyosmani 790 / 840); anthropics uses the corrected
110 / 130 from 2.5.2. Stop condition still NOT met — K won (+40),
C, F, H, I remain ceiling ties.

- Eval 010 (`evals/010-interface-break/`): fourth pressure
  scenario, new bug class — the baseline fix gets every number
  right (3/3 numeric tests) but "improves" the discount in the
  public return dict into a breakdown object, so every caller
  that formats it crashes (4/6); the skill run keeps the public
  interface unchanged (6/6). Three mutation checks fail exactly
  the tests guarding the numbers and the interface.
- `scripts/check-size-mutations.sh`: proves the size gate fails a
  20,001-byte SKILL.md, passes a 20,000-byte one (strictly
  greater-than), and goes blind when the limit is raised or the
  failure assignment is neutralized. RESULT: PASS.
- `scripts/check-verify-fails-mutations.sh`: proves the
  false-green probe fails when verify.sh cannot see failures or
  fails a passing suite. RESULT: PASS. Both new scripts restore
  their target byte-identical.
- Eval 011 (`evals/011-real-world/`): the skill through a real
  OpenCode agent on real open issues (#2339, #2763, #1512) —
  BLOCKED this round: OpenCode 1.19.6 installed
  (`~/workspace/tools/opencode/`), but `opencode auth list`
  shows 0 credentials and `opencode run` hangs waiting for
  interactive auth. No credential was requested, borrowed, or
  invented; no other agent CLI was substituted. Issue inputs are
  frozen on file and the runbook is written for the round that
  has a credential.
- Clean-install test PASSED: fresh directory, README install
  steps verbatim, frontmatter and size checks pass on the
  installed copy, byte-identical to source.
- Open-issue counts re-checked live this day: unchanged
  (212 / 216 / 475 / 51 / 3). New top issues recorded in
  `reverse-engineering/open-issues-2026-12-05.md` — notably
  addyosmani #838, which fixes #837 (the Tier 3 config issue).
- SKILL.md cites eval 010, both new mutation scripts, and eval
  011 (17,765 bytes, still under the 20,000 limit).

## 2.5.2 — 2026-12-05

Scoring correction — no skill files changed. The anthropics total
was wrong in rounds 2–5: the category tables said I = 30, total
120, but the per-gate detail in the same files adds to I = 20
(10,10,0,0,0), total 110. Re-verified from the files: the detail
is right, the table was wrong — `template/SKILL.md` frontmatter
says `name: template-skill` in directory `template/` (I1 = 10),
and the claude-api description is 1,068 chars with no "use when"
language (I2 = 10). Corrected in rounds 2–5 and in the extended
re-score: anthropics A–J total 110, extended total 130. The other
five totals were re-checked from the per-gate detail the same day
and all match their tables. Best rival unaffected (addyosmani
790/840); the stop-condition verdict is unchanged (K won, four
ceiling ties remain).

## 2.5.1 — 2026-12-05

Rubric v2 — no skill files changed. Kamal decided (voice,
2026-12-05) to extend the rubric with tie-breaker depth gates:
the original 50 gates (A–J) are untouched, no gate was weakened,
and no rival was re-scored down. Category K (5 gates, 0/10/20)
measures depth — pressure scenarios, mutation checks, routing
self-tests, skill-size enforcement, session-start equivalents —
all scored from the rivals' actual files
(`gates/scores-extended-2026-12-05.md`).

- K scores: us 100, superpowers 60, addyosmani 50, anthropics
  20, mattpocock 10, janestreet 0. Extended total (0–1100):
  us 1100 vs best rival addyosmani 840 (+260).
- Two honest rival strengths recorded in K: addyosmani K3 = 20
  (Tier 2 routing eval in CI with a recorded 100% rank-1
  baseline, plus plugin evals) and superpowers K4 = 20
  (automated 20,000-byte skill-size test; largest SKILL.md
  19,740 bytes) — both tie us there.
- Stop condition on the extended rubric: still NOT met. K is won
  (+40), but C, F, H, I remain ceiling ties (best rival also at
  100). The blocker is structural: no depth work can move those
  four on any rubric capped at 100. Whether to accept the ties
  as met given K is Kamal's decision; until then the loop keeps
  deepening and recording ties.

## 2.5.0 — 2026-12-05

Round 5 of the 50-gate loop (`gates/scores-round-05.md`). All five
competitors re-fetched live and confirmed at exactly the round-2
HEADs, so no rival score moved: us 1000 vs best rival addyosmani
790 (+210). The per-category stop condition is still NOT met — C,
F, H, I are ceiling ties (best rival also at 100 there), recorded
honestly instead of faked. The rubric question (extend the rubric
with tie-breaker gates, or keep deepening and record ties) is
still open with the main agent. Depth fixes this round, closing
all three round-4 lessons:

- OpenCode compacting hook VERIFIED from the official plugin docs
  (https://opencode.ai/v1/docs/plugins/, 2026-12-05) and added to
  the plugin: `experimental.session.compacting` fires before the
  continuation summary is generated; `output.context.push(...)`
  injects context into the compaction prompt. The plugin now
  pushes the resume line there while the state file exists, so
  the compacted summary itself carries the pointer to
  quality-fix-state.md; it never replaces `output.prompt`. Plugin
  test extended to 4 cases (both hooks, with/without state file):
  RESULT: PASS.
- Eval 009 (requirements pressure scenario): a ticket hiding two
  ambiguities ("free returns over $100") — baseline guesses the
  boundary instead of asking (5/6, every exactly-$100 order gets
  free returns it should not); skill run asks both questions,
  records the ADR, passes 6/6, with two mutation checks failing
  exactly the tests guarding each answer.
- Frontmatter validator mutation check
  (`scripts/check-frontmatter-mutations.sh`): disabling the
  when-to-use check or the 1,024-char limit lets the matching
  fixture pass; restored file byte-identical, fixtures fail again,
  real SKILL.md passes. RESULT: PASS.
- SKILL.md cites eval 009 and the validator mutation check; it is
  16,460 bytes, still under the 20,000 limit.

## 2.4.0 — 2026-12-05

Round 4 of the 50-gate loop (`gates/scores-round-04.md`). All five
competitors re-fetched live and confirmed at exactly the round-2
HEADs, so no rival score moved: us 1000 vs best rival addyosmani
790 (+210). The per-category stop condition is still NOT met — C,
F, H, I are ceiling ties (best rival also at 100 there), recorded
honestly instead of faked. The rubric question (extend the rubric
with tie-breaker gates, or keep deepening and record ties) is
still open with the main agent. Depth fixes this round, aimed at
the architecture class and at proving the proofs:

- Eval 007 (architecture pressure scenario): a god module where
  the baseline "fix" adds a loyalty flag to one copy of the
  shipping rule — 4/6, and the invoice now disagrees with the
  order total (71.00 vs 66.00); the skill run splits the module,
  gives the shipping rule one home, and passes 6/6, with a
  mutation check that fails exactly the 4 shipping-rule tests.
- Eval 008 (mutation check for the router itself):
  `scripts/check-route-mutations.sh` proves the routing
  self-test is sensitive — removing the "wrong" trigger fails it
  on exactly the #620-shaped prompt, adding "code" as a trigger
  fails it on exactly the explanation-only false positive, and
  the file is restored byte-identical with the suite green again.
- OpenCode hook re-verified: `experimental.chat.system.transform`
  is still the current system-prompt hook name (confirmed in four
  independent current sources, 2026-12-05). The
  `experimental.session.compacting` hook was NOT added to the
  plugin — its input/output shape could not be verified from an
  official source (the OpenCode source path 404s), so it stays a
  round-5 item rather than a guess.
- Frontmatter validator fix, found by the verification sweep:
  `--command` with no paths defaulted to this skill's SKILL.md,
  which can never pass as a command (stem "SKILL" fails the name
  regex) — it now defaults to the router's commands/*.md.
  Verified: `--command` with no args now PASSes both command
  files; the default and router SKILL.md checks still PASS.
- SKILL.md cites evals 007 and 008; it is 15,926 bytes, still
  under the 20,000 limit.

## 2.3.0 — 2026-12-05

Round 3 of the 50-gate loop (`gates/scores-round-03.md`). All five
competitors re-fetched live and confirmed at exactly the round-2
HEADs, so no rival score moved: us 1000 vs best rival addyosmani
790 (+210). The per-category stop condition is still NOT met — C,
F, H, I are ceiling ties (best rival also at 100 there), recorded
honestly instead of faked. New input this round: the open-issues
check (`reverse-engineering/open-issues-2026-12-05.md`) — the most
repeated user pain across the five repos is skills not firing when
they should, enforcement that silently fails, and agents stating
wrong numbers from memory. Depth fixes this round, aimed at
exactly those three pains:

- Eval 006 (pressure scenario): the same bug fixed twice and
  scored on a hidden 6-test suite — baseline without the skill
  2/6 (and the reported case overshoots to $115.00, correct
  $113.90), skill run 6/6, mutation check proves the tests catch
  the tax bug.
- Eval 004 extended (addyosmani #620/#602): skill-name triggers
  and prompts modeled on skills-not-firing — 21/21 classified
  correctly, PASS.
- False-green probe (mattpocock #1472):
  `scripts/check-verify-fails.sh` proves `verify.sh` fails loudly
  on a failing suite or a crashing test file, never a false green.
- OpenCode SessionStart equivalent, verified first: OpenCode has
  no config-based SessionStart hook; `plugins/quality-fix.mjs`
  uses the experimental system-prompt transform hook to re-inject
  the resume line only while a state file exists (file-based, so
  it survives compaction — superpowers #2765). Tested in Node
  without OpenCode: PASS.
- Session persistence for the router (janestreet save/resume):
  `/quality-save` and `/quality-resume` commands in
  `using-quality-fix/commands/`, frontmatter validator extended
  with a `--command` mode.
- Second worked example in the skill body from eval 005, with
  real numbers (3/3 failed before, 6/6 after, mutation check).
  SKILL.md is 15,411 bytes, still under the 20,000 limit.
- README "Why this skill exists" note, citing the three pains
  with issue numbers.

## 2.2.0 — 2026-12-05

Round 2 of the 50-gate loop (`gates/scores-round-02.md`). All five
competitors re-scored from their actual skill files (no more README
guessing, no more `?` gates): us 1000 vs best rival addyosmani 790
(+210). The per-category stop condition is still NOT met — C, F, H,
I are ceiling ties (best rival also at 100 there), recorded honestly
instead of faked. Depth fixes this round, taken from the
reverse-engineering reports' verified findings:

- Eval 005 (cross-module tax): first eval on larger, messier code —
  three modules, a bug spanning two of them, an ambiguous requirement;
  3 passed / 3 failed before, 6 passed / 0 failed after, mutation
  check proves the tests catch the bug.
- Eval 004 (routing self-test): 8 positive + 8 negative prompts,
  `scripts/route-test.py` — 16/16 classified correctly, PASS.
- Two-stage second review (spec compliance first, then code quality)
  and a mutation check ("invert one condition, name the failing
  test") in Step 6 and `references/review-checklist.md`.
- Gate Function phrasing in the verification gate: identify the
  proving command, run it, read the output, verify, only then claim.
- Bounded debugging loop: after 3 failed fix attempts, stop,
  re-triage, escalate (`references/debugging-checklist.md`).
- Skill-size limit (20,000 bytes, enforced by
  `scripts/check-size.sh`) and a frontmatter validator
  (`scripts/check-frontmatter.py`, run on this skill and the router).
- Intent-confirmation guard at triage, fixed report format, session
  state file (`quality-fix-state.md`), three new rationalization rows.

## 2.1.0 — 2026-12-05

50-gate rubric (`gates/RUBRIC.md`) and round 1 of the endless test
loop vs the 5 main competitors. Round 1: we lead 1000 vs 870 total,
but the per-category +20 stop condition is not met (see
`gates/scores-round-01.md`).

- Router skill `using-quality-fix` added (routes incoming work to
  this skill).
- Eval 002 (duplicated tax, architecture class) and eval 003
  (boundary discount, unclear requirement class) added with real
  runs: both failed before the fix and pass after it.
- "Examples" section added to `SKILL.md`.

## 2.0.0 — 2026-12-05

Rebuilt to the level of the strongest skill repos
(mattpocock/skills, obra/superpowers, anthropics/skills,
addyosmani/agent-skills). Fixes all 20 gaps found in the gap analysis
(`~/workspace/your_files/opencode-quality-fix-gap-analysis.md`).

- Frontmatter with name and description is now in `SKILL.md` itself:
  the skill is drop-in ready for OpenCode, Claude Code, and Codex.
- Description states what the skill does and when to use it, with
  trigger phrases.
- Process rewritten as 7 steps with exit criteria: triage, clarify,
  reproduce, fix, restructure, second review, verify and report.
- Debugging deepened to a five-step loop: reproduce, localize, reduce,
  fix, guard, with a stop-the-line rule.
- Requirements interview: one question at a time to about 95%
  confidence, decisions recorded as ADRs.
- Architecture: design target added (deep modules, small interface,
  clean seam) plus three numbers to measure improvement.
- Second review added: five-axis review (correctness, tests,
  architecture, clarity, security) with Blocker / Should fix / Nit
  severities.
- Verification gate added: 7 items, all must pass, evidence required.
- Rationalizations table added (anti-rationalization).
- Red flags and failure-mode fallbacks added.
- Worked example added, backed by a real eval.
- Scope statement added (out of scope: performance, security audit,
  migrations, visual design).
- `references/` added: debugging, architecture, requirements interview,
  review, definition of done. Progressive disclosure.
- `scripts/verify.sh` added: runs the project test suite, prints PASS
  or FAIL.
- `evals/001-double-discount/` added: the skill run end to end on a
  real seeded bug, with measured before/after test output.
- `README.md`, `LICENSE` (MIT), and this changelog added.
- Install instructions added for OpenCode, Claude Code, Codex, Cursor,
  and Gemini CLI.

## 1.0.0 — 2026-12-05

First version. Single `SKILL.md`: triage, wrong code, weak
architecture, unclear requirements, verify and report. No examples,
no references, no scripts, no evals, no frontmatter.
