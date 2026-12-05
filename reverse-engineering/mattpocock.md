# Reverse engineering: mattpocock/skills

Date: 2026-12-05. Clone: depth-1, read-only, at
`reverse-engineering/mattpocock/repo` (commit 72188b2,
"grilling: stop asking questions while sub-agents explore (#1553)").
Nothing was edited, committed, pushed, or filed there.

Method: read the real files (README, all 40 SKILL.md files, scripts,
docs, CHANGELOG, plugin manifests, CI workflows, house rules in
CLAUDE.md) and verified every claim with grep/counts. Running their
scripts or the documented install command was BLOCKED by an
execution-risk check on the cloned content, so no repo code was
executed; frontmatter was validated by manual text inspection instead
(all 40 pass: name matches directory, description present).

## Summary

A 40-skill collection (27 promoted, 9 in-progress, 4 frozen misc),
2,866 lines of SKILL.md, 108 markdown files under skills/ + docs/.
Version 1.3.2 everywhere (package.json = plugin.json = CHANGELOG
head). The repo is unusually well-run: its own house rules
(CLAUDE.md) define checkable invariants, and most of them hold —
plugin.json lists exactly the 27 promoted skills, every bucket README
mentions every skill, every promoted skill has a docs page with the
four required sections, user-invoked vs model-invoked frontmatter
matches the README grouping for all 27, openai.yaml policy flags are
in sync, ask-matt mentions all 16 user-invoked skills, install
commands match the canonical install-block.md verbatim, and zero dead
relative .md links (104 checked in skills/, plus docs/ and .agents/).

The real bugs are small (3 minor). The real story is the gaps: this
repo has no evals, no test suite, no anti-rationalization content, no
verification gate, and no "never weaken a test" rule anywhere — and
its CI checks only frontmatter, so its own invariants are enforced by
hand, not by automation.

## Bugs

| # | Severity | Finding | Evidence |
| --- | --- | --- | --- |
| 1 | Minor | CHANGELOG.md violates the repo's own no-em-dash rule | CLAUDE.md: "No em-dashes anywhere in this repo's prose (SKILL.md files, docs, README.md, CHANGELOG.md, ADRs, changesets, code comments)." `grep -c — CHANGELOG.md` = **68 lines** (v1.0.0: 8, v1.0.1: 1, v1.1.0: 24, v1.2.0: 33, v1.2.2: 1, v1.2.3: 1). E.g. line 142: "Graduate **`to-questionnaire`** out of `in-progress/` into the **Productivity** bucket, so it ships in the plugin. It turns a decision you can't answer alone into a Markdown questionnaire for the one person who can — filled in async, or worked through together in a meeting." Skills, docs, ADRs, changesets, and the current v1.3.2 section are clean, so this is a historical violation never cleaned up. |
| 2 | Minor | `docs/productivity/wait-what.md` is missing the "Common questions" section | CLAUDE.md: "A finished page carries four sections: **What it does**, **When to reach for it**, **Common questions**, and **It's working if**." Actual headings in that file: What it does / When to reach for it / The name is the mechanism / It plugs into the language you already have / It's working if / Where it fits. All other 27 docs pages have all four sections. |
| 3 | Minor | `skills/in-progress/software-factory/SKILL.md` has no `agents/openai.yaml` | invocation.md: "Every skill also carries an `agents/openai.yaml` beside its `SKILL.md`." All other 39 skills have one. |

## Checked and clean (no bug)

