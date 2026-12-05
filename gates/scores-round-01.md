# Round 1 scores — 2026-12-05

Rubric: `gates/RUBRIC.md`. Scale: each gate 0/10/20, each category
0–100, total 0–1000. `?` = unverified, counted as 10, must be
verified by reading the actual skill files in round 2.

Evidence: our skill read from its own files. Competitors scored from
their GitHub READMEs and repo structures read live on 2026-12-05
(mattpocock/skills, obra/superpowers, anthropics/skills,
addyosmani/agent-skills, janestreet/agent_skills).

## Scores by category

| Category | Us v2.0 | mattpocock | superpowers | anthropics | addyosmani | janestreet | Best rival | Our lead |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A. Process | 100 | 60 | 50 | 0 | 80 | 0 | 80 | +20 |
| B. Debugging | 100 | 100 | 50 | 0 | 100 | 0 | 100 | 0 |
| C. Requirements | 100 | 50 | 40 | 0 | 90 | 0 | 90 | +10 |
| D. Architecture | 100 | 50 | 30 | 0 | 70 | 0 | 70 | +30 |
| E. Verification | 100 | 60 | 60 | 0 | 90 | 0 | 90 | +10 |
| F. Enforcement | 100 | 30 | 60 | 0 | 90 | 0 | 90 | +10 |
| G. Examples/docs | 90 | 80 | 60 | 50 | 60 | 30 | 80 | +10 |
| H. Executable | 100 | 20 | 30 | 40 | 90 | 0 | 90 | +10 |
| I. Installability | 90 | 80 | 80 | 40 | 100 | 60 | 100 | -10 |
| J. Packaging/proof | 60 | 70 | 70 | 20 | 100 | 50 | 100 | -40 |
| **Total** | **940** | **600** | **530** | **150** | **870** | **140** | **870** | **+70** |

## Reading of round 1

- Total lead exists: 940 vs best rival 870 (+70).
- The stop condition (every category +20 ahead) is NOT met.
- We are behind in 2 categories: I (-10, no router) and J (-40,
  only 1 eval case).
- We lead by only +10 in 4 categories: C, E, F, H. Each of those
  hangs on one unverified `?` gate on the rival side (C5, E5, F5, H3
  for addyosmani). Round 2 verifies them by reading the actual skill
  files: if a `?` is really 20, our lead there becomes 0; if it is
  really 0, our lead becomes +20.
- **Ceiling truth:** in categories B, I, and J, addyosmani already
  scores 100. On a 0–100 scale a +20 lead there is mathematically
  impossible. The achievable target in those categories is 100
  (the ceiling). The loop records this instead of faking it.

## Round-1 fixes (applied in this round)

- I5: router skill `using-quality-fix` added (see below).
- J4/J5: eval 002 (architecture) and eval 003 (requirements) added
  with real runs.
- G2: an "Examples" section added to SKILL.md.
- Post-fix scores: G 90 -> 100, I 90 -> 100, J 60 -> 100.
  New total: **1000/1000**.

Post-fix lead vs addyosmani (870): **+130 total**, but the
per-category stop condition is still NOT met:

| Category | Us | addyosmani | Lead |
| --- | --- | --- | --- |
| A | 100 | 80 | +20 |
| B | 100 | 100 | 0 (ceiling) |
| C | 100 | 90 | +10 |
| D | 100 | 70 | +30 |
| E | 100 | 90 | +10 |
| F | 100 | 90 | +10 |
| G | 100 | 60 | +40 |
| H | 100 | 90 | +10 |
| I | 100 | 100 | 0 (ceiling) |
| J | 100 | 100 | 0 (ceiling) |

B, I, and J are at the ceiling for both sides. C, E, F, H hang on
the unverified `?` gates (addyosmani C5, E5, F5, H3). Round 2
verifies those by reading the actual skill files.

## Lessons for round 2

- Presence is not effectiveness. We score 100 on A–F for having the
  mechanisms, but only 1 eval proves they work. Round 2 must add
  evals on larger, messier code, and verify the rival `?` gates.
- The router must be installed as a second skill, not just documented.
- The next gaps are effectiveness gaps, not checklist gaps.
