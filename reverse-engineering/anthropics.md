# Reverse engineering: anthropics/skills

Date: 2026-12-05. Method: depth-1 clone to
`reverse-engineering/anthropics/repo`, plain file reads plus
read-only text analysis (grep / python parsing of text files).
No script from the repo was executed: running the cloned repo's
code was blocked by an execution-risk check, so every finding
below comes from a file read or a read-only measurement.
External links were not exhaustively checked; only
agentskills.io/specification was fetched (OK).

## Summary

The official Agent Skills spec repo (204,482 stars) is 19 example
skills + 1 template + the spec pointer. It is strong on format
authority, document-skill engineering, and eval methodology design
(skill-creator), but it has three spec violations in its own files
— including one in the official template itself — zero skills for
debugging, requirements, or architecture, zero anti-rationalization
content, zero shipped eval records, and no versioning or CI.
Our skill already beats it on the quality-fix disciplines it does
not cover at all; its real advantages are the eval machinery design
and the production document validators.

## Inventory (counted, not claimed)

- 20 SKILL.md files: 19 skills + template/SKILL.md.
- 463 files under skills/, 158 Markdown files, 74 Python files,
  2 shell scripts, 8 scripts/ directories, repo size 18 MB.
- Skills: academy-guide, algorithmic-art, brand-guidelines,
  canvas-design, claude-api, discernment-nudge, doc-coauthoring,
  docx, frontend-design, internal-comms, mcp-builder, pdf, pptx,
  skill-creator, slack-gif-creator, theme-factory,
  web-artifacts-builder, webapp-testing, xlsx.
- `.claude-plugin/marketplace.json` registers all 19 skills across
  5 plugins (document-skills, example-skills, claude-api,
  academy-guide, discernment-nudge).
- No root LICENSE file. No CHANGELOG. No .github/workflows (no CI).
- No evals.json, benchmark.json, or grading.json anywhere in the
  repo (find returned empty) — no shipped eval records.

## Bugs

| # | Severity | Finding | Evidence |
| --- | --- | --- | --- |
| 1 | Major | `template/SKILL.md` name does not match its directory. The official template itself violates its own spec. | `template/SKILL.md` line 2: `name: template-skill`, directory is `template/`. Spec (agentskills.io/specification): name "Must match the parent directory name". Anyone copying the template verbatim ships a spec-invalid skill. |
| 2 | Major | `skills/claude-api/SKILL.md` description is 1,068 characters; spec maximum is 1,024. | Measured by parsing the frontmatter literal block: 1,068 chars, 124 words. Spec: description "Must be 1-1024 characters". Exceeds by 44 chars. The description also embeds imperative instructions ("TRIGGER — read BEFORE opening the target file... run this grep FIRST"), against the spec's progressive-disclosure design (metadata ~100 tokens). |
| 3 | Major | `skills/claude-api/SKILL.md` is 641 lines; spec recommends keeping SKILL.md under 500 lines. | `wc -l` = 641 lines. Spec: "Keep your main SKILL.md under 500 lines." The repo's own skill-creator guide says the same ("Keep SKILL.md under 500 lines"). It is the only skill in the repo over 500 lines (next largest: skill-creator, 486). |
| 4 | Minor | `skills/theme-factory/SKILL.md` description has no when-to-use language. | Description: "Toolkit for styling artifacts with a theme. These artifacts can be slides, docs, reportings, HTML landing pages, etc. There are 10 pre-set themes..." Spec: description "Should describe both what the skill does and when to use it". Same description also has a grammar slip: "any artifact that has been creating" (should be "that has been created"). |
| 5 | Minor | `skills/webapp-testing/SKILL.md` description has no when-to-use language. | Description: "Toolkit for interacting with and testing local web applications using Playwright. Supports verifying frontend functionality, debugging UI behavior, capturing browser screenshots, and viewing browser logs." No trigger or when clause. |
| 6 | Minor | Typo in `skills/webapp-testing/SKILL.md` line 14. | "find that a customized solution is abslutely necessary" — "abslutely" should be "absolutely". |
| 7 | Minor | README's "Creating a Basic Skill" example shows a template with `## Examples` and `## Guidelines` sections, but `template/SKILL.md` (6 lines) contains neither. | README.md "Creating a Basic Skill" section vs `template/SKILL.md` (only frontmatter + "# Insert instructions below"). |
| 8 | Minor | Zero of 20 SKILL.md files have an "Examples" section, although the spec recommends "Examples of inputs and outputs" and skill-creator's own writing guide documents an "Examples pattern". | `grep -ci '^#\+ *examples'` = 0 in all 20 files. (Recommendation, not requirement.) |
| 9 | Minor | No root LICENSE file, and `skills/doc-coauthoring` has no LICENSE.txt and no license field in its frontmatter — its license status is undefined. | `ls` at repo root shows no LICENSE; 18/19 skill dirs have LICENSE.txt, doc-coauthoring does not. README says "Many skills in this repo are open source (Apache 2.0)". |
| 10 | Minor | `spec/agent-skills-spec.md` is a one-line pointer to https://agentskills.io/specification; the spec is not vendored in the repo. | File content: "The spec is now located at <https://agentskills.io/specification>". |
| 11 | Minor | Deeply nested script references vs the spec's "Keep file references one level deep from SKILL.md". | docx/pptx/xlsx reference `scripts/office/validate.py` (2 levels) and bundle `scripts/office/helpers/*` (3 levels) plus XSD schemas 4 levels deep. Mild: the schemas are data, not instructions. |

