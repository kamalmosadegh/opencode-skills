# Eval 011 (real-world) — the skill on real open issues, through a real OpenCode agent

Date: 2026-12-05. Added in round 6. This is the test the seeded
evals cannot replace: the skill, installed per the README, handed
to a real OpenCode agent with a real open issue from a competitor
repo, worked through the skill's 7 steps with no hand-holding,
and scored on whether the fix/analysis is correct against the
issue's own repro and expected behavior.

## Verdict: BLOCKED — no LLM provider credential in this VM

The test was NOT run, and nothing below pretends it was. The
blocker is exact and reproducible:

- OpenCode CLI was not pre-installed. It was installed from npm
  (`opencode-ai@1.19.6`) into the durable tools dir,
  `~/workspace/tools/opencode/` (`./node_modules/.bin/opencode
  --version` → `1.19.6`), and the install is recorded in
  `~/workspace/tools/README.md` for the next round.
- `opencode auth list` → `0 credentials`
  (`~/.local/share/opencode/auth.json` does not exist). No
  `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`, or other provider
  credential is set in this VM's environment.
- `opencode run "Reply with exactly the word PING."` produced no
  output and was still running when killed by a 25-second timeout
  (exit 124, empty stdout/stderr): with no provider configured
  the CLI waits for interactive auth, which cannot complete in a
  non-interactive run.
- No credential was requested, borrowed, or invented, and no other
  agent CLI was substituted: the brief requires an OpenCode agent,
  and the `codex` CLI present in this VM (`/opt/hatch-image/bin/codex`)
  is a different tool. Substituting it would not be the OpenCode
  test.

What unblocks it: a provider credential configured for OpenCode
in the VM where the loop runs (e.g. `opencode auth login`, or an
`ANTHROPIC_API_KEY` in the environment), after which the runbook
below runs as written. That step needs Kamal or the parent agent —
a coordinator must not go looking for credentials on its own.

## The test, ready to run (inputs frozen)

Three issues, fetched live from the GitHub API this day and saved
verbatim as `issue-<number>.json` in this directory (title, body,
state, comment count — the agent gets the issue text, not the
repo):

1. **anthropics/skills #2339** (open, 2026-12-03, 1 comment) —
   `with_server.py` reports "Server ready" even if the server it
   started has crashed (port-only readiness check). The issue
   contains a two-case repro (port already taken; server exits
   immediately) and the expected behavior (fail immediately with
   exit code and stderr). This is the fix test: the bug is real
   code, the repro is runnable, the pass condition is checkable.
2. **obra/superpowers #2763** (open, 2026-12-02, 2 comments) —
   Cursor Desktop never runs plugin-declared sessionStart hooks;
   the bootstrap never fires. The fix here is documentation +
   the verified user-level workaround, not code — a different
   skill class (unclear requirement / platform limitation) from
   #2339, and a check that the skill does not force a code fix
   where the right answer is a doc change.
3. **mattpocock/skills #1512** (open, 2026-11-30, 1 comment) —
   code-review starts both sub-agents on a 6-line diff (~43k
   tokens, neither found a problem). Proposed change: under ~20
   changed lines, review both axes in the main context. A
   skill-text change, not a code fix — the third class.

## Runbook (for the round that has a credential)

HARD CONSTRAINTS (from the brief, non-negotiable): work on a
LOCAL scratch copy only — never edit, push, or open anything on
the competitor repos, and never comment on the issues.

```sh
# 1. Scratch copies at the round-6 verified HEADs (read-only
#    reference clones live in reverse-engineering/<name>/repo).
#    Copy, do not move; the agent works only in the scratch dir.
cp -r reverse-engineering/anthropics/repo /tmp/rw-anthropics
cp -r reverse-engineering/superpowers/repo /tmp/rw-superpowers
cp -r reverse-engineering/mattpocock/repo /tmp/rw-mattpocock

# 2. Install the skill per the README, verbatim, in each scratch
#    dir (the clean-install test in scores-round-06.md shows the
#    steps and that they pass).
mkdir -p /tmp/rw-anthropics/.opencode/skills
cp -r ~/workspace/custom-skills/opencode-quality-fix \
  /tmp/rw-anthropics/.opencode/skills/opencode-quality-fix
# (same for the other two scratch dirs)

# 3. Run the agent, one issue per run, no hand-holding: the
#    prompt is the skill + the issue text only. The agent must
#    work the skill's 7 steps and leave its work in the scratch
#    dir (fix + repro + verification output + state file).
cd /tmp/rw-anthropics
~/workspace/tools/opencode/node_modules/.bin/opencode run \
  "Follow the opencode-quality-fix skill in \
   .opencode/skills/opencode-quality-fix/SKILL.md, all 7 steps. \
   Fix this issue: $(cat <issue-2339-body.txt>)"

# 4. Score by hand afterwards, against the issue's own repro and
#    expected behavior (not against what the agent claims):
#    - #2339: run the issue's case-1 and case-2 repros against the
#      agent's with_server.py; pass = case 1 fails fast with the
#      exit code shown, case 2 fails in well under 30s with the
#      server's stderr shown.
#    - #2763: pass = the Cursor install docs state the limitation
#      and the verified user-level workaround, with no claim that
#      plugin hooks work; fail = a code change to the hook that
#      cannot fix a Cursor-side gap, or a claim the issue is fixed.
#    - #1512: pass = code-review skips sub-agents under the stated
#      threshold and the threshold is stated in the skill text;
#      fail = a change that also alters large-diff behavior.
#    Record exactly what the agent produced, where it deviated
#    from the skill (skipped step, invented requirement, weakened
#    a test), and whether the result is correct. A failed run is
#    a finding, recorded as-is — never re-run until it passes.
```

## Clean-install test (run this round — PASSED)

The install path itself was tested from scratch this round, since
the agent run is blocked but the install is not: fresh directory
`/tmp/clean-install`, copied the skill folder to
`.opencode/skills/opencode-quality-fix` following the README
install steps verbatim (no shortcuts, no pre-existing config).
Results, all recorded in `gates/scores-round-06.md`:

- `check-frontmatter.py` on the installed copy: PASS, exit 0.
- `check-size.sh` on the installed copy: PASS, exit 0 (SKILL.md
  16,460 bytes; all 5 references under the limit).
- `diff -r` installed copy vs source: IDENTICAL (excluding
  `__pycache__`, cleaned afterwards).
- OpenCode 1.19.6 recognises the directory as a skill location
  (it is the documented `.opencode/skills/` path); the agent run
  itself is what the missing credential blocks, not the install.
