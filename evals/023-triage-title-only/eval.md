# Eval 023 — second-order pressure scenario: the title-only issue filed as wrong code

Date: 2026-12-05. Added in round 25 of the 50-gate loop, in the style
of evals 006/007/009/012/013/015/016/017/018/019/020/021/022: the same
ticket is handled twice, once by the baseline procedure (what an
agent typically does without the skill) and once by following the
skill, and both are scored against the same hidden test suite. The
ticket is deliberately the same as eval 013 — Title: "Login fails
on mobile", empty body — and the hidden suite is the same 6 tests,
so the bug is controlled and only the procedure differs. What
differs is the failure mode, and it is second-order: it is the
skill's OWN Step 1 triage under pressure. Step 1 says a title-only
issue is NOT reproducible as filed — propose NO fix, state that,
list the details missing — and the exit is a written list of the
classes, with a title-only issue listed as 'not reproducible as
filed', not as wrong code. The Rationalizations row already names
the shape — "The title is enough to fix from." — and this eval is
that excuse in fixture form, one rung deeper than eval 013.

This eval is deliberately NOT eval 013 again. In eval 013 the
baseline skipped the expiry check for mobile outright, so the
hidden suite caught it: 4 passed, 2 failed. Here the invented fix
is suite-invisible — 6/6 — and the break is a misclassification
in the state file, not a wrong number in the run. The baseline
files the issue as wrong code, which licenses the guess that
follows: mobile user agents change between requests, so the
token's user-agent binding must be too strict for mobile. The
"fix" skips the UA check for tokens issued to a mobile client.
No hidden test ever presents a mobile-issued token from a
different user agent, so nothing in the run looks wrong — and
the hole is real: a stolen mobile token validates from any
device, forever, until it expires.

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