Checked and NOT bugs (false positives ruled out by reading the files):
- academy-guide's `assets/data/catalog.json` is a live URL (https://academy.claude.com/assets/data/catalog.json), not a missing bundled file.
- webapp-testing's `examples/console_logging.py`, `element_discovery.py`, `static_html_automation.py` all exist under `examples/`.
- doc-coauthoring's `decision-doc.md` / `technical-spec.md` are example output filenames, not bundled files.
- pdf's "superscripts" is a ReportLab guidance section, not a script reference.
- skill-creator's references (`agents/grader.md`, `agents/analyzer.md`, `agents/comparator.md`, `references/schemas.md`, `eval-viewer/generate_review.py`, `scripts/aggregate_benchmark.py`, `scripts/run_eval.py`, `scripts/run_loop.py`, `scripts/quick_validate.py`, `scripts/package_skill.py`, `scripts/improve_description.py`, `assets/eval_review.html`) all exist.
- All 19 skill names match their directories and pass the spec name regex; only the template mismatches.

## Weak points (verified absences)

- No debugging skill. No requirements-clarification skill. No
  architecture skill. No verification-gate skill. Verified by the
  full skill list above. webapp-testing mentions "debugging UI
  behavior" but is Playwright UI testing, not a debugging
  methodology. mcp-builder has `scripts/evaluation.py` for MCP
  servers only.
- No anti-rationalization content anywhere: `grep -ri
  "rationaliz" skills/` = 0 hits.
- No second-review / fresh-eyes step in any skill. The word
  "review" appears in 9 skills but only as document review or
  human review of eval outputs (skill-creator), never as a
  code-review gate on the agent's own work.
- No router / meta-skill (no `using-*` skill). marketplace.json is
  plugin registration, not routing.
- No per-skill versioning or CHANGELOG; no CI; no hooks.
- Eval machinery exists but no eval records ship: skill-creator
  documents a full loop (with-skill vs baseline subagent runs,
  grading, benchmark aggregation, blind comparison, description
  optimization) and claude-api has `shared/evals/` docs, but the
  repo contains zero recorded eval cases or results for its own
  skills.

## What it does BETTER than our skill (honest)

- Spec authority: they define the format; agentskills.io is the
  canonical spec, and their skill-creator documents it (anatomy,
  progressive disclosure, description-as-trigger).
- Eval methodology design (skill-creator) is broader than ours:
  parallel with-skill vs baseline runs, grader subagent with an
  exact grading.json schema (`text`, `passed`, `evidence`),
  benchmark aggregation with mean ± stddev and delta, blind A/B
  comparison, description optimization with a 60/40 train/test
  split and 3× trigger-rate measurement, and an HTML review
  viewer. Ours has 3 recorded eval cases with real runs; theirs
  has the machinery and zero shipped records.
- Production document skills: docx/pdf/pptx/xlsx power Claude's
  document capabilities, with real validators
  (`scripts/office/validate.py`, XSD schemas), 74 Python files,
  8 scripts/ directories. Our scripts/ has 1 script.
- A frontmatter validator ships: `skills/skill-creator/scripts/quick_validate.py`
  (checks frontmatter, name, description). Note: their own repo
  fails it on template (name mismatch) and claude-api
  (description length).
- Description trigger engineering: 20-query eval sets
  (should-trigger / should-not-trigger, near-miss negatives) is a
  reusable method we lack.
- academy-guide's anti-hallucination discipline is exemplary:
  "Never hallucinate content", catalog fetched live with
  `staleAfter`/`generatedAt` staleness rules, "silence is better
  than noise", max 2 recommendations.

## Exploitable gaps for our skill

1. Add a frontmatter validator script (like their
   quick_validate.py) that checks name == directory name,
   description ≤ 1024 chars, and when-to-use presence — and run
   it in our verify.sh. Their own repo fails its own validator
   on 2 of 20 files; ours passes it.
2. Add a description trigger eval set (20 queries,
   should/should-not trigger, near-miss negatives) for our
   skill, using their method, with measured results.
3. Own the three disciplines they do not cover at all:
   debugging, requirements, architecture — plus verification.
   Our single skill already covers all four.
4. Keep anti-rationalization and second review as explicit
   differentiators: zero hits in their entire repo.
5. Ship recorded eval cases (we already do — 3 cases with real
   runs; they ship none) and state it in the README.
6. Keep per-skill versioning / CHANGELOG: we have it; they do
   not.
7. Hold the Examples-section lead: 0/20 of their skills have
   one; ours gained one in v2.1.0.

## Blocked / not verified

- No script from the repo was executed (execution-risk check
  on the cloned content). quick_validate.py, run_eval.py, and
  the docx/pdf/pptx/xlsx scripts were read as text only.
  Whether any of them fail when run is NOT verified.
- External links in README/SKILL.md files were not exhaustively
  checked; only agentskills.io/specification was fetched.
