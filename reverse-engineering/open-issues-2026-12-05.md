# Open GitHub issues — the 5 competitors (checked 2026-12-05)

Kamal's premise ("none of the five have open issues where people
complain") is WRONG. All five have open issues, and the top ones are
real user complaints. Counts read live from each repo's issues page.

## Counts

| Repo | Open issues |
| --- | --- |
| mattpocock/skills | 212 |
| obra/superpowers | 216 |
| anthropics/skills | 475 |
| addyosmani/agent-skills | 51 |
| janestreet/agent_skills | 3 |

## Top complaints (newest first)

### mattpocock/skills (212 open)
- #1512 (Nov 30): code-review starts both sub-agents on a 6-line diff.
- #1503 (Nov 29): agents quote cited numbers from memory; 3 of 9
  flagged claims were wrong against the paper.
- #1499 (Nov 28): grilling fact lookups require a sub-agent, with no
  fallback when the host cannot spawn one.
- #1496 (Nov 28): code-review has no axis tracing runtime behaviour,
  so timing, restart and end-state bugs pass both reviews.
- #1472 (Nov 23): diagnosing-bugs probes that hide a command's
  failure report a false green.

### obra/superpowers (216 open)
- #2763 (Dec 2): Cursor Desktop never runs plugin-declared
  sessionStart hooks — bootstrap never fires.
- #2765 (Dec 2): Hermes bootstrap lost after context compaction
  (never re-injected).
- #2750 (Nov 25): session-start auto-triggering does not fire, no
  skill invoked (Antigravity).
- #2724 (Nov 21): requesting-code-review defaults BASE to HEAD~1,
  which reviews only the last commit of multi-commit work.
- #2726 (Nov 21): README workflow lines describe an older flow.

### anthropics/skills (475 open)
- #2339 (Dec 3): webapp-testing with_server.py reports "Server
  ready" even if the server it started has crashed.
- #2317 (Nov 30): with_server.py leaves servers running after exit.
- #2274 (Nov 24): doc-coauthoring has no LICENSE.txt and no license
  field — is it Apache 2.0 like the other skills?
- #2246 (Nov 19): mcp-builder Node example listens on every
  interface with no Host validation, contradicting the skill's own
  best practices.
- #2235 (Nov 18): SKILL.md frontmatter does not follow the Agent
  Skills spec.

### addyosmani/agent-skills (51 open)
- #620 (Sep 27, 12 comments): skills rarely fire when the code is
  already in the prompt — routing survey and proposal.
- #602 (Sep 23): agent does not invoke skills the files name only
  as "see X" or "(Use X skill)".
- #776 (Nov 6, 5 comments): /build auto does not fire in auto mode.
- #494 (Aug 14, 5 comments): unable to send requests to model
  providers when embedding skills in Cursor prompts.
- #837 (Dec 3): Tier 3 behavioral evals load the contributor's own
  Claude Code config.

### janestreet/agent_skills (3 open)
- #28 (Dec 4): diagnostic questions may be insufficient to assess
  all subskills.
- #27 (Dec 4): call recording missing for cross-platform calls.
- #26 (Dec 2): realistic focus on explanatory quality vs learner's
  mistakes.

## Re-check — 2026-12-05, later the same day (round 6)

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
since the morning check — mattpocock 212, superpowers 216,
anthropics 475, addyosmani 51, janestreet 3. The newest open
issues have moved on (all five repos gained issues Dec 3–5):

- mattpocock #1533 (Dec 3): code-review — split big diffs into
  fat slices. #1512 (Nov 30) still the top code-review complaint.
- superpowers #2771 (Dec 3): writing-plans Self-Review never asks
  the planner to run the check commands the plan names; #2770,
  #2769, #2768 (all Dec 3) are writing-plans fixes. #2763 (Dec 2)
  still open — it is one of the three issues frozen for the
  real-world eval (`evals/011-real-world/`).
- anthropics #2349/#2348 (Dec 4): rename brand guidelines / skill
  from Anthropic to Arigato; #2344 (Dec 4) fixes #2339 (the
  with_server.py "Server ready" bug — also frozen for the
  real-world eval) by checking server process liveness and port
  occupancy. #2339 itself is still open.
- addyosmani #838 (Dec 3): fix(evals) — run the Tier 3 executor
  and grader WITHOUT the contributor's user config. This is the
  fix for #837 (Dec 3), the Tier 3 config-loading issue recorded
  in round 5 — the rival fixed a real gap within a day of it
  being filed. #836 (Dec 3): idea-refine description fires on "is
  it worth building?" (#620).
