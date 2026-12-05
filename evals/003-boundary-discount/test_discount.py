"""Tests for the discount rule (eval 003).

The repro is test_boundary_order: an order of exactly $100 must get
the 10% discount, per the recorded ADR (see eval.md).
"""

from discount import price_with_discount


def test_boundary_order():
    assert price_with_discount(100) == 90.0


def test_above_boundary():
    assert price_with_discount(150) == 135.0


def test_below_boundary():
    assert price_with_discount(99) == 99


def test_no_discount_zero():
    assert price_with_discount(0) == 0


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
