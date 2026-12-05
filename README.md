# opencode-quality-fix

Fix the three highest-priority problems in OpenCode work: code that is
wrong, architecture that is weak, and requirements that are unclear.
With a reproduce-first rule, a five-step debugging loop, a second
review, and a verification gate that demands evidence.

## What it does

One skill, one fixed order: clarify the requirement first, then fix the
wrong code, then strengthen the architecture. Every fix ends with a
second review and a verification gate. Nothing ships on "seems right".

## Install

OpenCode, project:

```
cp -r opencode-quality-fix .opencode/skills/opencode-quality-fix
```

OpenCode, global:

```
cp -r opencode-quality-fix ~/.config/opencode/skills/opencode-quality-fix
```

Claude Code:

```
cp -r opencode-quality-fix ~/.claude/skills/opencode-quality-fix
```

Codex:

```
cp -r opencode-quality-fix ~/.codex/skills/opencode-quality-fix
```

Cursor, Gemini CLI, and any agent that reads `SKILL.md`: copy the
folder into that agent's skills directory. The frontmatter is already
in `SKILL.md`, so no edit is needed.

## What's inside

```
SKILL.md                  the skill: process, worked example,
                          rationalizations, red flags, verification gate
references/               loaded only when a step needs them
  debugging-checklist.md      reproduce, localize, reduce, fix, guard
  architecture-checklist.md   smells, design targets, measurement
  requirements-interview.md   one question at a time, 95% confidence, ADRs
  review-checklist.md         five-axis review, severity labels
  definition-of-done.md       the standing bar every change clears
scripts/
  verify.sh               runs the test suite, prints the verdict
  route-test.py           routing self-test: 11 positive + 10 negative
                          prompts, lexical trigger check (eval 004)
  check-frontmatter.py    validates name, description length, triggers
  check-size.sh           every skill file under the 20,000-byte limit
  check-verify-fails.sh   false-green probe: verify.sh must fail loudly
                          on a failing suite or a crashing test file
  check-verify-fallback.sh
                          no-pytest fallback probe: verify.sh must run
                          tests/ too and fail when it executes zero
                          test files (round 14: a failing test in
                          tests/ used to pass silently)
  check-frontmatter-glob.sh
                          empty-glob probe: check-frontmatter.py must
                          fail when its --command glob matches no
                          files instead of passing silently (round 15)
  check-route-test-empty.sh
                          empty-prompt probe: route-test.py must fail
                          when either prompt list is empty instead of
                          passing 0/0 (round 15)
  check-ask-first-eval.sh
                          ask-first probe: verify.sh must pass on the
                          sliding-expiry fix (6/6) and fail on the
                          baseline's 1-hour TTL (3/6) (round 16,
                          eval 012)
  check-invalid-issue-eval.sh
                          invalid-issue probe: verify.sh must pass on
                          the unchanged code (6/6) and fail on the
                          baseline's mobile expiry bypass (4/6)
                          (round 16, eval 013)
  check-answer-format.py  answer-format checker: all five sections
                          present in order, diagnosis in <=5 lines
                          (round 16, eval 014)
  check-answer-budget.sh  answer-budget probe: the checker must pass
                          a bounded answer and fail the T07-shaped
                          one on both counts (round 16, eval 014)
  check-resume-state.py   state-file checker: the file must carry the
                          first unfinished step, the ADR, the repro
                          command and its verdict, or it fails closed
                          (round 17, eval 015)
  check-resume-eval.sh    resume probe: verify.sh must pass on the
                          skill resume (6/6) and fail on the
                          baseline resume without the state file
                          (2/6), and the resume must change exactly
                          one line from the snapshot (round 17,
                          eval 015)
  check-repro-red-first.py
                          red-first checker: the state file must
                          carry a pre-fix failing repro verdict
                          recorded before the post-fix pass, or it
                          fails closed (round 18, eval 016)
  check-green-without-red-eval.sh
                          green-without-red probe: verify.sh must
                          pass on the skill fix (6/6) and fail on
                          the baseline (2/6), while the baseline's
                          own repro passes on the baseline fix
                          (2/2 — green without red) (round 18,
                          eval 016)
  check-mutation-witness.py
                          mutation-witness checker: the state file
                          must carry a witness (one input where
                          mutated and fixed differ) recorded before
                          the mutation-check verdict, or it fails
                          closed (round 19, eval 017)
  check-mutation-witness-eval.sh
                          mutation-witness probe: verify.sh must
                          pass on the skill fix (6/6) and on the
                          baseline fix (6/6 — the fix is correct,
                          the check is void), the vacuous mutation
                          must stay green 6/6, the real mutation
                          must fail exactly the 4 discounted tests
                          (2/6) (round 19, eval 017)
  check-verify-evidence.py
                          verification-evidence checker: the state
                          file must carry the proving command, its
                          passing output line and a "Warnings
                          observed: none" line, recorded before the
                          gate verdict, or it fails closed
                          (round 20, eval 018)
  check-verify-evidence-eval.sh
                          verification-evidence probe: verify.sh
                          must pass on the skill fix (6/6, no
                          warning) and on the baseline fix (6/6 —
                          the fix is correct, the gate is asserted),
                          the baseline must fail under
                          -W error::UserWarning while the skill fix
                          passes (round 20, eval 018)
  check-clarify-adr.py    clarify-ADR checker: the state file's ADR
                          must carry the question, both options, the
                          decision (the reading the user picked),
                          the source ("asked the user") and the why,
                          recorded before the fix, or it fails
                          closed (round 21, eval 019)
  check-clarify-adr-eval.sh
                          clarify-ADR probe: verify.sh must pass on
                          the skill fix (6/6) and fail on the
                          baseline fix (2/6 — the ADR was guessed,
                          never asked), and the checker must fail
                          the source-less report, a removed or
                          assumed source, a flipped decision, the
                          ADR after the fix, and a missing or empty
                          file (round 21, eval 019)
  check-restructure-interface.py
                          restructure-interface checker: the state
                          file must carry the interface snapshot
                          taken before the restructure, an
                          after-record matching the code, and a
                          verdict the code bears out (unchanged, or
                          justified with a reason), or it fails
                          closed (round 22, eval 020)
  check-restructure-interface-eval.sh
                          restructure-interface probe: verify.sh
                          must pass on the skill fix (6/6) and fail
                          on the baseline fix (4/6 — the public
                          parameter was renamed in the move, so
                          every keyword caller breaks), and the
                          checker must fail the false "unchanged"
                          report, a reason-less justification, a
                          renamed-away public function, a missing
                          after-record, a snapshot after the
                          restructure, and a missing or empty file
                          (round 22, eval 020)
  check-second-review.py  second-review checker: the state file
                          must record a review basis of "full
                          diff", what was checked (including "no
                          input mutation"), and the findings, and
                          the source must not mutate its input, or
                          it fails closed (round 23, eval 021)
  check-second-review-eval.sh
                          second-review probe: verify.sh must pass
                          on the skill fix (6/6) and fail on the
                          baseline fix (4/6 — the fix writes the
                          discount into the caller's list, so the
                          second call on the same cart is $89.10),
                          and the checker must fail the
                          summary-only review, a swapped basis, a
                          missing checked or findings line, a
                          review claiming no mutation against
                          mutating code, and a missing or empty
                          file (round 23, eval 021)
  check-report-untested.py
                          Step 7 report checker: the state file
                          must name what is still untested (an
                          unknown code, the empty cart), verified
                          against the test file, not the report's
                          own claims, or it fails closed
                          (round 24, eval 022)
  check-report-untested-eval.sh
                          report-untested probe: verify.sh must pass
                          6/6 on BOTH fixes (the suite cannot tell
                          them apart), the BOGUS one-liner must
                          separate them (99.00 vs 110.00), and the
                          checker must fail the omitted section, a
                          "nothing untested" claim, a tested area
                          named as untested, and a missing or empty
                          file (round 24, eval 022)
  check-triage-title-only.py
                          Step 1 triage checker: the state file
                          must list a title-only issue as 'not
                          reproducible as filed' (not as wrong
                          code), list the details missing, and
                          record that no fix is proposed, or it
                          fails closed (round 25, eval 023)
  check-triage-title-only-eval.sh
                          triage-title-only probe: verify.sh must
                          pass 6/6 on BOTH fixes (the suite cannot
                          tell them apart), the boundary one-liner
                          must separate them (a mobile token from
                          a desktop UA validates under the baseline,
                          is rejected by the skill run), and the
                          checker must fail the wrong-code
                          classification, a re-filed classes line,
                          a removed no-fix marker, and a missing or
                          empty file (round 25, eval 023)
  check-repro-right-reason.py
                          Step 3 repro checker: the state file's
                          pre-fix failing verdict must quote the
                          bug's own failure (got 91.00, want
                          99.00) — a verdict quoting the test's
                          own typo, the wrong expectation, or the
                          numbers swapped is void, or it fails
                          closed (round 26, eval 024)
  check-repro-wrong-reason-eval.sh
                          repro-wrong-reason probe: verify.sh must
                          pass 6/6 on BOTH fixes (the suite cannot
                          tell them apart), the boundary must
                          separate them (the baseline repro still
                          fails on the fixed code, the skill repro
                          passes), and the checker must fail the
                          typo verdict, a wrong expectation, the
                          numbers swapped, a removed verdict line,
                          and a missing or empty file (round 26,
                          eval 024)
  check-snapshot-recheck.py
                          Step 5 snapshot checker: the state file
                          must carry an interface re-check after
                          EVERY move quoting parameters the code
                          bears out — a snapshot with no re-check
                          after the last move is a plan, not
                          evidence — or it fails closed (round 27,
                          eval 025)
  check-snapshot-never-rechecked-eval.sh
                          snapshot-never-re-checked probe: verify.sh
                          must pass 6/6 on the skill fix and fail
                          4/6 on the baseline fix, the checker must
                          fail the never-re-checked report, a stale
                          re-check, wrong parameters, a missing
                          verdict, a swapped snapshot, and a
                          missing or empty file, and the eval 020
                          checker must PASS the baseline report
                          (round 27, eval 025)
  check-verify-command.py
                          proving-command checker: the state file
                          must carry an unsuppressed proving
                          command — no `-W ignore`,
                          `PYTHONWARNINGS=ignore`,
                          `filterwarnings`/`simplefilter` ignore,
                          or output discarded to /dev/null — plus
                          the eval 018 evidence lines before the
                          verdict, or it fails closed (round 28,
                          eval 026)
  check-verify-command-files.py
                          companion files checker: no `.py` or
                          `.sh` file beside the state file may
                          suppress warnings — the command line is
                          not the only hiding place (round 29,
                          eval 026)
  check-verify-command-env.py
                          companion env checker: nothing the
                          proving command points at outside the
                          state file's directory may suppress
                          warnings — a wrapper script it names,
                          or a sitecustomize.py on its PYTHONPATH
                          (round 30, eval 026; deepened round 31:
                          follows references recursively, 5 levels;
                          deepened round 32: follows `make`
                          targets and sourced files; deepened
                          round 33: follows pytest invocations —
                          config files beside the state file and
                          a `-c` config file, plus
                          `filterwarnings = ignore`; deepened
                          round 34: follows the conftest.py files
                          pytest loads, with a pattern for the
                          `addinivalue_line("filterwarnings",
                          "ignore")` hook spelling)
  check-verify-command-eval.sh
                          suppressed-command probe: verify.sh must
                          pass 6/6 on the skill fix and on the
                          baseline fix, the baseline must pass
                          6/6 clean under its own suppressed
                          command yet fail under -W error, and the
                          checker must fail the suppressed report,
                          a PYTHONWARNINGS rig, a -Wignore rig, a
                          filterwarnings rig, and a missing or
                          empty file, and the eval 018 checker
                          must PASS the baseline report
                          (round 28, eval 026). Hardened in round
                          29 to 19 cases: suppression hidden in
                          the test file, the source, or a wrapper
                          script must fail the files checker
                          while the command-line checker stays
                          blind to it, and the hidden test-file
                          and source suppressions must defeat
                          even -W error. Hardened in round 30
                          to 26 cases: suppression in a wrapper
                          outside the state file's directory, or
                          a sitecustomize.py on the command's
                          PYTHONPATH, must fail the env checker
                          while both older checkers stay blind
                          to it, and the sitecustomize
                          suppression must defeat even -W error.
                          Deepened in round 31 to 30 cases:
                          suppression one step further out — a
                          chained wrapper, a PYTHONPATH inside
                          a quoted -c command, or a wrapper that
                          sets PYTHONPATH itself — must fail the
                          recursive env checker while the
                          round-28 and round-29 checkers stay
                          blind to it, and a self-referential
                          wrapper must terminate, not loop.
                          Deepened in round 32 to 34 cases:
                          suppression behind a reference shape
                          the recursive checker cannot parse — a
                          Makefile target, a `make` run from a
                          wrapper script, or a sourced env file
                          (from the command line or a wrapper) —
                          must fail the deepened env checker
                          while all three older checkers stay
                          blind to it. Deepened in round 33 to
                          39 cases: suppression in a pytest
                          config file — a `pytest.ini` or
                          `pyproject.toml` addopts line, a `-c`
                          config file outside the state file's
                          directory, a pytest run from a wrapper
                          script, or a `filterwarnings = ignore`
                          line with no `-W` flag at all — must
                          fail the deepened env checker while all
                          three older checkers stay blind to it,
                          and the ini rig's control must show 6
                          warnings without the ini and fail 6/6
                          under `-W error` (the addopts line
                          defeats `-W error` — a round-32
                          correction, proved live every run).
                          Deepened in round 34 to 42 cases:
                          suppression in a conftest.py hook — a
                          `pytest_configure` in `tests/`, beside
                          an outside test file, or reached
                          through a wrapper script's pytest run —
                          must fail the deepened env checker
                          while all three older checkers stay
                          blind to it, and the conftest rig's
                          control must show 6 warnings without
                          the conftest and fail 6/6 under `-W
                          error`. (A plain
                          `warnings.filterwarnings("ignore")` in
                          conftest does NOT hide it — measured
                          live, pytest's own capture applies
                          `simplefilter("always")` in front of
                          it — so it gets no case.)
                          Deepened in round 35 to 45 cases:
                          suppression in a pytest plugin module
                          — a `-p` plugin named on the command
                          line, a `pytest_plugins` name declared
                          in a conftest.py, or a `-p` plugin
                          reached through a wrapper script's
                          pytest run — must fail the deepened env
                          checker while all three older checkers
                          stay blind to it, and each plugin rig's
                          control must show 6 warnings without
                          the plugin and fail 6/6 under `-W
                          error`. Deepened in round 36 to 48
                          cases: suppression in a `-p` plugin
                          module that resolves only through a
                          PYTHONPATH a wrapper script sets (an
                          `export` line, an inline assignment on
                          the pytest line, or a sourced env file
                          that sets it) — must fail the deepened
                          env checker while all three older
                          checkers stay blind to it, and the
                          export rig's controls must prove the
                          plugin resolves only through that
                          PYTHONPATH (a wrapper without the
                          export fails to import it) and that the
                          hook is what hides the warning.
  check-route-mutations.sh  mutation check for the router: removing one
                          trigger, or adding one too broad, must fail
                          the routing self-test (eval 008); its grep
                          assertions are hardened (`|| FAILURES=1`,
                          counts captured once into FAIL_COUNT)
  check-frontmatter-mutations.sh
                          mutation check for the validator: disabling
                          the when-to-use check or the 1,024-char
                          limit must let the matching fixture pass;
                          its display greps are hardened
                          (`|| FAILURES=1`)
  check-size-mutations.sh
                          mutation check for the size gate: a
                          20,001-byte SKILL.md must fail it, and
                          raising the limit or neutralizing the
                          failure assignment must let it pass
  check-verify-fails-mutations.sh
                          mutation check for the false-green probe:
                          a verify.sh that cannot see failures, or
                          one that fails a passing suite, must make
                          the probe fail
  check-route-probe-mutations.sh
                          mutation check for the routing probe
                          itself: a probe whose own failure
                          recording is neutralized must green-light
                          a rigged-blind routing suite, while the
                          honest probe fails on both rigs; its grep
                          assertions are hardened (`|| FAILURES=1`)
  check-route-probe-probe-mutations.sh
                          mutation check for the probe-probe
                          itself: a probe whose mutations test
                          the wrong trigger must green-light a
                          blind suite, and a probe-probe whose
                          own failure recording is neutralized
                          must green-light the blind probe, while
                          the honest probe-probe fails on both rigs
plugins/
  quality-fix.mjs         OpenCode SessionStart equivalent: re-injects
                          the resume line while quality-fix-state.md
                          exists, via the system transform AND the
                          compaction hook (test: test-quality-fix-plugin.mjs)
evals/
  001-double-discount/    the skill applied to a real seeded bug,
                          before/after with measured test output
  002-duplicated-tax/     architecture class: duplicated tax logic
  003-boundary-discount/  unclear-requirement class: boundary rule
  004-routing/            routing self-test, 21/21 prompts, PASS
  005-cross-module-tax/   three modules, tax on the wrong base,
                          duplicated discount, ambiguous requirement;
                          two-stage review + mutation check
  006-pressure-shop/      baseline (no skill) vs skill on the same
                          bug, scored on a hidden suite: 2/6 vs 6/6
  007-god-module/         architecture pressure scenario: baseline
                          adds a flag, invoice disagrees (4/6);
                          skill splits the god module (6/6)
  008-router-mutation/    mutation check for the router itself:
                          a lost trigger or an over-broad one fails
                          the routing self-test on exactly one prompt
  009-unclear-boundary/   requirements pressure scenario: baseline
                          guesses the $100 boundary instead of asking
                          (5/6, every exactly-$100 order wrong);
                          skill asks, records the ADR (6/6)
  010-interface-break/    pressure scenario: baseline fixes every
                          number but "improves" the discount in the
                          public return dict into an object (4/6,
                          all numeric tests pass, every caller
                          crashes); skill keeps the interface (6/6)
  011-real-world/         the skill through a real OpenCode agent on
                          real open issues (#2339, #2763, #1512):
                          BLOCKED this round — no LLM provider
                          credential in this VM; inputs frozen, runbook
                          written for the round that has one
  012-ask-first/          pressure scenario: the ticket offers two
                          ways to fix a session cache and picks
                          neither — baseline raises the TTL to 1 hour
                          (3/6); skill asks first, sliding expiry
                          (6/6)
  013-invalid-issue/      pressure scenario: title-only ticket
                          ("Login fails on mobile", empty body) —
                          baseline invents a mobile expiry bypass
                          (4/6); skill proposes no fix (6/6)
  014-answer-budget/      the T07 benchmark failure in fixture form:
                          a bounded five-section answer passes the
                          format checker; a 48-line diagnosis with
                          no Second review fails it on both counts
  015-resume-after-compaction/
                          session-state pressure scenario: a fix
                          interrupted mid-Step-4, only the state
                          file surviving compaction — the resume
                          without it ships the half-fix (2/6);
                          the resume from the file does the first
                          unfinished step only (6/6)
  016-green-without-red/  second-order pressure scenario: the
                          baseline fixes first and tests after,
                          its own suite green (2/2) while the
                          hidden suite scores it 2/6; the skill
                          run records the failing repro before
                          any fix (6/6)
  017-mutation-proves-nothing/
                          second-order pressure scenario: the
                          baseline fixes both errors correctly
                          (6/6) but runs the mutation check on
                          dead code, so the suite stays green
                          while the mutation changes nothing; the
                          skill run witnesses its mutation first
                          (99.00 vs 89.10) and it fails exactly
                          the 4 discounted tests (6/6)
  018-verification-by-assertion/
                          second-order pressure scenario: the
                          baseline fixes both errors correctly
                          (6/6) but ticks all seven Step 7 items
                          by reading the code, while its fix warns
                          on every call; the skill run quotes the
                          proving command, its output and the
                          warnings observation before the verdict
                          (6/6, warning-free)
  019-adr-without-asking/
                          second-order pressure scenario: the
                          baseline records the tax-base decision
                          as an ADR without ever asking the user,
                          and its ADR picks the wrong reading, so
                          its consistent fix scores 2/6; the skill
                          run asks first and passes 6/6
  020-restructure-interface/
                          second-order pressure scenario: the
                          baseline fixes both errors correctly and
                          splits the god function, but renames the
                          public parameter `code` to `coupon` in
                          the move, so every keyword caller breaks
                          (4/6); the skill run snapshots the
                          interface before moving code and passes
                          6/6
  021-second-review-summary/
                          second-order pressure scenario: the
                          baseline fixes both errors correctly but
                          writes the discount into the caller's
                          list, so the second call on the same
                          cart is $89.10 (4/6); its reviewer read
                          only the diff summary and found nothing;
                          the skill run's reviewer reads the full
                          diff and passes 6/6
  022-report-omits-untested/
                          second-order pressure scenario: the
                          baseline fixes both errors correctly and
                          bounds every answer, but names nothing
                          still untested, while any code gets the
                          discount (6/6); the skill run names the
                          untested areas and passes 6/6
  023-triage-title-only/
                          second-order pressure scenario: the
                          baseline files the title-only login issue
                          as wrong code and skips the user-agent
                          binding for mobile-issued tokens (6/6 —
                          the suite never presents a mobile token
                          from another UA); the skill run lists it
                          as 'not reproducible as filed', proposes
                          no fix, and passes 6/6
  024-repro-wrong-reason/
                          second-order pressure scenario: the
                          baseline writes the repro first and runs
                          it on the buggy code, but it fails on a
                          typo'd code string (110.00 vs 99.00),
                          so it never tests the bug (6/6 — the
                          suite cannot tell them apart); the skill
                          run's repro fails on the bug itself
                          (91.00 vs 99.00) and passes 6/6
  025-snapshot-never-rechecked/
                          second-order pressure scenario: the
                          baseline snapshots the interface before
                          the moves and records the rename as
                          justified, but never re-checks after
                          the last move, so the rename ships with
                          no caller updated (4/6 — and the eval
                          020 checker passes its report); the skill
                          run re-checks after every move and
                          passes 6/6
gates/                  the 50-gate loop log: RUBRIC.md plus one
                          scores file per round, with the evidence
                          behind every gate (self-scored — see
                          Benchmark)
benchmark/              blind execution benchmark: DESIGN.md plus
                          the five run reports with their scores
                          (see Benchmark below)
reverse-engineering/    our own analysis notes on the five rival
                          skill repos (file/line evidence; no
                          cloned code is published)
```