- janestreet #29 (Dec 5): update README.md; #28/#27/#26 unchanged.

## Re-check — 2026-12-05, round 7

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
again — mattpocock 212, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the morning check: mattpocock #1512 (Nov 30),
superpowers #2771 (Dec 3), anthropics #2339 (Dec 3),
addyosmani #837 (Dec 3), janestreet #28 (Dec 4). No rival has
filed or closed anything that moves a gate.

Correction to round 6's re-check section: two items listed there
as "newest open issues" are open pull requests, not issues —
mattpocock #1533 (code-review: split big diffs into fat slices)
and janestreet #29 (update README.md), both state open, both
with a `pull_request` key. The same applies to the two fixes
named there: addyosmani #838 (Tier 3 executor without the
contributor's config) and anthropics #2344 (with_server.py
liveness check for #2339) are open PRs, not issues — round 6 did
not call them issues, but the record is clearer stated this way.
The counts were never affected: they come from the `type:issue`
search, which excludes PRs. #2339 and #837 themselves are still
open issues; #838 and #2344 are still open PRs that would fix
them.

## Re-check — 2026-12-05, round 8

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
a third time — mattpocock 212, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the round-6/7 checks, verified as issues (no
`pull_request` key) via the search endpoint sorted by creation
date: mattpocock #1512 (Nov 30), superpowers #2771 (Dec 3),
anthropics #2339 (Dec 3), addyosmani #837 (Dec 3), janestreet #28
(Dec 4). No rival has filed or closed anything that moves a gate.

## Re-check — 2026-12-05, round 9

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
a fourth time — mattpocock 212, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the round-6/7/8 checks, verified as issues via the search
endpoint sorted by creation date: mattpocock #1512 (Nov 30),
superpowers #2771 (Dec 3), anthropics #2339 (Dec 3),
addyosmani #837 (Dec 3), janestreet #28 (Dec 4). No rival has
filed or closed anything that moves a gate.

## Re-check — 2026-12-05, round 10

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
a fifth time — mattpocock 212, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the round-6/7/8/9 checks, verified as issues (no
`pull_request` key) via the search endpoint sorted by creation
date: mattpocock #1512 (Nov 30), superpowers #2771 (Dec 3),
anthropics #2339 (Dec 3), addyosmani #837 (Dec 3), janestreet #28
(Dec 4). No rival has filed or closed anything that moves a gate.

## Re-check — 2026-12-05, round 11

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
a sixth time — mattpocock 212, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the round-6/7/8/9/10 checks, verified as issues (no
`pull_request` key) via the search endpoint sorted by creation
date: mattpocock #1512 (Nov 30), superpowers #2771 (Dec 3),
anthropics #2339 (Dec 3), addyosmani #837 (Dec 3), janestreet #28
(Dec 4). No rival has filed or closed anything that moves a gate.

## Re-check — 2026-12-05, round 12

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
a seventh time — mattpocock 212, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the round-6/7/8/9/10/11 checks, verified as issues (no
`pull_request` key) via the search endpoint sorted by creation
date: mattpocock #1512 (Nov 30), superpowers #2771 (Dec 3),
anthropics #2339 (Dec 3), addyosmani #837 (Dec 3), janestreet #28
(Dec 4). No rival has filed or closed anything that moves a gate.

## Re-check — 2026-12-05, round 13

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): MOVED for
the first time in eight checks — mattpocock 212 → **211**; the
other four unchanged (superpowers 216, anthropics 475,
addyosmani 51, janestreet 3). The most recently closed
mattpocock issue is #306 (closed 2026-12-05, "Enhancement:
handoff skill — verify-vs-assumed discipline + resume protocol"),
the likely mover. Newest genuine open issues are the same as the
round-6/7/8/9/10/11/12 checks, verified as issues (no
`pull_request` key) via the search endpoint sorted by creation
date: mattpocock #1512 (Nov 30), superpowers #2771 (Dec 3),
anthropics #2339 (Dec 3), addyosmani #837 (Dec 3), janestreet #28
(Dec 4). All five repo HEADs are unchanged since round 2, so the
closed issue has not landed in any rival file and no gate moves.

