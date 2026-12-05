## Diagnosis
The cart total applies the 10% discount twice: `$100` becomes `$81.00` instead of `$90.00`.
Root cause: the discount is applied to an already-discounted subtotal.

## Reproduction
Run `python3 test_cart.py`: `total([100], "SAVE10")` returns `81.00`, want `90.00`.
The test fails on the current code and passes on correct code.

## Proposed fix
Apply the discount once, to the undiscounted subtotal. One function, no restructure in the same change.

## Second review
Stage 1: the fix does what the requirement says and nothing else.
Stage 2: five-axis review, no Blocker. Mutation check: inverting the discount line fails exactly the discount test.

## Unresolved
None. Rounding is ROUND_HALF_UP to cents, recorded as an ADR.
