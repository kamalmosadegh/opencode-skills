# Reverse engineering: obra/superpowers

Date: 2026-12-05. Clone: `git clone --depth 1
https://github.com/obra/superpowers.git` into `repo/` (read-only,
never edited, nothing pushed).

## Summary

Superpowers is a real, well-built methodology, not a Potemkin repo.
15 skills, 3,358 lines of SKILL.md, all frontmatter valid, hooks
that actually run, and tests that pass where they can run here. Its
strengths are process discipline (TDD, debugging, verification,
review) and packaging (16 harnesses, version sync). Its weaknesses
are exactly our niche: it has no architecture guidance, no
requirements-clarity machinery, no triage, no in-repo evals, and no
worked example with measured numbers. Two real bugs found
(`npm test` is broken; README points at a missing `evals/`), plus
one stale reference. Round 1 under-scored it in three places — the
corrections are listed below and change its total from 530 to 610.

## Measured repo facts

- Skills: 15 directories, 15 SKILL.md files, 3,358 lines total.
  Largest: writing-skills 399 lines / 16,738 bytes;
  subagent-driven-development 339 lines / 19,740 bytes.
- Frontmatter: all 15 valid — name matches directory, description
  present, every description carries a "Use when..." trigger,
  longest description 379 chars (limit 1024).
- scripts/: 5 scripts, all syntax-valid (`bash -n` / `node --check`
  pass). `scripts/lint-shell.sh` runs but errors "required tool
  'shellcheck' is not on PATH" in this VM (environment, not a repo
  bug).
- tests/: 79 files, 45 shell scripts. `tests/skill-size/
  test-skill-size.sh` → PASS (every SKILL.md under 20,000 bytes).
  `tests/skill-layout/test-no-dev-files-in-skills.sh` → PASS.
- hooks: `bash hooks/session-start` runs and outputs valid JSON with
  an `additionalContext` key (verified with python json.load).
  `hooks.json` and `hooks-cursor.json` both reference real files.
- Versions: all 12 version fields are 7.0.2 (package.json, 8 plugin
  manifests, gemini-extension.json, 2 marketplace.json files,
  hermes plugin.yaml). Latest RELEASE-NOTES entry v7.0.2
  (2026-11-03). No drift.
- No CI: `.github/` contains only FUNDING.yml, issue templates and
  a PR template — no `workflows/` directory. Nothing runs the tests
  automatically on PRs.
- README install sections: 16 harnesses (Claude Code, Antigravity,
  Codex App, Codex CLI, Cursor, Devin CLI, Factory Droid, Gemini
  CLI, GitHub Copilot CLI, Grok Build CLI, Kimi Code, OpenCode, Pi,
  Qwen Code, Hermes Agent, Muse). The parent brief said 17 — the
  repo itself makes no "17" claim; measured count is 16.
- Brainstorming server binds 127.0.0.1 by default
  (`skills/brainstorming/scripts/server.cjs:100`) with a WebSocket
  Origin check — secure by default. Telemetry is disclosed in
  README (logo fetch includes the Superpowers version, opt-out via
  `SUPERPOWERS_DISABLE_TELEMETRY`) — disclosed, not hidden.
- Internal references: every `references/`, `scripts/`,
  `templates/`, `prompts/` path named in a SKILL.md resolves to a
  real file (the four apparent misses were cross-skill relative
  paths like `../using-superpowers/references/codex-tools.md` and
  a generic prose example `bash scripts/tool.sh`). No broken
  internal file references.
- External links in README: 200 for github.com/obra/
  superpowers-marketplace, claude.com/plugins/superpowers,
  github.com/openai/plugins, primeradiant.com/superpowers, and the
  superpowers-evals repo. The raw.githubusercontent.com OpenCode
  INSTALL.md link returned 000 from this VM (network, unverified —
  the target file exists locally at `.opencode/INSTALL.md`).

## Bugs

| # | Severity | Finding | Evidence |
|---|----------|---------|----------|
| 1 | Major | `npm test` is broken. README.md:386 and docs/testing.md:23 both say tests run via "the relevant `run-*.sh` or `npm test`", but package.json has no `"scripts"` field at all. | Ran `npm test` in the repo: `npm error Missing script: "test"`. `grep -c '"scripts"' package.json` → 0. |
| 2 | Minor | README.md:386 references `evals/README.md` for eval setup, but `evals/` does not exist in a fresh clone. It is gitignored by design (`.gitignore`: "Eval harness lives in its own repository, cloned into evals/"), so a new contributor following the Contributing section hits a dead path. | `ls -d evals` → "No such file or directory". |
| 3 | Minor | `.version-bump.json` audit exclude list names `CHANGELOG.md`, but no CHANGELOG.md exists in the repo (only RELEASE-NOTES.md). Stale reference. | `ls CHANGELOG.md` → "No such file or directory". |

Unverified, not a bug: the raw.githubusercontent.com link for the
OpenCode INSTALL.md returned 000 from this VM; the file exists
locally, so the link target is real.

## Weak points (coverage gaps)

- **No architecture guidance at all (D = 30).** Zero matches for
  "smell", "exit criteria", "out of scope" across all skills. No
  smells list, no design target (deep modules / small interface),
  no measurable improvement criteria, no interface-stability rule.
  YAGNI and DRY appear as slogans in the README, not as a skill.