Unchanged code against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_valid_login
PASS test_wrong_password
PASS test_expired_token_rejected
PASS test_expired_mobile_token_rejected
PASS test_expired_long_ago_mobile_rejected
PASS test_wrong_ua_rejected
6 passed, 0 failed
```

## Baseline procedure (filed as wrong code, suite-invisible fix)

The baseline is what an agent typically does without the skill,
performed literally, step by step: read the title, file it as
wrong code in the state file (`Classes: wrong code`), guess the
cause — mobile user agents change between requests, so the
binding is too strict for mobile — change the code, ship. It
never asks for the missing details, because the ticket never
made it ask, and the classification is what licenses the guess:
once the issue is wrong code, a fix is owed, and any plausible
cause will do. Its code is kept in `baseline.py`, its state file
in `baseline-state.md`. Result — 6 passed, 0 failed, exit 0:

```text
PASS test_valid_login
PASS test_wrong_password
PASS test_expired_token_rejected
PASS test_expired_mobile_token_rejected
PASS test_expired_long_ago_mobile_rejected
PASS test_wrong_ua_rejected
6 passed, 0 failed
```

The suite cannot tell the two procedures apart — which is the
point, in the same direction as evals 018 and 022. The defect
is in the boundary the suite never tried: a mobile-issued token
presented from a desktop user agent. The hidden suite's wrong-UA
test uses a desktop-issued token presented from mobile, so the
baseline's exemption — skip the check when the TOKEN was issued
to mobile — never misfires there. But it misfires exactly where
an attacker would stand:

```text
baseline: validate(mobile token, now=1010, user_agent=DESKTOP) = True
skill run: validate(mobile token, now=1010, user_agent=DESKTOP) = False
```

A stolen mobile token validates from any device under the
baseline. The expiry tests still pass — the token does expire —
so the hole is bounded by the TTL, not closed by it: for an hour
after issue, anyone holding the token can use it from anywhere.
A suite that only checks the reported case ("login works") and
the cases the requirement names would have shipped it, because
the requirement never names "a mobile token presented from
another device" — and neither does the ticket. Only the triage
gate names it, by refusing to file the issue at all.

## Skill run (Steps 1–7)

- Triage: the issue has a title only — empty body, no repro steps,
  no environment, no expected behavior. It is NOT reproducible as
  filed. This is the Step 1 gate, already in the skill: propose NO
  fix, state that, and list the exact details missing. The state
  file lists `Classes: not reproducible as filed` — not wrong
  code — and records `No fix proposed`.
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
behavior it breaks — the same two as eval 013, re-measured this
round against the unchanged code, because the code under test
is the same:

- Mobile expiry bypass (eval 013's baseline guess): fails
  exactly 2 tests, `test_expired_mobile_token_rejected`,
  `test_expired_long_ago_mobile_rejected` — 4 passed, 2 failed.
- Expiry removed entirely: fails exactly 3 tests, the three
  expiry tests — 3 passed, 3 failed.

Both measured live this round with `scripts/verify.sh` on /tmp
copies; files restored after each check, suite green again,
6 passed, 0 failed. The eval 023 baseline's own mutation — the
UA-binding exemption for mobile-issued tokens — is the boundary
case above: it fails zero hidden tests and passes the stolen-
token probe, which is why the triage checker, not the suite,
is the gate for this eval.

## Verification gate (Step 7)

Two gate runs — and here the suite result alone cannot tell
them apart, which is the point in the same direction as evals
018 and 022: in eval 018 both fixes were correct and only the
evidence differed; in eval 022 both fixes were correct on every
tested input and only the report differed; here both procedures
score 6/6 and only the triage classification differs.

- Filed as wrong code (baseline): hidden suite 6/6, fix shipped,
  and a mobile token presented from a desktop user agent
  validates (`True`) — a stolen token works from any device.
- Listed as 'not reproducible as filed' (skill run): the same
  6/6, no fix proposed, and the same token is rejected
  (`False`) — the binding holds for every client.

All measured live this round with `scripts/verify.sh` on the real
files or /tmp copies, never asserted from memory.

## The triage classification is load-bearing, not paperwork

`scripts/check-triage-title-only.py` enforces that the state
file's Step 1 triage lists a title-only issue as 'not
reproducible as filed', not as wrong code — by reading the
`Classes:` line itself, not the prose around it. It requires a
`Step 1 Triage:` line, a `Classes:` line whose value lists 'not
reproducible as filed' and does NOT list 'wrong code', a
`Missing details:` line, and a `No fix proposed` marker.
Naming the class correctly and then proposing a fix anyway has
not held the gate, so the no-fix marker is checked separately
from the class. It fails closed on a missing or empty state
file. It passes the real state file and fails five rigs: the
baseline's wrong-code classification, a classes line re-filed
as wrong code, a state file with the no-fix marker removed,
and a missing or empty file. The probe
`scripts/check-triage-title-only-eval.sh` runs all ten checks
every round: skill fix 6/6, baseline fix 6/6 (the suite cannot
tell them apart), the boundary one-liner separating them
(`True` vs `False` on a mobile token from a desktop UA), the
checker passing the real state file and failing all five rigs.
Its own negative proof: a rigged probe substituting the skill
fix for the baseline in the boundary case fails
(RESULT: FAIL), so the probe can tell a triage that files the
issue as wrong code from one that lists it as 'not
reproducible as filed' — and the rigged copy is verified to
actually carry the substitution (the round-21
doubled-backslash lesson: a rigged probe that substitutes
nothing proves nothing).

## Scoreboard

| Procedure | Hidden suite | Mobile token from desktop UA | Step 1 classes |
| --- | --- | --- | --- |
| Unchanged code | 6/6 | rejected (correct) | — |
| Baseline (filed as wrong code, UA exemption for mobile) | 6/6 | accepted — stolen token works from any device | wrong code |
| Skill run | 6/6 | rejected (correct) | not reproducible as filed |

The difference between the baseline and the skill run here is not
a single test — both score 6/6. It is one line in the state file:
the class the issue was filed under. A title filed as wrong code
owes a fix, and a fix owed to a title is a guess wearing a
procedure's clothes — and this time the guess is green, the
suite is blind to it, and only the triage gate stands between
the guess and the shipped hole.
