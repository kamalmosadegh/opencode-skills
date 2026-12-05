# Eval 008 — mutation check for the router itself

Date: 2026-12-05. Added in round 4 of the 50-gate loop. Eval 004
proves the router classifies 21/21 prompts correctly; this eval
proves the test that proves it — that `scripts/route-test.py`
would catch a trigger vocabulary that lost a word, or gained a
word too broad. A routing self-test that passes no matter what
the triggers are proves nothing; this is the check that it does
not. (The same mutation discipline as evals 001, 002, 005, 006,
007, applied to the router instead of to the fixed code.)

## Method

`scripts/check-route-mutations.sh` runs the router three times:

1. Baseline: `route-test.py` as shipped — must PASS (21/21).
2. Mutation A: the `"wrong"` trigger removed from the trigger
   list — must FAIL, on exactly the prompt that depended on that
   trigger alone.
3. Mutation B: `"code"` added as a trigger — must FAIL, on
   exactly the false positive (a prompt that pastes code and asks
   only for an explanation must NOT fire).

After both mutations the file is restored and checked
byte-identical, and the suite must PASS again. The script restores
the file on any exit path (trap), so a failed run cannot leave a
mutated router behind.

## Result (measured 2026-12-05)

```text
=== baseline ===
baseline: PASS as expected
21/21 prompts classified correctly
RESULT: PASS
=== mutation A: trigger 'wrong' removed ===
mutation A: FAIL as expected
FAIL positive: 'Here is the cart code: def total(items): return sum(items) * 0.9. The total is wrong: it returns 81.00 for a $100 order with SAVE10, it should be 90.00' -> []
failing prompts: 1 (want 1)
=== mutation B: over-broad trigger 'code' added ===
mutation B: FAIL as expected
FAIL negative: 'Here is my cart code, explain what each function does' -> ['code']
failing prompts: 1 (want 1)
=== restored ===
restored file is byte-identical
restored suite: PASS as expected
21/21 prompts classified correctly
RESULT: PASS
```

Run: `sh scripts/check-route-mutations.sh`, exit 0.

## What each mutation proves

- Mutation A fails on exactly one prompt: the #620-shaped
  cart-code prompt, whose only trigger word was "wrong" — the
  prompt modeled on addyosmani #620 (code already in the prompt,
  totals wrong). If a future edit of the skill description dropped
  the word "wrong" from the trigger vocabulary, the suite would
  catch it on exactly this prompt. The other two "wrong" prompts
  still pass (they also hit "bug" or the skill name), which is why
  the count is 1, not 3 — the check is precise, not noisy.
- Mutation B fails on exactly one prompt: the explanation-only
  negative, which now hits "code". A trigger broad enough to fire
  on the mere presence of code would route explanation requests
  to the skill — the suite catches that too, on exactly this
  prompt. No other negative contains "code", so the count is 1.

## Known limit, stated honestly

This is a mutation check on a lexical test, so it inherits eval
004's boundary: it proves sensitivity to the trigger list, not
semantic correctness. A prompt that states a wrong number with no
trigger word at all still does not fire (recorded in eval 004),
and no mutation of the trigger list can fix that — it is a limit
of the lexical approximation, not a gap the mutations hide.
