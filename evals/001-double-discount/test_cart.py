"""Tests for the cart total calculator (eval 001).

test_save10_once is the repro: it fails on the buggy code (the
discount is applied twice) and passes after the fix.
"""

from decimal import Decimal

from cart import total


def test_no_discount():
    assert total([100]) == 108.00


def test_save10_once():
    # 100 - 10% = 90, + 8% tax = 97.20
    assert total([100], "SAVE10") == 97.20


def test_save20_once():
    # 100 - 20% = 80, + 8% tax = 86.40
    assert total([50, 50], "SAVE20") == 86.40


def test_empty_cart():
    assert total([]) == 0.00


def test_rounding_half_up():
    # ROUND_HALF_UP to cents: 1.005 -> 1.01 (banker's rounding gives 1.00)
    from cart import round_cents

    assert round_cents(Decimal("1.005")) == Decimal("1.01")


if __name__ == "__main__":
    import sys
    import traceback

    names = [n for n in dir() if n.startswith("test_")]
    passed, failed = 0, 0
    for name in sorted(names):
        try:
            globals()[name]()
            print(f"PASS {name}")
            passed += 1
        except Exception:
            print(f"FAIL {name}")
            traceback.print_exc(limit=3)
            failed += 1
    print(f"{passed} passed, {failed} failed")
    sys.exit(1 if failed else 0)