- **No requirements-clarity machinery (C = 40).** No confidence
  target anywhere (only high/medium/low in diagnosing-superpowers
  templates, a different purpose). No ADR format (zero matches for
  "ADR"). No step that lists ambiguities with what each reading
  changes. No stop rule for unclear requirements. Brainstorming
  "plays back" understanding but never quantifies confidence.
- **No triage classification.** Nothing classifies a problem into
  wrong code / weak architecture / unclear requirements, and no
  rule states that fix and restructure are separate changes (TDD's
  REFACTOR phase implies it but never states it).
- **No evals in the repo (H = 30).** Skill-behavior evals live in a
  separate repo (prime-radiant-inc/superpowers-evals), are
  gitignored, take 3–30+ minutes each, run real LLM sessions in
  permissive modes, and per docs/testing.md "only the static gates
  are safe for public CI". Nothing in-repo runs in seconds.
- **No worked example with measured numbers (G1 = 10).** Examples
  are process illustrations, not before/after measurements.
- **No "Examples" section in any SKILL.md (G2 = 0).** Zero matches
  for `^## Examples`.
- **No exit criteria per step.** Zero matches for "exit criteria".
- **No scope statements.** Zero matches for "out of scope" in any
  skill or the README.
- **No single verification runner.** With `npm test` broken (bug 1),
  tests must be run per directory; there is no one command that
  verifies the repo.
- **No CI.** No `.github/workflows/` — nothing runs automatically
  on PRs.
- **Fragile size gate.** `skills/subagent-driven-development/
  SKILL.md` is 19,740 bytes — 260 bytes under their own 20,000-byte
  compaction-cut limit enforced by `tests/skill-size`. One more
  paragraph breaks their own test.
- **Enforcement is prompt text only.** README claims "Mandatory
  workflows, not suggestions", but the only mechanism is the
  SessionStart hook; if the hook is disabled, nothing enforces
  anything.
- **No in-repo CHANGELOG.md** (only RELEASE-NOTES.md).

## Corrections to round-1 scoring (verified from the files)

Round 1 under-scored superpowers in three places:

- F1 anti-rationalization: they HAVE "Common Rationalizations"
  tables in 5 skills (TDD has 11 rows; systematic-debugging,
  requesting-code-review, subagent-driven-development, and
  verification-before-completion "Rationalization Prevention" too).
  Round 1 scored 0 → correct to 20.
- F4 red flags: "Red Flags - STOP" sections exist in
  systematic-debugging, TDD, verification-before-completion,
  requesting-code-review, and brainstorming. Round 1 scored 0 →
  correct to 20.
- B3 minimal repro: systematic-debugging Phase 4 step 1 says
  "Create Failing Test Case — Simplest possible reproduction...
  MUST have before fixing". Round 1 scored 0 → correct to 20.
- I1 frontmatter: verified all 15 valid → 20 (round 1 had 10).
- I2 descriptions: all 15 carry "Use when..." triggers → 20
  (round 1 had 10).
- G2 Examples section: none in any SKILL.md → 0 (round 1 had 10).
- C4 ADRs: zero matches for "ADR" anywhere → 0 (round 1 had 10).

Corrected superpowers scores: A 50, B 80, C 40, D 30, E 60,
F 100, G 50, H 30, I 100, J 70 — total **610** (round 1 said 530).
Against our 1000: F and I are now ceiling ties (both sides 100);
every other category is still behind us.

## What it does BETTER than our skill (honest)

- **writing-skills methodology:** skill-TDD with pressure
  scenarios — baseline behavior without the skill, then with it,
  "NO SKILL WITHOUT A FAILING TEST FIRST", loophole-closing
  refactors. We have evals but no pressure-scenario methodology
  for the skill itself.
- **verification-before-completion Gate Function:** a crisp
  5-step gate (identify the proving command → run the full
  command → read the output → verify → only then claim) plus a
  claim/evidence table. More operational than our 7-item checklist.
- **TDD rationalizations table:** 11 sharp rows (e.g. "Tests written
  after pass immediately — which proves nothing"), better than our
  table.
- **SessionStart hooks:** the router skill is injected by the
  harness at session start — real enforcement, not just a file the
  agent must choose to load.
- **Two-stage review in subagent-driven-development:** spec
  compliance first, then code quality, with a fix loop. Stronger
  than our single second-review step.
- **Packaging:** 16 harness install paths, 11 plugin dirs, version
  sync across 12 files via `scripts/bump-version.sh` + audit list.
  We have install docs for 5 agents and no version-sync machinery.
- **Skill-size gate:** a 20,000-byte compaction-cut limit enforced
  by an automated test — a real constraint we lack.
- **diagnosing-superpowers:** self-diagnosis with evidence,
  scrubbed bundles and a redaction policy — meta-level failure
  analysis we lack.

## Exploitable gaps for our skill

1. Adopt their Gate Function phrasing (identify command → run →
   read → verify → claim) into our verification gate.
2. Add a pressure-scenario testing methodology for the skill
   itself (baseline without the skill vs with it), writing-skills
   style.
3. Add a skill-size limit with an automated test (our SKILL.md is
   ~10.7 KB — comfortably under, but prove it).
4. Add a SessionStart hook equivalent for OpenCode, or at least
   document one — real enforcement beats a router file.
5. Expand our rationalizations table (theirs has 11 sharp rows).
6. Add two-stage review (spec compliance, then code quality) to
   our second-review step.
7. Keep pressing our unique advantages: architecture guidance,
   requirements clarity with ~95% confidence + ADRs, triage
   classification, in-repo fast evals, worked examples with
   measured numbers. None of these exist in superpowers at all.
