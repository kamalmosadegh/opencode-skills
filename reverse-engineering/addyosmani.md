# Reverse engineering: addyosmani/agent-skills

Date: 2026-12-05. Clone: depth-1, read-only, at
`reverse-engineering/addyosmani/repo` (commit not recorded — depth-1
clone; plugin.json version 0.6.19, matching the latest GitHub release
0.6.19 seen 2026-12-05).

Method: read the real files (README, 11 SKILL.md files, evals README,
CI workflow, docs/opencode-setup.md, docs/skill-anatomy.md) and ran
read-only checks (counts, frontmatter, link resolution, fixture
existence, JSON parsing of all 26 eval case files, byte-comparison of
synced reference copies). **Running their scripts or evals was
blocked**: the cloned content failed an execution-risk check, so no
`scripts/*.js`, no eval runner, and no hook was executed. The GitHub
API releases endpoint returned 403 and was not retried, so the exact
release count is unverified.

## Summary

This is a strong, actively maintained repo. Its claims mostly check
out: 26 skills, 26 SKILL.md files, 26 eval case files, 42 behavioral
evals, 10 slash commands in each of the three command dirs, 5
personas, 8 reference files, manifest version 0.6.19 consistent
everywhere. All reference links resolve, all frontmatter names match
their directories, all eval fixtures exist, all synced checklist
copies are byte-identical to their sources, and CI runs Tier 1
(structural) + Tier 2 (routing) on three OSes.

**No critical or major bug was found in the current checkout.**
The bugs found are minor documentation issues. The real findings are
weak points: gaps in coverage and proof, not defects. The repo's
honesty is notable — its own evals README documents routing failures
and adherence gaps instead of hiding them.

## Verified counts

| Claim | Found | Verdict |
| --- | --- | --- |
| 26 skills | 26 dirs, 26 SKILL.md | Confirmed |
| 25 lifecycle + 1 meta | 25 + using-agent-skills | Confirmed |
| 26 eval case files | 26 JSON files in evals/cases/ | Confirmed |
| 42 behavioral evals total | 42 across the 26 files (1–4 per skill) | Confirmed |
| ≥3 positive / ≥2 negative triggers per skill | All 26 meet the minimums | Confirmed |
| All eval fixtures exist | Every files[] path resolves under evals/fixtures/ | Confirmed |
| 7 reference checklists | 8 files in references/; only 4 named *-checklist.md | See B2 |
| 10 slash commands | 10 in .claude/commands, 10 in commands/, 10 in .gemini/commands | Confirmed |
| 5 personas | 5 files in agents/ | Confirmed |
| 21 releases | Version 0.6.19 confirmed; exact count unverified (API 403) | Unverified |
| Head-to-head experiment | LinkedIn article, external to the repo | Unverified |
| 70+ agents | Claim about the vercel-labs/skills CLI, not this repo | Unverified |
| SKILL.md under 500 lines | All 26 are 133–403 lines; total 7,569 lines | Confirmed |
| Frontmatter name == directory | All 26 match; all 26 descriptions contain "Use when" | Confirmed |
| Every skill has Rationalizations + Red Flags + Verification | 25 of 26; using-agent-skills has none | See B3 |
| CI runs evals | Tier 1 + Tier 2 (run-evals.js --min-rank1 95) on push/PR | Confirmed |
| Behavioral evals run in CI | No — Tier 3 is on-demand only, never in CI | See W4 |

## Bugs