- All 40 SKILL.md frontmatters: name matches directory, description present.
- plugin.json `skills` array = exactly the 27 promoted skills (20 engineering + 7 productivity); in-progress and misc correctly excluded.
- README install blocks match `.agents/install-block.md` canonical blocks verbatim for all 5 agents (Claude Code, Codex, Copilot, Gemini, skills.sh).
- Bucket READMEs mention every skill; docs pages exist for all 27 promoted skills.
- User-invoked frontmatter (`disable-model-invocation: true`) matches README grouping for all 27 promoted skills; `agents/openai.yaml` `allow_implicit_invocation: false` in sync.
- ask-matt mentions all 16 user-invoked skills (1–9 mentions each).
- Zero dead relative .md links (104 checked in skills/; docs/ and .agents/ also clean). All files referenced by key skills exist (`scripts/hitl-loop.template.sh`, `tests.md`, `mocking.md`, `HTML-REPORT.md`, `DEEPENING.md`, `DESIGN-IT-TWICE.md`, `PHASE-BOUNDARIES.md`, `AGENT-BRIEF.md`, `OUT-OF-SCOPE.md`, perfect-docs `guides.md`/`links.md`/`examples.md`).
- `docs/engineering/resolving-merge-conflicts.md` is correctly marked "Archived" — the documented exception for a removed promoted skill (CHANGELOG #1120).
- Versions consistent: package.json 1.3.2 = plugin.json 1.3.2 = CHANGELOG head 1.3.2.

## Weak points (coverage gaps)

1. **No evals, no test suite.** No `evals/` or `tests/` directory anywhere; the only `tests.md` is a reference doc inside `tdd` (test-writing guidance, not a test suite). Nothing in this repo proves a skill works on a real task.
2. **CI checks only frontmatter.** `.github/workflows/check.yml` runs `npm run check-frontmatter` and nothing else. None of the repo's own invariants are automated: docs four-section rule, em-dash rule, README ↔ plugin.json sync, ask-matt sync, install-block verbatim. All enforced by hand — and the em-dash rule is in fact violated (bug #1).
3. **No anti-rationalization content anywhere.** `grep -ri rationaliz skills docs README.md` = 0 hits.
4. **No verification gate, no evidence rule.** `grep -ri "verification gate" skills docs` = 0 hits. No skill requires test/build output as evidence; nothing says "seems right is never sufficient".
5. **No "never weaken a test" rule.** `grep` in tdd/implement/diagnosing-bugs for weaken/skip/silence a test = only "skip unrelated init" (a speed tip in diagnosing-bugs).
6. **No confidence target for requirements.** `grep` for confidence / "one question at a time" / 95% in grilling and grill-with-docs = 0 hits. grilling asks the whole frontier in one round (multiple questions per round, by design). to-spec explicitly says "Do NOT interview the user; just synthesize what you already know." No step lists ambiguities with what each reading changes.
7. **No per-step exit criteria in most skills.** `implement` is 17 lines with no exit criteria; `tdd` has "Rules of the loop" but no per-step exit criteria; `to-spec` is a template with no verification. diagnosing-bugs is the exception (completion criteria per phase).
8. **Architecture is survey-only, with no measurement.** improve-codebase-architecture says so itself: "It is a survey, not a rescue." It finds candidates but implements nothing, and has no measurable before/after criteria for whether a deepening helped. Its HTML report loads Tailwind + Mermaid via CDN, so it needs network to render styled.
9. **code-review has no severity scale and no gate.** It distinguishes hard violations from judgement calls, but has no Blocker / Should-fix / Nit labels, and nothing blocks a merge on its findings — findings are reported, action is unenforced.
10. **No failure-mode fallbacks per skill.** Only diagnosing-bugs has one ("When you genuinely cannot build a loop: stop and say so").
11. **Thin wrappers, no shared definition of done.** grill-me is 7 lines (just calls grilling); implement is 17 lines. There is no shared "done" checklist across the flow.
12. **Router is human-triggered only.** ask-matt is user-invoked; model-invoked skills rely on description triggers. No hooks that auto-inject skills at session start.
13. **No security or performance skill.** diagnosing-bugs covers performance regressions in one branch; there is no dedicated security or performance discipline.
14. **Versioning is repo-wide only.** Individual skills have no version; a user cannot tell whether one skill changed without reading the whole CHANGELOG.

## What it does BETTER than our skill (honest)

1. **diagnosing-bugs is a deeper debugging loop than ours.** 10 ways to build a feedback loop, loop-tightening (speed / sharpness / determinism), non-deterministic bug handling (raise the reproduction rate until debuggable), the mutation-diff check (diff a forced mutation against a pristine copy before trusting the red), ranked falsifiable hypotheses, and a cleanup checklist. Our 5-step loop is simpler; theirs covers more failure modes.
2. **The whole flow is a connected system, not one skill.** grill → spec → tickets → implement (TDD + code-review) → retro, with a router (ask-matt) mapping the flows, phase boundaries, and context hygiene. Ours is one skill plus a router.
3. **code-review's two-axis parallel sub-agents + Fowler smell baseline** (12 named smells) is stronger than our single five-axis review — the parallel design prevents one axis polluting the other.
4. **codebase-design's shared vocabulary** (module / interface / depth / seam / adapter / leverage / locality) enforced through GLOSSARY.md + ADRs is more rigorous than our smell list + design target.
5. **Install and packaging.** One-command install for 5+ agents, auto-updating plugin, changesets-based releases, marketplace.json, per-skill docs pages, version-sync script. Our skill has no repo, no releases, no CI.
6. **grilling's design-tree / frontier model** with recommended answers ("yes accepts the recommended answer") is a more efficient interview than one-question-at-a-time for complex decisions.
7. **retro closes the loop** by turning session mistakes into environment improvements (mechanical mistakes → deterministic checks). We have no equivalent skill.
8. **Battle-tested in public.** The author uses the skills daily on real projects; SCOPE.md requires every change to start from an observed real failure, and the issue trail is public.

## Exploitable gaps for our skill (things to add that it lacks)

1. **Evals + a test suite** — they have none. Our biggest differentiator; we already have 3 evals, keep adding (different problem classes, messier code).
2. **Anti-rationalization table** — they have none anywhere.
3. **Explicit verification gate with evidence requirements** — they have none.
4. **"Never weaken a test" rule.**
5. **Confidence target (~95%) + ambiguity listing** (what each reading changes).
6. **Per-step exit criteria** — ours already has them; keep and emphasize.
7. **Automated checks of our own invariants** (frontmatter script — they have check-frontmatter.mjs; ours should check name/description/version/sync too).
8. **A retro-style step** — learn from each round (our loop already does this; make it a skill feature, not just loop machinery).
9. **Measurable architecture criteria** — they have none; our architecture checklist's improvement numbers are a real lead.
10. **Second review with severity labels** — their code-review lacks a severity scale; ours has Blocker / Should-fix / Nit.

## Blocked / unverified

- Running `scripts/check-frontmatter.mjs`, `scripts/link-skills.sh`, or `npx skills@latest add` was blocked by an execution-risk check on the cloned content. Frontmatter was validated manually instead (all 40 pass).
- Star counts / trending claims ("694 stars today") are not verifiable from the clone and were not checked.

## Update — round 42 (2026-12-05): first movement since round 2

Remote HEAD moved: f72828b ("implement-spec: delegate all
hands-on work, including debugging (#1556)"), one commit ahead
of the local clone's 72188b2. Full diff read (5 files, 14
insertions, 2 deletions): two new changesets; one line in
`docs/productivity/handoff.md` (the handoff document "is
dated, and it tells the next agent to check branches, PRs and
issues before acting"); one line in
`skills/engineering/implement-spec/SKILL.md` ("Delegate all
hands-on work, including debugging, to subagents, each started
with a fresh context window."); two lines in
`skills/productivity/handoff/SKILL.md` (date the document, and
tell the next agent every claim was true then but may have
moved on: check any state before acting on it). NO GATE MOVES:
the delegation line adds no reproduce-first step, debugging
loop, second review, or verification gate (A stays 30); the
handoff lines add no eval, test suite, anti-rationalization
content, or verification evidence requirement (E stays 20, G
stays 70). The local clone was left untouched at 72188b2
(read-only discipline). Open issues 211 → 209: #1555 closed
2026-12-05T11:59:28Z (docs-only, 27 minutes after creation)
and #1377 closed 2026-12-05T12:04:55Z ("implement-spec:
clarify the orchestrator's implementation and debugging
boundary") — #1377 is now the most recently closed by closed
date (search-reported; direct fetch pending after the core API
rate-limit reset 2026-12-05T17:31:46 Tehran), and its fix is
the implement-spec one-liner in f72828b (PR #1556, not #306 —
#306's work has still not landed). Newest open issue is now
#1512 (2026-11-30).
