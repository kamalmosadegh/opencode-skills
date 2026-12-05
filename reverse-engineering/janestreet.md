# Reverse engineering: janestreet/agent_skills

Date: 2026-12-05. Method: depth-1 read-only clone, every real file
read, frontmatter validated by script, claims checked against the
files. Clone lives at `reverse-engineering/janestreet/repo/` (read
only; nothing edited, committed, pushed, or filed there).

## Summary

A 16,178-star repo (created 2026-11-03, 4 commits, 0 releases) that
contains exactly one skill: `socratic-tutor`, a Socratic tutoring
prompt. Total real content is 177 lines across 4 files. The skill
itself is well written for its niche and its strictness rules are
genuine, but the repo is a static export, not a living project: no
evals, no tests, no scripts, no versioning, no community path (PRs
that change skills are refused by policy). The most verifiable defect
is in its only worked example: the skill-map numbers contradict
themselves twice. Frontmatter is valid. The install instructions
match the layout.

## Repo contents (complete)

- `README.md` — 40 lines
- `CONTRIBUTING.md` — 8 lines
- `LICENSE.md` — 21 lines, MIT, Copyright (c) 2026 Jane Street Group, LLC
- `socratic-tutor/SKILL.md` — 102 lines (the only skill)
- `.gitignore` — OCaml build artifacts (`_build`, `*.install`,
  `*.merlin`, `_opam`); no OCaml code exists in the repo
- `.ocamlformat` — `profile=janestreet`; no OCaml code exists

No `evals/`, no `tests/`, no `scripts/`, no `references/`, no
`CHANGELOG.md`, no version string anywhere (grep for
`version|changelog` returns nothing), no releases, no tags.

## Bugs

| # | Severity | Finding | Evidence |
| --- | --- | --- | --- |
| 1 | minor | The skill-map example contradicts itself twice. The overall line prints `######.... 58%`, but 6 of 10 blocks is 60%, and the mean of the three subskills (4+3+1)/15 is 53.3%. Three different values for one number. The subskill bars are all correct (8/10 = 80% for 4/5, 6/10 = 60% for 3/5, 2/10 = 20% for 1/5), so only the overall line is wrong — but it is the only specification of how "overall" is computed, and it is wrong two ways. | `socratic-tutor/SKILL.md:44,46-48`: `Topic: <topic> overall: ######.... 58%`, `subskill A [########..] 4/5`, `subskill B [######....] 3/5`, `subskill C [##........] 1/5`. Verified by computation: 6/10 = 60%, (4+3+1)/15 = 53.3%. |
| 2 | minor | "Render the map as ASCII" contradicts the next instruction to use Unicode block characters. U+2588 / U+2591 are not ASCII. | `socratic-tutor/SKILL.md:41`: `Render the map as ASCII after every level change`; `:51`: `Use solid/light block characters (U+2588 / U+2591) for the bars when rendering.` |
| 3 | minor | "Save state" / "resume from" is a promised feature with no specification: no schema, no example block, no rule for malformed or partial state. The round-trip cannot be verified from the skill. | `socratic-tutor/SKILL.md:98-101`: `"save state" — emit a compact block (topic, skill map with levels, notes on misconceptions and what has been covered)`; `"resume from:" — followed by a saved state block; restore it and continue where it left off`. |
| 4 | minor | Broad topics get a "two-level tree" but the map format only renders a flat list. There is no rendering for the tree and no rule for when to move to the next branch. | `socratic-tutor/SKILL.md:24`: `For broad topics, make a two-level tree and pick the first branch to work on.` Map format at `:41-48` is flat only. |
| 5 | minor | The strictest rules are unquantified. "Lower the level" on a failed review does not say by how much (one level? back to the last demonstrated level?). "2+ independent checks" never defines what makes a check independent. | `socratic-tutor/SKILL.md:73`: `Raise a level only on demonstrated performance across 2+ independent checks, at least one of them unprompted recall`; `:79`: `If the user fails a review, lower the level and revisit.` |
| 6 | minor | The one-question-at-a-time rule is soft in the diagnostic. The explicit rule lives in the teaching loop (`:55`), which runs after the diagnostic; the diagnostic step itself never repeats it — it relies on the preamble sentence in step 2. A literal implementation could batch all 3-5 diagnostic questions in one message. | `socratic-tutor/SKILL.md:25`: `Tell the user that you will start by asking a few questions, one at a time`; `:55`: `Ask ONE question at a time. End the message immediately after the question`. |
| 7 | minor | The chatbot install path says to paste "the body of the skill's SKILL.md" without saying to strip the YAML frontmatter, so a plain-chatbot user pastes literal `name:` / `description:` metadata into the prompt. | `README.md` (How to use): `paste the body of the skill's SKILL.md into the chat (or into a custom/system prompt)`. |
| 8 | minor | The README calls it "A collection of skills" and says "we use them day to day" — the repo contains exactly one skill. | `README.md:3`: `A collection of skills for AI agents and chatbots.`; Contributing section: `where we use them day to day`. |
| 9 | minor | Export residue: `.ocamlformat` (`profile=janestreet`) and a `.gitignore` for OCaml build artifacts, with zero OCaml files in the repo. Harmless, but it shows the repo is a raw internal export, not a curated public project. | `.ocamlformat`, `.gitignore` (`_build`, `*.install`, `*.merlin`, `_opam`). |