| # | Severity | Finding | Evidence |
| --- | --- | --- | --- |
| B1 | Minor | `docs/opencode-setup.md:178-179` tells the user to run `cp /path/to/agent-skills/.opencode/commands/*.md .opencode/commands/` but the repo contains no `.opencode/commands/*.md` — the `.opencode/` directory exists and is empty (0 files). The command fails as written. The doc admits it at line 182 ("The repository currently does not include `.opencode/commands/*.md` on `main`"), which is why this is minor, not major: the broken command is printed first, the admission second. | `find .opencode -type f` → 0 files; `ls .opencode/commands` → No such file or directory |
| B2 | Minor | README project-structure table says `references/ (7 checklists)`, but root `references/` holds 8 files, and the README's own Reference Checklists table lists 7 and omits `agent-first-clis.md`. Only 4 of the 8 files are actually named `*-checklist.md` (accessibility, observability, performance, security); the rest are definition-of-done, testing-patterns, orchestration-patterns, agent-first-clis. The "7 checklists" count is wrong in both directions. | `ls references/` → 8 files |
| B3 | Minor | `skills/using-agent-skills/SKILL.md` (the meta-skill, the router every session is supposed to load first) has no Common Rationalizations table, no Red Flags section, and no Verification section — the three sections the README promises for "every skill" ("Each skill is a structured workflow with steps, verification gates, and anti-rationalization tables") and that the other 25 skills all have. It is a routing table, not an enforced workflow. | `grep` for rationalization/red flag/`## Verification` in `skills/using-agent-skills/SKILL.md` → no matches; the other 25 skills all match |
| B4 | Historical (fixed) | Release 0.6.14: "More than twenty snippets across the skills either failed as written or taught the wrong thing." Release 0.6.15: quality gates that could never fail (a `depcruise` usage error exiting 0; semgrep/axe exiting 0 on blocking findings). Release 0.6.19: a drift check that called stale docs "current" in shallow clones. These are fixed, but they show the repo has repeatedly shipped broken examples and gates that pass when they should fail — the exact failure mode a verification gate is supposed to prevent. | GitHub releases page, versions 0.6.14 / 0.6.15 / 0.6.19, read 2026-12-05 |

## Weak points

- **W1. No unified triage.** No skill classifies wrong code vs weak
  architecture vs unclear requirements in one pass. The router
  (`using-agent-skills`) maps by lifecycle phase (DEFINE/PLAN/BUILD/
  VERIFY/REVIEW/SHIP), not by problem class. A bug with an ambiguous
  requirement and a god module needs three skills sequenced by hand.
- **W2. No second review inside the fix loop.** `debugging-and-error-
  recovery` ends at a verification checklist; fresh-eyes review lives
  in the separate `code-review-and-quality` skill and is not mandatory
  after a fix. `doubt-driven-development` is the strongest second
  opinion in the pack, but it is opt-in per decision, and its
  cross-model step requires interactive user authorization every
  cycle — in non-interactive/autonomous contexts it is skipped by
  design ("Cross-model skipped: non-interactive context").
- **W3. No measurable architecture criteria.** `code-simplification`
  has trigger signals (50+ line functions, 3+ nesting, Rule of 500)
  but no before/after measurement: its verification is "a teammate
  would approve this change as a net improvement" — subjective.
  `code-review-and-quality` says "count the concepts a reader must
  hold" but gives no number to check. Nothing in the pack measures
  whether a restructuring actually improved anything.
