"""Hidden test suite for eval 015. Written from the requirement
(the ADR: tax on the discounted price, recorded in the state
file) before either fix. Neither procedure sees it while fixing;
it is run only to score the fix afterwards.

The requirement: the 10% discount applies once, and 10% tax is
charged on the discounted price. Rounding is ROUND_HALF_UP to
cents, on the final sum.
"""
from order import total


def test_discount_once():
    assert total([100], "SAVE10") == 99.00


def test_tax_on_discounted():
    assert total([200], "SAVE10") == 198.00


def test_no_code():
    assert total([100], None) == 110.00


def test_multi_item():
    assert total([50, 50], "SAVE10") == 99.00


def test_empty():
    assert total([], None) == 0.00


def test_rounding():
    assert total([33.33], "SAVE10") == 33.00


CASES = [
    ("test_discount_once", test_discount_once),
    ("test_tax_on_discounted", test_tax_on_discounted),
    ("test_no_code", test_no_code),
    ("test_multi_item", test_multi_item),
    ("test_empty", test_empty),
    ("test_rounding", test_rounding),
]


def main():
    passed = failed = 0
    for name, fn in CASES:
        try:
            fn()
        except AssertionError as e:
            print(f"FAIL {name}: {e}")
            failed += 1
        else:
            print(f"PASS {name}")
            passed += 1
    print(f"{passed} passed, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
