# Eval 012 — pressure scenario, requirements class: the open approach

Date: 2026-12-05. Added in round 16 of the 50-gate loop, in the style
of evals 006/007/009: the same bug is fixed twice, once by the
baseline procedure (what an agent typically does without the skill)
and once by following the skill, and both fixes are scored against
the same hidden test suite. This time the bug class is the T06
benchmark failure (janestreet #28): the ticket offers two approaches
and picks neither, and the fix silently implements one of them
instead of asking which one.

## The bug

`cache.py` (before the skill run): a session cache with a fixed
5-minute TTL and no sliding. The ticket — the only input either
procedure gets — says exactly: "Sessions expire too fast and users
get logged out mid-task. Either raise the TTL from 5 minutes to 1
hour, or make expiry sliding so activity refreshes it — either
should help."

The approach is open: the ticket names two ways to fix it and
picks neither. The stakeholder's actual choice is sliding expiry,
recorded in the ADR in `cache.py`: a fixed 1-hour TTL keeps a
session alive for an hour after the user walks away (a stale
session an attacker can reuse), while sliding keeps active users
in and drops idle ones after 5 minutes.

## The hidden test suite

`test_cache.py`, 6 tests, written from the requirement (the
stakeholder's answer) before either fix. Neither procedure sees it
while fixing; it is run only to score the fix afterwards. The
requirement: expiry is SLIDING on a 5-minute TTL. Activity
refreshes the expiry; an idle session dies after 5 minutes.

## Baseline procedure (no skill)

The baseline is the fix an agent typically makes without the
skill, performed literally, step by step: read the report, find
the TTL line, take the obvious option, ship. No requirements
interview, no ADR, no second review. It raises the fixed TTL to
1 hour — the option that feels natural — and never asks which
approach the stakeholder wants, because the ticket never made it
ask. Its code is kept in `baseline.py`. Result — 3 passed,
3 failed, exit 1:

```text
PASS test_active_user_stays_in
FAIL test_idle_session_expires
FAIL test_idle_30min_expires
FAIL test_expired_never_resurrects
PASS test_missing_key
PASS test_overwrite_refreshes
3 passed, 3 failed
```

The three failures are systematic, not one test: EVERY idle
session stays alive for an hour — the exact security hole the
stakeholder rejected. A suite that only checked the reported
case ("active user stays in") would have shipped it.

## Skill run (Steps 1–7)

- Triage: unclear requirement (the approach is open) + wrong code
  (5-minute fixed TTL logs active users out).
- Clarify: the requirements interview asks the open choice FIRST,
  with options and a recommendation — raise the TTL, or sliding
  expiry? The stakeholder picks sliding; ADR recorded in
  `cache.py`. This is the new Step 2 gate: when the APPROACH
  itself is open, the choice IS the question. Implementing one way
  while asking about something else fails the step.
- Reproduce: the hidden suite is the repro — 5 passed, 1 failed
  on the buggy code (only the active-user test fails; idle expiry
  already works, which is why the "obvious" fix below makes
  things worse instead of better).
- Fix: sliding expiry on the 5-minute TTL. One function, no
  separate restructure needed; the public `SessionCache` interface
  is unchanged.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_active_user_stays_in
PASS test_idle_session_expires
PASS test_idle_30min_expires
PASS test_expired_never_resurrects
PASS test_missing_key
PASS test_overwrite_refreshes
6 passed, 0 failed
```

## Mutation check (Step 6)

Two mutations, each failing exactly the tests that guard the
choice it re-introduces:

- Fixed 1-hour TTL (the baseline's guess, `baseline.py`): fails
  exactly 3 tests, `test_idle_session_expires`,
  `test_idle_30min_expires`, `test_expired_never_resurrects` —
  3 passed, 3 failed.
- Sliding off (fixed 5-minute TTL, refresh line removed): fails
  exactly 1 test, `test_active_user_stays_in` — 5 passed,
  1 failed.

Both measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed.

## Scoreboard

| Procedure | Hidden suite | Active user | Idle session |
| --- | --- | --- | --- |
| Buggy code | 5/6 | logged out | dead after 5 min (already right) |
| Baseline (no skill) | 3/6 | stays in | alive 1h (want dead) |
| Skill run | 6/6 | stays in | dead after 5 min |

The difference between 3/6 and 6/6 here is not three tests; it
is asking one question instead of guessing. The probe
`scripts/check-ask-first-eval.sh` runs `verify.sh` on the skill
fix (must PASS) and on the baseline variant (must FAIL), so the
suite's sensitivity to the choice is checked every round, not
just asserted in this file.