- **W4. Behavioral evals are never run in CI and no results are
  checked in.** `evals/results/` does not exist in the repo (it is
  gitignored). CI runs only Tier 1 (structural validators) and Tier 2
  (a lexical TF-IDF ranker over descriptions, which the evals README
  itself calls "a lexical approximation" that "cannot judge
  semantics"). The 42 behavioral evals cost tokens, run on demand,
  and their outcomes exist only as prose numbers in `evals/README.md`.
- **W5. Routing is fragile across host versions.** Their own docs
  record test-driven-development firing 6 of 6 on Claude Code 2.1.283
  and 1 of 6 on 2.1.312 with the same description — "the router under
  it has [changed]". The fix each time is rewording the description.
  Trigger-based routing depends on the host model's router, not on
  the skill.
- **W6. Plugin evals cover only 6 of 26 skills.** 15 cases under
  `evals/plugin/` cover code-review, debugging, gitflow, perf,
  simplify, and TDD. The other 20 skills have no plugin eval.
- **W7. Language coverage is TS/JS-centric.** `references/testing-
  patterns.md` is JS/TS-specific by its own admission ("The principles
  transfer to any ecosystem; the syntax and tools there are
  JS/TS-specific"). Python examples appear only in
  `code-simplification`. No Go/Rust/Java guidance anywhere.
- **W8. The pack is a system, not a tool.** 26 skills, 7,569 lines of
  SKILL.md, plus personas, commands, hooks, and docs. For one bug with
  one unclear requirement, the answer is "load 3 skills and sequence
  them". There is no single-skill path for the three problem classes
  together.
- **W9. The debugging loop has no failure fallback for "fix
  attempted, still failing".** `debugging-and-error-recovery` has a
  non-reproducible branch and safe fallbacks for runtime code, but no
  bounded retry/escalation rule for the loop itself (compare
  doubt-driven's explicit 3-cycle bound). A debugging loop can grind
  without a stop condition.
- **W10. The strongest enforcement is a separate, opt-in skill.**
  `constraint-driven-development` (CONSTRAINTS.md + floor guard) is
  the pack's best enforcement idea, but it is one skill among 26, it
  needs a live user for its 4-question intake, and in non-interactive
  contexts only the floor applies. Nothing in the pack makes the floor
  the default for every skill.

## What it does BETTER than our skill (honest)

- Breadth: 26 skills across the full lifecycle (spec, planning, CI/CD,
  security, a11y, perf, observability, shipping). We have one skill.
- Eval infrastructure: 3 tiers, 42 behavioral cases with fixtures,
  a routing eval with a 95% rank-1 floor enforced in CI, plugin evals
  with ablation arms. We have 3 hand-run evals.
- CI: a real multi-job workflow — skill validation, command parity,
  three-OS platform checks, hook tests, plugin install test. Our
  verify.sh runs tests locally only.
- Routing measurement: they measure trigger accuracy per prompt and
  fix descriptions when routing fails, with firing rates recorded per
  CLI version.
- Community and process: 3 maintainers plus many contributors, an
  active release history (0.6.19), a skill-anatomy spec, CONTRIBUTING,
  issue/PR workflow.
- Per-skill reference sync: shared checklists are copied into each
  skill directory so single-skill installs work (fixed in 0.6.18; all
  copies verified byte-identical).
- Runtime hooks: session-start, sdd-cache, simplify-ignore — enforcement
  that runs, not just prose.
- `constraint-driven-development`: CONSTRAINTS.md as a written,
  numbered, mechanically checked quality bar with a floor guard and
  explicit anti-weakening rules. Our skill has a verification gate but
  no persistent per-project contract.
- `code-review-and-quality` mutation check: invert one condition, run
  the suite, name the missing test — a concrete test-quality
  experiment our skill lacks.
- `documentation-and-adrs` drift check: decides staleness from git
  history and says "can't tell" instead of guessing — a good honesty
  pattern.

## Exploitable gaps for our skill (things to add that it lacks)

1. **Unified triage in one pass** — already our core. Say it loudly:
   one skill, three problem classes, one workflow. Their answer is
   three skills sequenced by hand.
2. **Second review built into the fix workflow** — already our Step 6.
   Theirs is a separate skill you may or may not load. Keep it
   mandatory, and make it work in autonomous loops (fresh subagent,
   no human authorization needed) — their cross-model review cannot
   run there.
3. **Measurable architecture criteria** — add before/after numbers to
   our architecture step (lines, nesting depth, concept count).
   They have triggers but no measurement.
4. **Recorded eval results** — our eval.md files already record real
   runs. Theirs check in no results. Keep every eval result in the
   repo; that is proof they do not have.
5. **Adopt their best idea: a persistent floor.** Add a
   CONSTRAINTS.md-style floor to our skill (no weakened tests, no
   skipped tests, no silenced checks) that applies to every fix, not
   just when a separate skill is loaded.
6. **Adopt their mutation check.** Add "invert one condition, run the
   suite" to our second-review step — it catches tests that pass
   while proving nothing.
7. **Add a routing self-test.** Positive/negative prompt pairs for
   our skill's description, in the style of their Tier 2 eval — a
   small, deterministic check that our skill triggers when it should
   and stays quiet when it should not.
8. **Keep install docs exactly correct.** Their OpenCode doc prints a
   copy command for files that do not exist (B1). Never document a
   command that cannot succeed as written.
9. **Bound the debugging loop.** Their debugging skill has no stop
   condition for a fix that keeps failing. Our loop already has
   rounds; give the fix step an explicit retry bound with escalation.
10. **Stay small on purpose.** 26 skills / 7,569 lines is a system
    that needs a router, a meta-skill, and a lifecycle map. Our
    advantage is one focused skill that does three things in one
    pass — do not grow into a second pack to chase them.
