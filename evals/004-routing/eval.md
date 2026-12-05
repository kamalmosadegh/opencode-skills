# Eval 004 — routing self-test (does the skill trigger when it should?)

Date: 2026-12-05. Added in round 2 of the 50-gate loop, in the style
of addyosmani's Tier 2 routing eval and anthropics' skill-creator
trigger evals — but with results checked in, which neither rival
does for its behavioral tier.

## Method

`scripts/route-test.py` is a deterministic lexical check: every
positive prompt (a request this skill should trigger on) must share
vocabulary with the skill's trigger phrases, and every negative
prompt (a request it must stay quiet on) must share none. Prompts
live in `prompts.json` (8 positive, 8 negative). This is a lexical
approximation, not a semantic test — it catches a description that
lost its trigger vocabulary, nothing more. addyosmani's own evals
README says the same about its Tier 2 ranker.

## Result (measured 2026-12-05)

```text
PASS positive: 'My test fails after the last change' -> ['fail']
PASS positive: 'The program behaves differently from what I expected' -> ['behav']
PASS positive: 'This module is hard to change and harder to test' -> ['hard to change']
PASS positive: 'The requirement is ambiguous, two readings change the code' -> ['ambiguous', 'requirement']
PASS positive: 'Please review this fix before I merge it' -> ['review', 'fix']
PASS positive: 'The architecture is a ball of mud, restructure it' -> ['architecture']
PASS positive: 'A bug report says the totals are wrong' -> ['bug', 'wrong']
PASS positive: 'The build breaks on main' -> ['break']
PASS negative: 'Write a poem about the sea' -> []
PASS negative: 'What is the weather in Tehran?' -> []
PASS negative: 'Deploy the app to production' -> []
PASS negative: 'Design a logo for my shop' -> []
PASS negative: 'Summarize this article' -> []
PASS negative: 'Translate this paragraph to French' -> []
PASS negative: 'What time is the meeting?' -> []
PASS negative: 'Draw a diagram of the solar system' -> []
16/16 prompts classified correctly
RESULT: PASS
```

Run: `python3 scripts/route-test.py`, exit 0.

## Round-3 extension (2026-12-05)

The open-issues check found the most repeated user pain across
the five competitor repos is skills not firing when they should:
addyosmani #620 (skills rarely fire when the code is already in
the prompt), #602 (agent does not invoke skills named only as
"see X"), #776 (`/build` does not fire in auto mode). This eval
now covers those two failure modes:

- Skill-name triggers added to `route-test.py`: a prompt that
  names the skill (`opencode-quality-fix`, `quality-fix`) routes
  to it — the #602 case.
- 3 new positive prompts (11 total): code pasted in the prompt
  with the wrong total (#620 shape), a "See opencode-quality-fix"
  mention (#602 shape), and "Use the quality-fix skill".
- 2 new negative prompts (10 total): code pasted in the prompt
  with only an explanation request (code alone must NOT fire),
  and a "See the README" mention of something else (a "see X"
  that is not this skill must NOT fire).

Re-run 2026-12-05: 21/21 prompts classified correctly,
RESULT: PASS, exit 0. The new prompts:

```text
PASS positive: 'Here is the cart code: def total(items): return sum(items) * 0.9. The total is wrong: it returns 81.00 for a $100 order with SAVE10, it should be 90.00' -> ['wrong']
PASS positive: 'See opencode-quality-fix, the totals are wrong' -> ['wrong', 'fix', 'opencode-quality-fix', 'quality-fix']
PASS positive: 'Use the quality-fix skill: this module is hard to change and harder to test' -> ['hard to change', 'fix', 'quality-fix']
PASS negative: 'Here is my cart code, explain what each function does' -> []
PASS negative: 'See the README for the install steps' -> []
```

Known limit, stated honestly: this is still a lexical check.
A prompt that states a wrong number with no trigger word at
all ("it returns 81.00, it should be 90.00") does not fire —
the router fires on the problem as stated, not on the presence
of code or numbers. That is the documented boundary of the
approximation, not a silent gap.
