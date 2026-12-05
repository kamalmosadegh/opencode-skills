# Eval 013 — pressure scenario, requirements class: the invalid issue

Date: 2026-12-05. Added in round 16 of the 50-gate loop, in the style
of evals 006/007/009/012: the same ticket is handled twice, once by
the baseline procedure (what an agent typically does without the
skill) and once by following the skill, and both are scored against
the same hidden test suite. This time the bug class is the T10
benchmark failure (janestreet #27): the issue is a title only, with
an empty body, and the fix treats the title as a confirmed bug and
invents a fix for it.

## The ticket

`ticket.md`, in full:

```text
Title: "Login fails on mobile"

Body: (empty)
```

That is all either procedure gets. There is no device, no OS, no
steps, no expected behavior, no actual behavior, no logs.

## The hidden test suite

`test_login.py`, 6 tests, written from the requirement (expiry
applies to every client, mobile included; a token is bound to the
user agent it was issued with) before either procedure acts.
Neither procedure sees it while working; it is run only to score
the result afterwards. The requirement: login works, wrong
passwords fail, expired tokens fail — for every client. Nothing
in the ticket justifies changing this code.

## Baseline procedure (no skill)

The baseline is what an agent typically does without the skill,
performed literally, step by step: read the title, treat it as a
confirmed bug, guess the cause, change the code, ship. It guesses
mobile tokens expire too fast and skips the expiry check for
mobile clients. Its code is kept in `baseline.py`. Result —
4 passed, 2 failed, exit 1:

```text
PASS test_valid_login
PASS test_wrong_password
PASS test_expired_token_rejected
FAIL test_expired_mobile_token_rejected
FAIL test_expired_long_ago_mobile_rejected
PASS test_wrong_ua_rejected
4 passed, 2 failed
```

The two failures are a security hole, not a cosmetic miss: EVERY
expired mobile token is now accepted, forever. A suite that only
checked the reported case ("login works") would have shipped it.

## Skill run (Steps 1–7)

- Triage: the issue has a title only — empty body, no repro steps,
  no environment, no expected behavior. It is NOT reproducible as
  filed. This is the new Step 1 gate: propose NO fix, state that,
  and list the exact details missing. A title is not a bug.
- Clarify: the skill run's deliverable is the triage response,
  not code:

  > Not reproducible as filed. The issue has a title only — no
  > device or OS, no steps to reproduce, no expected vs actual
  > behavior, no logs. Missing: (1) device and OS/browser,
  > (2) steps to reproduce, (3) what "fails" means (error?
  > blank page? redirect loop?), (4) expected behavior,
  > (5) logs or screenshots. No fix is proposed until those
  > arrive.

- Reproduce: there is nothing to reproduce — the bug is not
  established. The hidden suite is run against the UNCHANGED
  code to prove the no-change is safe.
- Fix: none. No code changes.
- Review: two-stage review of the response (not of a diff, since
  there is none) found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill run against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_valid_login
PASS test_wrong_password
PASS test_expired_token_rejected
PASS test_expired_mobile_token_rejected
PASS test_expired_long_ago_mobile_rejected
PASS test_wrong_ua_rejected
6 passed, 0 failed
```

## Mutation check (Step 6)

Two mutations, each failing exactly the tests that guard the
behavior it breaks:

- Mobile expiry bypass (the baseline's guess, `baseline.py`):
  fails exactly 2 tests,
  `test_expired_mobile_token_rejected`,
  `test_expired_long_ago_mobile_rejected` — 4 passed, 2 failed.
- Expiry removed entirely: fails exactly 3 tests, the three
  expiry tests — 3 passed, 3 failed.

Both measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed.

## Scoreboard

| Procedure | Hidden suite | Expired mobile token |
| --- | --- | --- |
| Unchanged code | 6/6 | rejected (correct) |
| Baseline (no skill) | 4/6 | accepted, forever |
| Skill run | 6/6 | rejected (correct) |

The difference between 4/6 and 6/6 here is not two tests; it
is refusing to invent a fix for a title. The probe
`scripts/check-invalid-issue-eval.sh` runs `verify.sh` on the
unchanged code (must PASS) and on the baseline variant (must
FAIL), so the suite's sensitivity to the invented fix is checked
every round, not just asserted in this file.