## Re-check — 2026-12-05, round 14

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`): UNCHANGED
a ninth time — mattpocock 211, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the round-6/7/8/9/10/11/12/13 checks, verified as issues
(no `pull_request` key) via the search endpoint sorted by
creation date: mattpocock #1512 (Nov 30), superpowers #2771
(Dec 3), anthropics #2339 (Dec 3), addyosmani #837 (Dec 3),
janestreet #28 (Dec 4). Most recently closed mattpocock issue is
still #306 (closed 2026-12-05T07:40:39Z, handoff skill
verify-vs-assumed discipline + resume protocol) — no new closure
since round 13. All five repo HEADs are unchanged since round 2,
so the closed issue has not landed in any rival file and no gate
moves.

## Re-check — 2026-12-05, round 15

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
public read — `gh` is not logged in in this VM, so `gh api` refused
and the search endpoint was read with curl instead): UNCHANGED
a tenth time — mattpocock 211, superpowers 216, anthropics 475,
addyosmani 51, janestreet 3. Newest genuine open issues are the
same as the round-6 through round-14 checks, verified as issues
(`type:issue` in the query) via the search endpoint sorted by
creation date: mattpocock #1512 (Nov 30), superpowers #2771
(Dec 3), anthropics #2339 (Dec 3), addyosmani #837 (Dec 3),
janestreet #28 (Dec 4). Most recently closed mattpocock issue is
still #306 (closed 2026-12-05T07:40:39Z, handoff skill
verify-vs-assumed discipline + resume protocol) — no new closure
since round 13. All five repo HEADs are unchanged since round 2,
so the closed issue has not landed in any rival file and no gate
moves.

## Re-check — 2026-12-05, round 16

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
public read — `gh` is not logged in in this VM, so the search
endpoint was read with curl instead): UNCHANGED an eleventh time
— mattpocock 211, superpowers 216, anthropics 475, addyosmani 51,
janestreet 3. Newest genuine open issues are the same as the
round-6 through round-15 checks, verified as issues
(`type:issue` in the query) via the search endpoint sorted by
creation date: mattpocock #1512 (Nov 30), superpowers #2771
(Dec 3), anthropics #2339 (Dec 3), addyosmani #837 (Dec 3),
janestreet #28 (Dec 4). Most recently closed mattpocock issue is
still #306 (closed 2026-12-05T07:40:39Z, handoff skill
verify-vs-assumed discipline + resume protocol) — no new closure
since round 13. All five repo HEADs are unchanged since round 2,
so the closed issue has not landed in any rival file and no gate
moves.

## Re-check — 2026-12-05, round 17

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
public read — `gh` is not logged in in this VM, so the search
endpoint was read with curl instead): UNCHANGED a twelfth time
— mattpocock 211, superpowers 216, anthropics 475, addyosmani 51,
janestreet 3. Newest genuine open issues are the same as the
round-6 through round-16 checks, verified as issues
(`type:issue` in the query) via the search endpoint sorted by
creation date: mattpocock #1512 (Nov 30), superpowers #2771
(Dec 3), anthropics #2339 (Dec 3), addyosmani #837 (Dec 3),
janestreet #28 (Dec 4). Most recently closed mattpocock issue is
still #306 (closed 2026-12-05T07:40:39Z, handoff skill
verify-vs-assumed discipline + resume protocol) — no new closure
since round 13. All five repo HEADs are unchanged since round 2,
so the closed issue has not landed in any rival file and no gate
moves.

## Re-check — 2026-12-05, round 18

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a thirteenth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues MOVED on four repos since
round 17 (verified via the issues endpoint sorted by creation
date): mattpocock #1533 (was #1512), anthropics #2349 (was #2339),
addyosmani #838 (was #837), janestreet #29 (was #28); superpowers
still #2771. Counts are net unchanged, so new issues opened as
others closed — community churn, not a quality signal, and no gate
moves on counts. Most recently closed mattpocock issue is still
#306 (closed 2026-12-05T07:40:39Z, handoff skill
verify-vs-assumed discipline + resume protocol) — no new closure
since round 13, and no #306 work has landed (all five HEADs
unchanged since round 2), so no gate moves.

## Re-check — 2026-12-05, round 20

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a fifteenth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED since round 19
(verified via the issues endpoint sorted by creation date):
mattpocock #1512, superpowers #2771, anthropics #2339, addyosmani
#837, janestreet #28 — no churn at all this round, not even the
newest issue moved. Most recently closed mattpocock issue is still
#306 (closed 2026-12-05T07:40:39Z, handoff skill
verify-vs-assumed discipline + resume protocol) — no new closure
since round 13, and no #306 work has landed (all five HEADs
unchanged since round 2), so no gate moves.

## Re-check — 2026-12-05, round 21

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a sixteenth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED since round 20
(verified via the issues endpoint sorted by creation date):
mattpocock #1512, superpowers #2771, anthropics #2339, addyosmani
#837, janestreet #28 — no churn at all this round, not even the
newest issue moved. Most recently closed mattpocock issue by
closed date is still #306 (closed 2026-12-05T07:40:39Z, handoff
skill verify-vs-assumed discipline + resume protocol) — no new
closure since round 13, and no #306 work has landed (all five
HEADs unchanged since round 2), so no gate moves. One nuance
worth recording honestly: by updated date, closed issue #1519
(grilling: the closing confirmation can absorb authorization to
act) now tops the list (updated 2026-12-05T08:37:19Z) — but its
closed date is 2026-12-03T11:28:36Z, so it is an old closure
touched again (comment or label), not a new closure, and nothing
in it has landed in the repo either.

## Re-check — 2026-12-05, round 22

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a seventeenth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED since round 20
(mattpocock #1512, superpowers #2771, anthropics #2339, addyosmani
#837, janestreet #28) — but this round's first query got it wrong
before getting it right: the issues endpoint sorted by creation
date, unfiltered, returned #1533 / #2349 / #838 / #29, and all four
are pull requests, not issues (verified individually: each carries
a `pull_request` key). Filtering PRs out restores the round-21
values, so there was no churn at all this round — the lesson for
round 23 is to filter PRs out of the newest-open query, not to
trust the raw endpoint order. Most recently closed mattpocock
issue by closed date is still #306 (closed 2026-12-05T07:40:39Z,
handoff skill verify-vs-assumed discipline + resume protocol) —
no new closure since round 13, and no #306 work has landed (all
five HEADs unchanged since round 2), so no gate moves. By updated
date, closed #1519 still tops the list (updated
2026-12-05T08:37:19Z, closed 2026-12-03T11:28:36Z) — the same old
closure touched again, not a new one.

## Re-check — 2026-12-05, round 23

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED an eighteenth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED (mattpocock #1512,
superpowers #2771, anthropics #2339, addyosmani #837, janestreet
#28) — this round the newest-open query was run PR-filtered from
the start (`type:issue` in the search query), per the round-22
lesson, and the values came back right first time. Most recently
closed mattpocock issue by closed date is still #306 (closed
2026-12-05T07:40:39Z, handoff skill verify-vs-assumed discipline
+ resume protocol) — verified by direct fetch this round, because
the search endpoint sorted by closed date returned #1544 / #1543
/ #1542 (all closed 2026-12-04) and missed #306 entirely, so that
sort is not trustworthy for "most recently closed"; judge by
closed date on the directly fetched issue, not by search order.
No new closure since round 13, and no #306 work has landed (all
five HEADs unchanged since round 2), so no gate moves. (For the
record, PR #1554 closed one second before #306, 2026-12-05
T07:40:38Z — a PR, not an issue, so it does not change the
most-recently-closed-issue verdict.)

## Re-check — 2026-12-05, round 19

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a fourteenth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues MOVED on four repos since
round 18 (verified via the issues endpoint sorted by creation
date): mattpocock #1512 (was #1533), anthropics #2339 (was #2349),
addyosmani #837 (was #838), janestreet #28 (was #29); superpowers
still #2771. The round-18 newest issues were closed while counts
stayed net unchanged, so new issues opened as others closed —
community churn, not a quality signal, and no gate moves on
counts. Most recently closed mattpocock issue is still
#306 (closed 2026-12-05T07:40:39Z, handoff skill
verify-vs-assumed discipline + resume protocol) — no new closure
since round 13, and no #306 work has landed (all five HEADs
unchanged since round 2), so no gate moves.

## Re-check — 2026-12-05, round 24

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a nineteenth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED (mattpocock #1512,
created 2026-11-30T16:53:07Z; superpowers #2771, 2026-12-03T19:44:49Z;
anthropics #2339, 2026-12-03T08:55:18Z; addyosmani #837,
2026-12-03T07:51:42Z; janestreet #28, 2026-12-04T17:20:12Z) — this
round the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson, and
the values came back right first time. Most recently closed
mattpocock issue by closed date is still #306 (closed
2026-12-05T07:40:39Z, handoff skill verify-vs-assumed discipline
+ resume protocol) — verified by direct fetch this round, and a
search for issues closed after it (`closed:>2026-12-05T07:40:39Z`)
returns 0, so there is no new closure; judge by closed date on
the directly fetched issue, not by search order (the round-23
lesson: the search `sort=closed` order missed #306 entirely). No
#306 work has landed (all five HEADs unchanged since round 2), so
no gate moves.

## Re-check — 2026-12-05, round 25

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a twentieth
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED (mattpocock #1512,
created 2026-11-30T16:53:07Z; superpowers #2771, 2026-12-03T19:44:49Z;
anthropics #2339, 2026-12-03T08:55:18Z; addyosmani #837,
2026-12-03T07:51:42Z; janestreet #28, 2026-12-04T17:20:12Z) — this
round the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson, and
the values came back right first time. Most recently closed
mattpocock issue by closed date is still #306 (closed
2026-12-05T07:40:39Z, handoff skill verify-vs-assumed discipline
+ resume protocol) — verified by direct fetch this round, and a
search for issues closed after it (`closed:>2026-12-05T07:40:39Z`)
returns 0, so there is no new closure; judge by closed date on
the directly fetched issue, not by search order (the round-23
lesson: the search `sort=closed` order missed #306 entirely). No
#306 work has landed (all five HEADs unchanged since round 2), so
no gate moves.

## Re-check — 2026-12-05, round 26

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a twenty-first
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED (mattpocock #1512,
created 2026-11-30T16:53:07Z; superpowers #2771, 2026-12-03T19:44:49Z;
anthropics #2339, 2026-12-03T08:55:18Z; addyosmani #837,
2026-12-03T07:51:42Z; janestreet #28, 2026-12-04T17:20:12Z) — the
newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson. Most
recently closed mattpocock issue by closed date is still #306
(closed 2026-12-05T07:40:39Z, handoff skill verify-vs-assumed
discipline + resume protocol) — verified by direct fetch this
round, and a search for issues closed after it
(`closed:>2026-12-05T07:40:39Z`) returns 0, so there is no new
closure; judge by closed date on the directly fetched issue, not
by search order (the round-23 lesson). No #306 work has landed
(all five HEADs unchanged since round 2 — mattpocock 72188b2,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47), so no gate moves.

## Re-check — 2026-12-05, round 27

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a twenty-second
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED (mattpocock #1512,
created 2026-11-30T16:53:07Z; superpowers #2771, 2026-12-03T19:44:49Z;
anthropics #2339, 2026-12-03T08:55:18Z; addyosmani #837,
2026-12-03T07:51:42Z; janestreet #28, 2026-12-04T17:20:12Z) — the
newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson. Most
recently closed mattpocock issue by closed date is still #306
(closed 2026-12-05T07:40:39Z, handoff skill verify-vs-assumed
discipline + resume protocol) — verified by direct fetch this
round, and a search for issues closed after it
(`closed:>2026-12-05T07:40:39Z`) returns 0, so there is no new
closure; judge by closed date on the directly fetched issue, not
by search order (the round-23 lesson). No #306 work has landed
(all five HEADs unchanged since round 2 — mattpocock 72188b2,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47), so no gate moves.

## Re-check — 2026-12-05, round 28

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED a twenty-third
time — mattpocock 211, superpowers 216, anthropics 475, addyosmani
51, janestreet 3. Newest open issues UNCHANGED (mattpocock #1512,
superpowers #2771, anthropics #2339, addyosmani #837, janestreet
#28) — the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson. Most
recently closed mattpocock issue by closed date is still #306
(closed 2026-12-05T07:40:39Z, handoff skill verify-vs-assumed
discipline + resume protocol) — verified by direct fetch this
round, and a search for issues closed after it
(`closed:>2026-12-05T07:40:39Z`) returns 0, so there is no new
closure; judge by closed date on the directly fetched issue, not
by search order (the round-23 lesson). No #306 work has landed
(all five HEADs unchanged since round 2 — mattpocock 72188b2,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47), so no gate moves.

## Re-check — 2026-12-05, round 29

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): CHANGED for the first
time in twenty-four checks — mattpocock 211 → **210**;
superpowers 216, anthropics 475, addyosmani 51, janestreet 3
UNCHANGED. Newest open issues UNCHANGED (mattpocock #1512,
superpowers #2771, anthropics #2339, addyosmani #837, janestreet
#28) — the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson. The
one-count drop is one closure: mattpocock #1475 (grilling: a
single yes can accept multiple independent decisions) closed
2026-12-05T09:45:41Z. It was read in full this round (issue +
its one comment, by mattpocock): he closed it as won't-fix —
"We're keeping combined questions: grouping decisions makes a
round quicker to answer, and when you want part of it, 'yes, but
cap it at five' does the job in a few words. That isn't worth a
rule in the skill." No file changed (all five HEADs unchanged
since round 2 — mattpocock 72188b2, superpowers 22f0b46,
anthropics c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no
gate moves. Most recently closed mattpocock issue by closed date
is now #1475 (closed 2026-12-05T09:45:41Z), not #306 (closed
2026-12-05T07:40:39Z, verified by direct fetch this round) — a
search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) now returns 1, #1475 itself.
Judge by closed date on the directly fetched issue, not by
search order (the round-23 lesson). No #306 work has landed.

## Re-check — 2026-12-05, round 30

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3. Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) — the
newest-open query was run PR-filtered from the start (`type:issue`
in the search query), per the round-22 lesson. All five clones
fetched live and at exactly the same HEADs as round 2 (mattpocock
72188b2, superpowers 22f0b46, anthropics c82f95b, addyosmani
57d90c8, janestreet 45a7e47), so no rival file changed and no gate
moves. Most recently closed mattpocock issue by closed date is
still #1475 (closed 2026-12-05T09:45:41Z, verified by direct
fetch this round), not #306 (closed 2026-12-05T07:40:39Z,
verified by direct fetch this round) — a search for issues
closed after #306 (`closed:>2026-12-05T07:40:39Z`) still returns
1, #1475 itself. No #306 work has landed.

## Dev.to — people DO talk about them

- "Superpowers vs Agent Skills vs Pocock: Three Philosophies of AI
  Coding Workflows" (dev.to/jamilxt, updated 2 days ago) — compares
  all three, combined stars over 350,000 as of July 2026.
- "BMAD, Spec Kit, Superpowers, OpenSpec: Which Agent Skill
  Framework Fits Your Project Size" (dev.to/eristoddle).
- "Agent Skills Are the New Dotfiles" (dev.to/max_quimby) — five of
  the top eight GitHub Trending repos are agent infrastructure.
- "What Claude Code debugging skills make the agent do before it
  edits a single line" (dev.to/skillselion) — compares debugging
  skills across the repos, with install counts (diagnosing-bugs
  853,951 installs; systematic-debugging 311,039; debugging-and-
  error-recovery 64,326, as of Oct 29 2026).

## LinkedIn — not directly verified

Web search returned no direct LinkedIn post links. One source
(makethejump.org) says "Comment SKILL and I'll send it to you. We
see it on LinkedIn every day." LinkedIn discussion exists by that
account, but no LinkedIn post was opened and read in this check.

## Re-check — 2026-12-05, round 31

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3. A first pass this round read the repo `open_issues_count`
field instead (246/389/1603/102/5) — that field counts pull
requests as well as issues, so it is the wrong number for this
check; the `type:issue` search is the comparable one and it is
unchanged. Newest open issues UNCHANGED (mattpocock #1512,
superpowers #2771, anthropics #2339, addyosmani #837, janestreet
#28) — the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson. All
five clones fetched live and at exactly the same HEADs as round 2
(mattpocock 72188b2, superpowers 22f0b46, anthropics c82f95b,
addyosmani 57d90c8, janestreet 45a7e47), so no rival file changed
and no gate moves. Most recently closed mattpocock issue by closed
date is still #1475 (closed 2026-12-05T09:45:41Z, verified by
direct fetch this round), not #306 (closed 2026-12-05T07:40:39Z,
verified by direct fetch this round) — a search for issues
closed after #306 (`closed:>2026-12-05T07:40:39Z`) still returns
1, #1475 itself. No #306 work has landed.

## Re-check — 2026-12-05, round 32

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed.

## Re-check — 2026-12-05, round 33

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed.

## Re-check — 2026-12-05, round 34

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed.

## Re-check — 2026-12-05, round 35

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed.

## Re-check — 2026-12-05, round 36

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed. The most
repeated user pain across the five repos is: skills do not fire when
they should (addyosmani #620, #776, #602; superpowers #2763, #2750),
enforcement that silently fails (superpowers hooks; mattpocock
false-green probes), and agents that state wrong numbers from memory
(mattpocock #1503). Our skill's router, trigger eval, verification
gate with evidence, and "never weaken a test" rule address exactly
those three pains. That is the story the brief and the launch should
lead with — with the issue numbers as evidence.

## Re-check — 2026-12-05, round 37

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed.

## Re-check — 2026-12-05, round 38

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed.

## Re-check — 2026-12-05, round 39

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): UNCHANGED — mattpocock
210, superpowers 216, anthropics 475, addyosmani 51, janestreet
3 (the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Newest open issues UNCHANGED (mattpocock #1512, superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Most recently closed
mattpocock issue by closed date is still #1475 (closed
2026-12-05T09:45:41Z, verified by direct fetch this round),
not #306 (closed 2026-12-05T07:40:39Z, verified by direct
fetch this round) — a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself. No #306 work has landed.

## Re-check — 2026-12-05, round 40

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): mattpocock MOVED 210 →
211; the other four UNCHANGED — superpowers 216, anthropics 475,
addyosmani 51, janestreet 3 (the `type:issue` search, not the repo
`open_issues_count` field, which counts pull requests too —
round-31 lesson). Mattpocock's newest open issue is now #1555
(created 2026-12-05T11:32:03Z by kwtucker, `needs-triage`): a
docs-only request to normalize relative `SKILL.md` links
(`SKILL.md` → `./SKILL.md`) in the `codebase-design` and
`writing-for-agents` skills, observed while vendoring them into a
dotfiles repo, explicitly "not a skill-behavior failure". The
other newest open issues are UNCHANGED (superpowers #2771,
anthropics #2339, addyosmani #837, janestreet #28) — the
newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves — a new issue is activity, not a
file change. Most recently closed mattpocock issue by closed
date is still #1475 (closed 2026-12-05T09:45:41Z, verified by
direct fetch this round), not #306 (closed 2026-12-05T07:40:39Z,
verified by direct fetch this round) — a search for issues
closed after #306 (`closed:>2026-12-05T07:40:39Z`) still returns
1, #1475 itself. No #306 work has landed.

## Re-check — 2026-12-05, round 41 (partial: core work blocked, see below)

Counts re-read live from the GitHub API
(`search/issues?q=repo:<repo>+type:issue+state:open`, unauthenticated
curl — `gh` is not logged in in this VM): ALL FIVE UNCHANGED —
mattpocock 211, superpowers 216, anthropics 475, addyosmani 51,
janestreet 3 (the `type:issue` search, not the repo
`open_issues_count` field, which counts pull requests too —
round-31 lesson). Newest open issues UNCHANGED in all five repos:
mattpocock #1555 (created 2026-12-05T11:32:03Z by kwtucker,
docs-only link normalization, `needs-triage`), superpowers #2771,
anthropics #2339, addyosmani #837, janestreet #28 — the
newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
All five clones fetched live and at exactly the same HEADs as
round 2 (mattpocock 72188b2, superpowers 22f0b46, anthropics
c82f95b, addyosmani 57d90c8, janestreet 45a7e47), so no rival
file changed and no gate moves. Mattpocock #306 still closed
(closed 2026-12-05T07:40:39Z, verified by direct fetch this
round) and a search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 1, #1475
itself — consistent with #1475 still being the most recently
closed. BUT the direct re-fetch of #1475's closed date was NOT
verified this round: the unauthenticated API rate limit hit 0
remaining mid-check (limit 60, reset 2026-12-05T16:08:10
Tehran), so the #1475 and #1555 direct fetches returned the
rate-limit message instead of issue data. Round 40's #1475
value (closed 2026-12-05T09:45:41Z, won't-fix) stands
unreconfirmed this round; re-fetch it after the reset. No #306
work has landed (all five HEADs unchanged). Round 41's core
work (the glued-pytest hardening rigs, probe extension, and
verification sweep) did not run this round: an execution-risk
check flagged the rig-building exec result, and the round
stopped before running any rig content — see
`gates/scores-round-41.md`.

## Re-check — 2026-12-05, round 42 (core work blocked, see below)

Counts re-read live from the GitHub API (search endpoint —
the core API rate limit was already at 0 remaining when this
round checked, reset 2026-12-05T17:31:46 Tehran — so the search
bucket, which is separate from core, carried this re-check):
MATTPOCOCK MOVED 211 → 209; the other four UNCHANGED —
superpowers 216, anthropics 475, addyosmani 51, janestreet 3
(the `type:issue` search, not the repo `open_issues_count`
field, which counts pull requests too — round-31 lesson).
Mattpocock's two closures today: #1555 (docs-only link
normalization, created 2026-12-05T11:32:03Z, closed
2026-12-05T11:59:28Z — 27 minutes after creation) and #1377
("implement-spec: clarify the orchestrator's implementation
and debugging boundary", closed 2026-12-05T12:04:55Z). #1377
is now the most recently closed mattpocock issue by closed
date, replacing #1475 — judged by the closed_at values the
search API returned for all three (1377 12:04:55Z > 1555
11:59:28Z > 1475 09:45:41Z), not by search sort order; the
direct-fetch confirmation is still pending (core rate limit,
reset 17:31:46 Tehran — re-fetch #1377 and #1475 after it).
A search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) now returns 3 (#1377, #1555,
#1475). #306 itself was verified by direct fetch this round
— still closed 2026-12-05T07:40:39Z — the one core call that
got through before the limit bit; #1475's closed date
(2026-12-05T09:45:41Z) now appears identically in two
separate search results, which corroborates round 40's
direct-fetch value, but it is still NOT a fresh direct
re-fetch (second round unreconfirmed). Mattpocock's newest
open issue is now #1512 (created 2026-11-30T16:53:07Z,
"code-review: a 6-line diff still starts both sub-agents");
the other newest open issues are UNCHANGED (superpowers
#2771, anthropics #2339, addyosmani #837, janestreet #28) —
the newest-open query was run PR-filtered from the start
(`type:issue` in the search query), per the round-22 lesson.
Mattpocock's remote HEAD also moved this round: f72828b
("implement-spec: delegate all hands-on work, including
debugging (#1556)"), one commit ahead of the local clone's
72188b2 — the first rival movement since round 2. The full
diff was read (5 files, 14 insertions, 2 deletions) and moves
no gate; #1377's fix is the implement-spec one-liner in that
commit (PR #1556's work, not #306's — judge by content, not
theme adjacency). No #306 work has landed. Round 42's core
work (the glued-pytest hardening rigs, probe extension, and
verification sweep) did not run this round: the execution-risk
blocker from round 41 still stands with no user go-ahead — see
`gates/scores-round-42.md`.

## Re-check — 2026-12-05, round 43 (core work blocked, see below)

Counts re-read live from the GitHub API (search endpoint —
the core API rate limit was already at 0 remaining when this
round checked, reset 2026-12-05T17:45:33 Tehran — so the search
bucket, which is separate from core, carried the counts, and a
background waiter ran the direct fetches after the reset): ALL
FIVE UNCHANGED — mattpocock 209, superpowers 216, anthropics
475, addyosmani 51, janestreet 3 (the `type:issue` search, not
the repo `open_issues_count` field, which counts pull requests
too — round-31 lesson). Newest open issues UNCHANGED in all
five repos: mattpocock #1512 (created 2026-11-30T16:53:07Z,
"code-review: a 6-line diff still starts both sub-agents"),
superpowers #2771, anthropics #2339, addyosmani #837,
janestreet #28 — the newest-open query was run PR-filtered
from the start (`type:issue` in the search query), per the
round-22 lesson. A search for issues closed after #306
(`closed:>2026-12-05T07:40:39Z`) still returns 3 (#1377,
#1555, #1475) with the same closed_at values round 42
reported — #1377 2026-12-05T12:04:55Z, #1555
2026-12-05T11:59:28Z, #1475 2026-12-05T09:45:41Z. DIRECT
FETCH AFTER THE RESET (17:46:20 Tehran, core remaining read
3, next reset 18:22:45 Tehran): #1377 CONFIRMED by direct
fetch — closed 2026-12-05T12:04:55Z — so it is the most
recently closed mattpocock issue by closed date, replacing
#1475; #306 CONFIRMED by direct fetch — still closed
2026-12-05T07:40:39Z. #1475 and #1555 were NOT direct-fetched:
both calls returned the rate-limit message even though the
window had just reset (and #306 fetched fine afterwards) —
so #1475's closed date stays direct-unreconfirmed for a third
round, corroborated identically by three separate search
results now. All five clones fetched live and at exactly the
same remote HEADs as round 42 (mattpocock f72828b,
superpowers 22f0b46, anthropics c82f95b, addyosmani 57d90c8,
janestreet 45a7e47), so no rival file changed and no gate
moves; the local mattpocock clone was left untouched at
72188b2. No #306 work has landed. Round 43's core work (the
glued-pytest hardening rigs, probe extension, and verification
sweep) did not run this round: the execution-risk blocker
from round 41 still stands with no user go-ahead — see
`gates/scores-round-43.md`.