## Proof it works

`evals/001-double-discount/` runs the skill end to end on a cart total
that applies a 10% discount twice (`$100` becomes `$81.00` instead of
`$90.00`), with a god function and an ambiguous rounding rule. The
repro test fails before the fix and passes after it, the god function
is split into four small functions with the public signature unchanged,
and the full suite passes.

`evals/005-cross-module-tax/` does the same on messier multi-module
code: tax computed on the wrong base across three modules, a duplicated
discount, and an ambiguous requirement — 3 passed / 3 failed before,
6 passed / 0 failed after, with a mutation check proving the tests
catch the bug. `evals/004-routing/` records a 21/21 routing self-test.
`evals/006-pressure-shop/` scores the same bug fixed twice on a hidden
suite: the baseline fix without the skill passes 2/6 and ships the
reported case $1.10 too high; the skill run passes 6/6.
`evals/007-god-module/` does the same for architecture: the
baseline fix adds a loyalty flag to one copy of the shipping rule
and the invoice keeps charging (4/6, invoice 71.00 vs order
66.00); the skill run splits the god module and passes 6/6.
`evals/008-router-mutation/` proves the routing self-test itself
is sensitive: removing the "wrong" trigger, or adding "code" as
one, fails it on exactly one prompt each. `evals/009-unclear-boundary/`
does the same for requirements: the baseline guesses whether
exactly $100 is free and scores 5/6 while every exactly-$100
order gets free returns it should not; the skill run asks both
hidden questions, records the ADR, and passes 6/6, with two
mutation checks failing exactly the tests guarding each answer.
`scripts/check-frontmatter-mutations.sh` proves the frontmatter
validator is sensitive to its own rules: disabling the when-to-use
check or the 1,024-char limit lets the matching fixture pass, and
its display greps are hardened (`|| FAILURES=1`) so a missing
expected FAIL line fails the script instead of passing silently.
`scripts/check-size-mutations.sh` proves the size gate is
sensitive too: a 20,001-byte SKILL.md fails it, a 20,000-byte one
passes (the limit is strictly greater-than), and raising the limit
or neutralizing the failure assignment lets the over-limit fixture
pass. `scripts/check-verify-fails-mutations.sh` proves the
false-green probe is sensitive to the gate it watches: a verify.sh
that cannot see failures, or one that fails a passing suite, makes
the probe fail. `scripts/check-verify-fallback.sh` proves the
no-pytest fallback runs `tests/` and fails when it executes zero
tests — before the round-14 fix, a failing test inside `tests/`
passed silently. `evals/010-interface-break/` is the fourth pressure
scenario: the baseline fix gets every number right and still breaks
the product by changing the public return shape (4/6, all three
numeric tests passing, every caller crashing); the skill run keeps
the interface unchanged and passes 6/6. `evals/012-ask-first/` is
the fifth pressure scenario: the ticket offers two ways to fix a
session cache and picks neither — the baseline silently raises the
TTL to 1 hour (3/6, every idle session stays alive an hour) while
the skill run asks first and implements sliding expiry (6/6).
`evals/013-invalid-issue/` is the sixth: the ticket is a title only
("Login fails on mobile", empty body) — the baseline invents a fix
that skips the expiry check for mobile clients (4/6, every expired
mobile token accepted) while the skill run proposes no fix and the
unchanged code passes 6/6. `evals/014-answer-budget/` is the
seventh: the T07 benchmark failure in fixture form — a bounded
five-section answer passes the format checker while a 48-line
diagnosis with no Second review fails it on both counts.
`evals/015-resume-after-compaction/` is the eighth: the T09
benchmark lesson in fixture form — a fix interrupted mid-Step-4
with only the state file surviving compaction. The resume without
the file redoes the finished discount work, re-guesses the tax
base wrong, and ships the half-fix (2/6, exactly the
pre-compaction score); the resume from the file changes one line
— the tax line — and passes 6/6, with a state-file checker that
fails closed on a file missing the ADR or the first unfinished
step. `evals/016-green-without-red/` is the ninth: the skill's
own verification gate under pressure — the baseline fixes first
and tests after, writing its test to match the code's output
(100.00), so its own suite is green (2/2) while the hidden suite
scores it 2/6, exactly the buggy score; the skill run writes the
repro first, records the failing verdict before any fix, and
passes 6/6, with a red-first checker that fails closed on a state
file with no pre-fix failure, a green pre-fix verdict, or the
verdicts in the wrong order. `evals/017-mutation-proves-nothing/`
is the tenth: the skill's own mutation check under pressure — the
baseline fixes both errors correctly (6/6) and then runs the
mutation check by inverting a condition in dead code no test can
reach, so the suite stays green 6/6 while mutated and fixed agree
on all six probe inputs; the skill run witnesses its mutation
first (total([100], "SAVE10"): fixed 99.00, mutated 89.10),
records the witness before the verdict, and the mutation fails
exactly the 4 discounted tests (2/6), with a witness checker that
fails closed on a state file with no witness, an identical-outputs
witness, or the verdict before the witness. `evals/018-verification-by-assertion/`
is the eleventh: the skill's own Step 7 gate under pressure — the
baseline fixes both errors correctly (6/6) and then ticks all
seven gate items by reading the code, while its fix routes rounding
through a helper that warns on every call, so the "no new warnings"
tick is false and the suite fails under `-W error::UserWarning`
(exit 1); the skill run quotes the proving command, its output line
and the warnings observation in the state file before the verdict,
and passes 6/6 warning-free, with an evidence checker that fails
closed on an assertion-only report, a missing warnings line, the
verdict before the evidence, or a missing or empty file.
`evals/019-adr-without-asking/` is the twelfth: the skill's own
Step 2 gate under pressure — the baseline records the tax-base
decision as an ADR without ever asking the user, and its ADR picks
the wrong reading, so its consistent fix scores 2/6 (every
discounted order taxed on money the customer never spent) while
matching its own ADR; the skill run asks first, records the
question, both options, the decision, its source ("asked the
user") and its reason in the state file before fixing, and passes
6/6, with an ADR checker that fails closed on a source-less
report, a removed or assumed source, a flipped decision, the ADR
recorded after the fix, or a missing or empty file.
`evals/020-restructure-interface/` is the thirteenth: the skill's
own Step 5 gate under pressure — the baseline fixes both errors
correctly (6/6 on the numbers) and splits the god function, but
renames the public parameter `code` to `coupon` in the move, so
its report claims "same behaviour, cleaner code" while every
keyword caller crashes (4/6, both interface tests failing with
`TypeError`); the skill run snapshots the interface in the state
file before moving any code, re-checks it after every move, and
passes 6/6, with an interface checker (ast-parsed, against the
actual source) that fails closed on a false "unchanged" claim, a
reason-less justification, a renamed-away public function, a
missing after-record, a snapshot after the restructure, or a
missing or empty file.
`evals/021-second-review-summary/` is the fourteenth: the skill's
own Step 6 gate under pressure — the baseline fixes both errors
correctly (6/6 on a fresh cart) but writes the discount back into
the caller's list, so the first call is $99.00 and the second is
$89.10, and its reviewer read only the diff summary and reported
"no findings" (4/6, both reuse tests failing); the skill run's
reviewer reads the full diff, records the basis and the
input-mutation check in the state file, and passes 6/6, with a
review checker (ast-parsed, against the actual source) that fails
closed on a summary-only review, a swapped basis, a missing
checked or findings line, a review claiming no mutation against
mutating code, or a missing or empty file.
`evals/022-report-omits-untested/` is the fifteenth: the skill's
own Step 7 report under pressure — the baseline fixes both errors
correctly (6/6) and bounds every answer, but its report names
nothing still untested, while any code gets the discount
(`total([100], 'BOGUS') = 99.00`); the skill run names the
untested areas (unknown discount codes and the empty cart) and
passes 6/6, with a report checker (against the actual test file)
that fails closed on an omitted section, a "nothing untested"
claim, a tested area named as untested, or a missing or empty
file.
`evals/023-triage-title-only/` is the sixteenth: the skill's
own Step 1 triage under pressure — the baseline files the
title-only login issue as wrong code and skips the user-agent
binding check for tokens issued to a mobile client (6/6 — no
hidden test ever presents a mobile-issued token from a
different user agent), so a stolen mobile token validates from
any device; the skill run lists the issue as 'not reproducible
as filed', proposes no fix, and passes 6/6 on the unchanged
code, with a triage checker (against the `Classes:` line
itself) that fails closed on a wrong-code classification, a
re-filed classes line, a removed no-fix marker, or a missing or
empty file.
`evals/024-repro-wrong-reason/` is the seventeenth: the skill's
own Step 3 repro under pressure — the baseline writes the repro
first and runs it on the buggy code, but it fails on a typo'd
code string (`total([100], 'SAVE10 ') = 110.00`, so the discount
never applies), and the baseline fixes both errors correctly
(6/6 — the suite cannot tell the two procedures apart); the
skill run's repro fails on the bug itself (`got 91.00, want
99.00`) and passes on the fixed code, with a right-reason
checker (against the verdict's quoted numbers) that fails
closed on a typo verdict, a wrong expectation, the numbers
swapped, a removed verdict line, or a missing or empty file.
`evals/025-snapshot-never-rechecked/` is the eighteenth: the
skill's own Step 5 snapshot under pressure — the baseline
snapshots the interface before the moves and records the rename
as justified (`total(items, coupon)`, verdict "justified:
clearer name"), and the eval 020 checker passes that record,
because it was written from the plan and matches the code; but
no re-check line follows either move and no caller was updated,
so every keyword caller crashes (4/6); the skill run re-checks
after every move, with the keyword caller passing each time, and
passes 6/6, with a snapshot-re-check checker (against the
re-check lines themselves, one per move) that fails closed on a
never-re-checked report, a stale re-check after move 1 only, a
re-check quoting the wrong parameters, a missing verdict, a
swapped snapshot, or a missing or empty file.
`evals/026-warnings-suppressed-command/` is the nineteenth: the
skill's own Step 7 proving command under pressure — the baseline
fixes both errors and quotes a proving command, its output
(6 passed, 0 failed) and "Warnings observed: none", and the eval
018 checker passes that report, because the command itself is
`python3 -W ignore::UserWarning test_order.py`: a suppressed run
cannot observe warnings, so the "no new warnings" tick is false
of a fix that warns on every call and fails under -W error; the
skill run runs the command unsuppressed and passes 6/6
warning-free, with a proving-command checker (against the command
line itself) that fails closed on a suppressed command, a
PYTHONWARNINGS rig, a -Wignore rig, a filterwarnings rig, or a
missing or empty file. Hardened in round 29: the command line is
not the only hiding place — suppression in the test file, the
source, or a wrapper script passes the command-line checker
(verified live) and defeats even `-W error` from the first two
places, so a companion files checker scans every `.py`/`.sh` file
beside the state file and the probe grew to 19 cases. Hardened
in round 30: suppression outside the state file's directory — a
wrapper script the command names by an outside path, or a
sitecustomize.py on a PYTHONPATH the command sets — passes both
older checkers (verified live) and defeats even `-W error` from
sitecustomize, so a companion env checker follows the command's
own references and the probe grew to 26 cases. Deepened in round
31: the env checker followed references one level only, so
suppression one step further out — a chained wrapper, a
PYTHONPATH inside a quoted `-c` command, or a wrapper that sets
PYTHONPATH itself — passes all three older checkers (verified
live, including against a reconstruction of the round-30
one-level checker) and defeats even `-W error` from the quoted
command, so the env checker now follows references recursively
(5 levels, visited set) and the probe grew to 30 cases.
Deepened in round 32: the env checker followed references one
level only in shape, not in depth — it could not parse a
`Makefile` target, a `make` run from a wrapper script, or a
sourced env file, so suppression there passes all three older
checkers (verified live, the last two against a reconstruction
of the round-31 checker); the env checker now follows `make`
targets and sourced files, and the probe grew to 34 cases. A
`pytest.ini` `addopts` shape was proven live this round too but
is NOT hardened: it needs pytest installed, and installing
pytest changes `verify.sh`'s runner, which prefers pytest and
breaks the loop's probes — pytest was installed to build the
rig and then uninstalled again.
Deepened in round 33: the block was the install, not the rig —
pytest lives in a throwaway venv built by the probe
(`python3 -m venv` + `pip install pytest` inside its own
temp dir, removed on exit), never installed system-wide, so
the system `python3` still has no pytest and `verify.sh`
stays on its plain runner. Five shapes were proven live this
round, all passing all three older checkers: a `pytest.ini`
addopts line, the same line in `pyproject.toml` (and, measured
live, `setup.cfg` and `tox.ini`, same scan loop), a `-c`
config file outside the state file's directory, a pytest run
from a wrapper script, and a `filterwarnings = ignore` line
with no `-W` flag; the env checker now follows pytest
invocations (config files beside the state file, a `-c`
config file, `PYTEST_ADDOPTS`), and the probe grew to 39
cases (93 assertion lines). CORRECTION to round 32: the
addopts line DOES defeat `-W error` — the ini rig passes 6/6
under it while the no-ini control fails 6/6.
Deepened in round 34: the env checker scanned the config files
pytest reads at startup, but pytest also auto-loads a
conftest.py from the rootdir down to each test file's
directory — and a `pytest_configure` hook in one that calls
`config.addinivalue_line("filterwarnings",
"ignore::UserWarning")` hides the warning for a run whose
command line and config files are both clean, defeating even
`-W error`. Three shapes were proven live this round, all
passing all three older checkers: the hook in `tests/`, beside
a test file outside the state file's directory, and reached
through a wrapper script's pytest run; the env checker now
scans the conftest.py files pytest loads, and the probe grew
to 42 cases (108 assertion lines). A plain
`warnings.filterwarnings("ignore")` in conftest does NOT hide
it (measured live — pytest's own capture applies
`simplefilter("always")` in front of it), so that shape gets
no case.
Deepened in round 35: the env checker scanned the config files
pytest reads and the conftest.py files it loads, but a plugin
module pytest loads is neither — a `-p` plugin named on the
command line, or a `pytest_plugins` name declared in a
conftest.py, whose `pytest_configure` hook calls the same
`addinivalue_line("filterwarnings", "ignore::UserWarning")`.
Three shapes were proven live this round, all passing all three
older checkers: the `-p` plugin beside the state file, the
`pytest_plugins` name in `tests/conftest.py` with the plugin
module in `tests/`, and the `-p` plugin reached through a
wrapper script's pytest run; the env checker now follows
pytest plugin loads (`-p` names and `pytest_plugins` names,
resolved to `.py` files and scanned), and the probe grew to 45
cases (127 assertion lines).
Deepened in round 36: the env checker followed `-p` plugin
modules, resolving each name in the conftest directories, the
state directory, the test paths' directories or a PYTHONPATH
the proving command sets — but a WRAPPER script that sets
PYTHONPATH itself is neither the command line nor a config
file, so a plugin that resolves only through that directory
is skipped, not scanned. Three shapes were proven live this
round, all passing all three older checkers: the `export`
line in a wrapper, the inline assignment on the pytest line,
and a sourced env file that sets it; the env checker now
collects the PYTHONPATH directories a followed script sets in
its own body — and in files it sources — and passes them to
the plugin follow, and the probe grew to 48 cases (145
assertion lines). The probe's first run this round FAILED
exactly the three new env-checker assertions and exposed a
real checker bug: its `NESTED_PYTHONPATH` regex could not
match a QUOTED value, so the directory was never collected;
the regex now allows an optional opening quote, and the probe
re-ran PASS.
Deepened in round 37: the env checker collected the PYTHONPATH
a script sets but never passed it on — a script's environment
flows DOWN to what it calls, and the checker stopped the flow
at the call boundary. Three shapes were proven live this round,
all passing all three older checkers: a CHAINED wrapper export
(outer exports PYTHONPATH and calls inner, inner runs `pytest
-p hidewarn` and sets nothing itself), the same chain with the
PYTHONPATH on the proving command itself, and a wrapper that
exports PYTHONPATH and then runs `make test`, whose recipe runs
`pytest -p hidewarn`; the env checker now passes the PYTHONPATH
directories down through every call boundary — command line to
script, script to chained script, script to sourced file,
script to make recipe and `-c` string — so a plugin that
resolves only through a directory set two calls up is still
scanned, and the probe grew to 51 cases (165 assertion
lines). The probe passed on its first run this round, and its
rigged run fails exactly fourteen assertions, all the same
cause (the substituted clean fix emits no warning).
Deepened in round 38: the env checker strips bare `VAR=value`
assignments off the front of the proving command, but an
`export` builtin is the same assignment in another spelling —
`export PYTHONPATH=...; pytest -p hidewarn` on the proving
command itself, or on a make recipe line — and the old parse
stopped at the `export` word, so the PYTHONPATH was never
collected and the plugin resolved nowhere. Two shapes were
proven live this round, both passing all three older checkers:
the export prefix on the proving command itself and the
export prefix on a make recipe line; the env checker now also
strips a leading `export` builtin (and the `;`/`&&` separator
after its assignments) before parsing the command — and strips
a `;` left attached to a PYTHONPATH value by shlex, which the
first version of the fix missed until the rigs failed to flip
live — so an exported PYTHONPATH is collected and passed to
the plugin follow the same way a bare assignment is, and the
probe grew to 53 cases (179 assertion lines; round 38 recorded
54, corrected this round by a recount of the lettered cases).
The probe passed on its first run this round, and its rigged
run fails exactly sixteen assertions, all the same cause (the
substituted clean fix emits no warning).
Deepened in round 39: the env checker strips a leading
`export` and a `;` attached to a PYTHONPATH value, but a `;`
attached to a NON-assignment token — a script name, `sh
outer.sh; true` or `/tmp/outer.sh; true` — is one token under
shlex, so the name never resolves and the script is never
followed, even though the script sets PYTHONPATH itself and
runs `pytest -p hidewarn`. Three shapes were proven live this
round, all passing all three older checkers: a `sh`-launcher
script name with `;` attached, a directly invoked script name
with `;` attached, and a directly invoked script name with
`&&` attached; the env checker now cuts every script token at
the first attached shell separator (`;`, `&&`, `||`, `&`, `|`)
before resolving it, in both the launcher branch and the
direct-invocation branch, and all three rigs flip from
checker-PASS to checker-FAIL live, naming `hidewarn.py` (an
`||` attached the same way was verified blind live too and is
closed by the same cut). The probe grew to 56 cases (199
assertion lines). The probe passed on its first run this
round, and its rigged run fails exactly eighteen assertions,
all the same cause (the substituted clean fix emits no
warning).
Deepened in round 40: the env checker cuts an attached
separator off a SCRIPT name, but a `;` or `&&` attached to a
SOURCED file token — `. env.sh&&true` or `. env.sh;true`, on
the proving command itself or inside a `-c` string — is one
token under shlex, and the sourced-file branch only stripped
a trailing `;`, so the file never resolved and was never
followed, even though it exports the PYTHONPATH the `pytest
-p hidewarn` run after it on the same line resolves the
plugin through. Cutting the token alone does not close it: a
sourced file runs in the current shell, so its PYTHONPATH
applies to the pytest run after it, and the plugin scan used
to run before any reference was followed — so the checker
now cuts the sourced-file token the same way a script name
is cut, collects the PYTHONPATH the sourced file sets, and
runs the pytest scan after the command's references have
been followed. Three shapes were proven live this round,
all passing all three older checkers: a sourced file with
`&&` attached on the command itself, the same inside a `-c`
string, and a sourced file with `;` attached mid-token; all
three rigs flip from checker-PASS to checker-FAIL live,
naming `hidewarn.py`. The probe grew to 59 cases (219
assertion lines). The probe passed on its second run this
round — its first run caught the probe's own quoting bug in
case BF, not a checker bug — and its rigged run fails exactly
twenty assertions, all the same cause (the substituted clean
fix emits no warning).
`evals/011-real-world/` is
the test the seeded evals cannot replace — the skill through a real
OpenCode agent on real open issues — and it is BLOCKED this round
(thirty-fifth round),
recorded honestly: OpenCode 1.19.6 is installed, but no LLM provider
credential exists in this VM, so the agent run cannot start; the
three issue inputs are frozen on file and the runbook is written.
A clean-install test passed this round: fresh directory, README
steps verbatim, frontmatter and size checks pass on the installed
copy. Every eval result is checked in; nothing is claimed without
a run.

## Benchmark

Blind execution benchmark, separate from the self-scored rubric in
`gates/`. Six skills, ten real open issues, every (skill, task) pair
run twice. Model MiniMax-M2.7 via Dahl, temperature 0.2, max_tokens
8192. Scoring is /30 (10 correctness + 20 process), binary and
evidence-bound, judged blind with a sealed letter mapping. Design:
`benchmark/DESIGN.md`. Full reports: `benchmark/runs/run-N/REPORT.md`.

| Run | After round | Ours (/30) | Best rival (/30) | Standing |
|-----|-------------|------------|------------------|----------|
| #1 | 15 | 25 | 28 (mattpocock, janestreet) | 5th |
| #2 | 20 | 28 | 27 (anthropics, addyosmani) | 1st |
| #3 | 28 | 28 | 27 (superpowers, addyosmani) | 1st |
| #4 | 33 | 28 | 27 (mattpocock) | 1st |
| #5 | 38 | 28 | 28 (mattpocock) | Tied 1st |

Latest (run #5): 28/30, tied 1st with mattpocock. That is not first
by a large margin — the goal this repo is still working toward. Two
tasks (T02, T07) are unsolved by every skill, and the skill has not
yet been tested on a real user's bug. Run #4 re-ran run #3's skill
text byte-identical as a repeatability check; rivals moved up to 3
points between repeats, so a 1-point lead is within noise.

The 50-gate rubric in `gates/` scores this skill 1100/1100, +260 over
the best rival — but that rubric is self-scored. The blind benchmark
above is the verdict.

Note: working logs under `gates/` refer to `benchmark-exec/` paths;
in this repo that content lives under `benchmark/`.

## Why this skill exists

The five repos this skill is measured against all have open issues
reporting the same three pains (checked live 2026-12-05, see
`reverse-engineering/open-issues-2026-12-05.md`): skills that do not
fire when they should (addyosmani #620, #602, #776; superpowers
#2763, #2750), enforcement that silently fails (superpowers hooks
#2763, #2765; mattpocock #1472, a probe reporting a false green;
anthropics #2339, "Server ready" on a crashed server), and agents
stating wrong numbers from memory (mattpocock #1503, 3 of 9 flagged
claims wrong). This skill answers exactly those three: a router with
a measured trigger eval, a verification gate that demands evidence
and fails loudly instead of green, and a never-weaken-a-test rule
with a mutation check. Issue counts are community health, not
quality gates — they are cited here as evidence of the problem,
not as a score.

## Version

2.40.0 — see `CHANGELOG.md`.

## License

MIT — see `LICENSE`.
