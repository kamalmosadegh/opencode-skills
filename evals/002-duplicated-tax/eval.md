# Eval 002 — duplicated tax (architecture class)

Date: 2026-12-05. Seed: `invoice.py`. Problem classes: weak
architecture (tax computed in two places, 8% display vs 10% total)
plus wrong code (total does not match displayed tax).

## Repro (before fix)

`python3 test_invoice.py` — 1 passed, 2 failed.

- `test_total_matches_display`: FAIL — total 110.00, expected 108.00.
- `test_two_items`: FAIL — total 55.00, expected 54.00.
- `test_empty_invoice`: PASS.

## Fix, per the skill

- Step 5 (architecture): one `tax()` source of truth at 8%.
- Step 4 (root cause): total equals subtotal plus displayed tax.
- Public `make_invoice()` signature unchanged.

## Verify (after fix)

`python3 test_invoice.py` — 3 passed, 0 failed, exit 0.
