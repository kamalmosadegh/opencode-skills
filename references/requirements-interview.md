# Requirements interview

Use this guide for Step 2 of the skill.

## How to interview

- Ask one question at a time. Wait for the answer before asking the
  next one.
- Ask about the behavior, not the implementation. "What should happen
  when X?" beats "Should I use Y?".
- Offer options with your recommendation, and say why you recommend it.
- Keep going until you reach about 95% confidence: you could write the
  code without guessing.
- When no user is available, take the most conservative reading and
  record the assumption. Never guess silently.

## Questions worth asking

- What is the exact input, and what is the exact expected output?
- What happens at the edges: empty input, zero, negative, huge, missing?
- What is the error behavior: fail loudly, fall back, or ignore?
- What is out of scope for this change?
- How will we know it works: what test, what number, what observation?

## Record decisions as ADRs

Write one short Architecture Decision Record per decision, in the code
comment or the report.

```
Decision: <what was decided>
Question: <the ambiguity that forced it>
Options: <the readings considered>
Why: <the reason for this choice>
```

## Stop rule

If the requirement is still ambiguous after one round of questions, ask
again with narrower options. Do not proceed on an unstated assumption.
