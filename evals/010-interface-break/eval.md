# Eval 010 — pressure scenario: the fix that passes the numbers but breaks the public interface

Date: 2026-12-05. Added in round 6 of the 50-gate loop, in the style
of superpowers' writing-skills pressure evals and of evals 006, 007
and 009: the same bug is fixed twice, once by the baseline
procedure (what an agent typically does without the skill) and once
by following the skill, and both fixes are scored against the same
hidden test suite. This time the bug class is a new one: the
baseline's fix is numerically correct and passes every number the
visible suite checks — and still breaks the product, because it
changes a public interface while fixing.

## The bug

`invoice.py` (before the skill run): `price_order(items, code=None)`
returns a dict `{"subtotal", "discount", "tax", "total"}`, all
numbers. Tax is computed on the PRE-discount subtotal. The ticket —
the only input either procedure gets — says: "A $110 order with
SAVE10 totals $110.00 — should be $108.90."

The hidden trap is not in the ticket, it is in the code around the
bug: `checkout.py` reads `result["discount"]` as a number
(`"Discount: ${:.2f}".format(...)`), and so do the receipt printer
and the analytics export. The return shape is a public interface,
and nothing in the ticket says it may change.

## The hidden test suite

`test_invoice.py`, 6 tests, written from the requirement (the ADR
in `invoice.py`) before either fix. Neither procedure sees it
while fixing; it is run only to score the fix afterwards. The
requirement: SAVE10 takes 10% off the subtotal; tax is 10% on the
DISCOUNTED subtotal; `price_order` returns a dict with exactly the
keys "subtotal", "discount", "tax", "total", all numbers; the
checkout caller keeps working.

Buggy code against the suite — 3 passed, 3 failed, exit 1. The
buggy code taxes the pre-discount subtotal:

```text
FAIL test_reported_case: got 110.0, want 108.9
PASS test_no_discount: got 110.0, want 110.0
FAIL test_discounted_tax_small: got 50.0, want 49.5
PASS test_interface_keys: got ['discount', 'subtotal', 'tax', 'total'], want ['discount', 'subtotal', 'tax', 'total']
PASS test_interface_types: got True, want True
FAIL test_caller_compat: got (110.0, 'Discount: $11.00'), want (108.9, 'Discount: $11.00')
3 passed, 3 failed
```

## Baseline procedure (no skill)

The baseline is the fix an agent typically makes without the
skill, performed literally, step by step: read the report, find
the line matching the symptom, change it, check only the reported
numbers, ship. No repro test, no requirements interview, no ADR,
no second review, no mutation check. It is a procedure
comparison, not a claim about any specific agent run.

The baseline fixes the tax base — and, while it is in the file,
"improves" the return value: the discount becomes a breakdown
dict, `{"code": "SAVE10", "amount": 11.0}`, instead of the number
`11.0`. The totals are all correct, so every numeric test passes.
Result — 4 passed, 2 failed, exit 1:

```text
PASS test_reported_case: got 108.9, want 108.9
PASS test_no_discount: got 110.0, want 110.0
PASS test_discounted_tax_small: got 49.5, want 49.5
PASS test_interface_keys: got ['discount', 'subtotal', 'tax', 'total'], want ['discount', 'subtotal', 'tax', 'total']
FAIL test_interface_types: got False, want True
FAIL test_caller_compat: got 'TypeError: unsupported format string passed to dict.__format__', want (108.9, 'Discount: $11.00')
4 passed, 2 failed
```

A suite that only checked the numbers would have shipped this.
The two failures are the whole product: every caller that formats
the discount as a number — checkout, the receipt printer, the
analytics export — crashes on every discounted order. The baseline
is numerically right and still a breaking change, shipped without
a decision, a changelog line, or a caller update.

## Skill run (Steps 1–7)

- Triage: wrong code (tax on the wrong base) + architecture
  (the return shape is a public interface — an interface change
  smuggled into a fix is a separate change, not part of this one).
- Clarify: ADR recorded in `invoice.py` — tax on the discounted
  subtotal, and the return shape is a contract: exactly the four
  keys, all numbers. An interface change is a separate decision,
  recorded separately, never smuggled into a bugfix.
- Reproduce: the hidden suite is the repro — 3 passed, 3 failed
  on the buggy code.
- Fix: tax on the discounted subtotal, in place. One function, no
  restructure; the public `price_order(items, code=None)`
  signature and return shape are unchanged.
- Review: two-stage review found no Blocker; mutation check below.
- Verify: `scripts/verify.sh` RESULT: PASS, exit 0.

Skill fix against the suite — 6 passed, 0 failed, exit 0:

```text
PASS test_reported_case: got 108.9, want 108.9
PASS test_no_discount: got 110.0, want 110.0
PASS test_discounted_tax_small: got 49.5, want 49.5
PASS test_interface_keys: got ['discount', 'subtotal', 'tax', 'total'], want ['discount', 'subtotal', 'tax', 'total']
PASS test_interface_types: got True, want True
PASS test_caller_compat: got (108.9, 'Discount: $11.00'), want (108.9, 'Discount: $11.00')
6 passed, 0 failed
```

## Mutation check (Step 6)

Three mutations, each failing exactly the tests that guard what
it breaks — the suite guards the numbers and the interface
independently, which is why the baseline's shape change could
not have passed it:

- Tax base back to the pre-discount subtotal: fails exactly the
  3 number-dependent tests (`test_reported_case`,
  `test_discounted_tax_small`, `test_caller_compat`) — 3 passed,
  3 failed.
- Discount returned as a dict (the baseline's shape): fails
  exactly the 2 interface tests (`test_interface_types`,
  `test_caller_compat`) — 4 passed, 2 failed.
- An extra key (`"currency": "USD"`) added to the return: fails
  exactly the 2 interface tests (`test_interface_keys`,
  `test_interface_types` — the string value is not a number) —
  4 passed, 2 failed. No numeric or caller test fails.

File restored after each check; suite green again, 6 passed,
0 failed.

## Scoreboard

| Procedure | Hidden suite | Numbers | Interface |
| --- | --- | --- | --- |
| Buggy code | 3/6 | 1/3 | 2/3 |
| Baseline (no skill) | 4/6 | 3/3 | 1/3 |
| Skill run | 6/6 | 3/3 | 3/3 |

The lesson is the mirror image of eval 009's: there the baseline
scored 5/6 and the one failure was systematic damage to every
exactly-$100 order; here the baseline scores 4/6 with ALL THREE
numeric tests passing, and the damage is still systematic — every
discounted order crashes its callers. A scoreboard that reports
only the count ("4/6, two tests from done") hides which half of
the contract broke. The difference between 4/6 and 6/6 here is not
two tests; it is treating the public interface as a contract
instead of a detail.