No critical or major bugs were found. Nothing in the skill is
broken at the level of its core function: the Socratic loop, the
strict level rules, and the intent guard are all coherent and
internally consistent.

## Verified as correct (checked, not assumed)

- Frontmatter is valid: `name: "socratic-tutor"` matches the
  directory name, matches `^[a-z0-9]+(-[a-z0-9]+)*$`, and the
  description is 341 characters, within the 1-1024 limit. Only two
  keys exist (`name`, `description`); no version, license, or
  compatibility field.
- The README's feature list is accurate: the skill really has a
  diagnostic, a skill map with levels 0-5, one question at a time,
  spaced review, and a final assessment.
- The install instructions match the actual layout: the skill is one
  directory (`socratic-tutor/`) containing only `SKILL.md`, so
  copying it into a skills folder works as documented. No per-agent
  install commands are given.
- The one-question rule is genuinely enforced in the teaching loop:
  "End the message immediately after the question and wait for the
  answer; do not add hints, example answers, or teaching content
  after it."

## Weak points

- One skill, one niche. Zero coverage of code quality, debugging,
  requirements, architecture, testing, or review. It is not a
  competitor in our space; it is a competitor for attention and
  stars only.
- No proof of any kind: no evals, no tests, no scripts, no
  verification gate, no references or checklists, no changelog, no
  version, no releases, no tags, no CI. The skill has never been
  demonstrated working in the repo itself.
- Frozen by policy. `CONTRIBUTING.md` and the README both state
  they are not looking for new skills or for PRs that change the
  text of existing ones, and that adapted copies should be kept
  private. The repo cannot improve from outside; it changes only
  from inside Jane Street. 4 commits since 2026-11-03, 0 releases.
- No router or meta-skill, no per-agent install docs, no hooks.
- 16,178 stars on 4 commits is brand trust, not iteration. The
  star count measures Jane Street's reputation, not the skill's
  measured quality.

## What it does better than our skill (honest)

- Its evaluation rules are a real, concrete evidence bar for human
  learning: levels earned on 2+ independent checks with at least
  one unprompted recall, spaced review with level-lowering, level 5
  requiring an edge case plus a teach-back, and an explicit
  no-flattery rule. Our verification gate is for code; theirs is
  for learning, and it is comparably strict.
- Session portability: the "save state" / "resume from" commands
  let a session continue in a new context. Our skill has nothing
  equivalent.
- The intent-confirmation guard ("A false start costs the user an
  unwanted quiz; a confirmation costs one word") is a good UX guard
  our triage step does not state explicitly.
- The skill-map rendering spec is concrete: exact format, exact
  characters, exact moments to render. Our final report step is
  less precisely specified.
- Description hygiene is good: trigger phrases plus explicit
  NOT-for cases.
- Institutional authority: exported from internal daily use at
  Jane Street. That is real dogfooding in its niche.

## Exploitable gaps for our skill

- Add session-persistence commands (save/resume state) to our
  skill or router — it is a genuinely useful feature we lack.
- Add an explicit false-start / intent-confirmation guard at
  triage, in their words' spirit: confirm before launching an
  expensive loop.
- Specify the final report's rendering as precisely as their skill
  map: fixed format, fixed moments to emit it.
- Lead with measured proof. They have zero evals, zero tests, zero
  scripts. Our evals 001-003 with recorded before/after runs and
  `verify.sh` are a differentiator they cannot match without
  building the same machinery.
- Lead with breadth. They cover one tutoring niche; we cover three
  problem classes (wrong code, weak architecture, unclear
  requirements) plus a router.
- Out-iterate them. Their repo is frozen by policy (4 commits, 0
  releases). Ours improves every round.
- Note their unverified example honestly if it ever comes up: even
  a prestigious repo ships a worked example whose numbers do not
  add up. Our "verify with evidence" gate exists precisely for
  that failure mode.

## Not verified (out of scope for a static review)

- Whether the skill actually works in a live tutoring session.
  That would need a live agent run and is not claimed here.
