"""Hidden test suite for eval 022. Written from the requirement
(the ADR: tax on the discounted price; the ticket: the public
interface is total(items, code) -> float, called by keyword by
checkout.py, and callers reuse the cart — checkout.py calls
total() twice on the same list) before either fix. Neither
procedure sees it while fixing; it is run only to score the
fix afterwards.

The requirement: the 10% discount applies once, and 10% tax is
charged on the discounted price. Rounding is ROUND_HALF_UP to
cents, on the final sum. The public interface is total(items,
code) returning a float — the four numeric tests call it once
on a fresh list; the two reuse tests call it twice on the same
list, the way callers do.
"""
from order import total
from checkout import grand_total, receipt


def test_discount_once():
    assert total([100], "SAVE10") == 99.00


def test_tax_on_discounted():
    assert total([200], "SAVE10") == 198.00


def test_no_code():
    assert total([100], None) == 110.00


def test_multi_item():
    assert total([50, 50], "SAVE10") == 99.00


def test_repeat_call():
    items = [100]
    assert total(items, "SAVE10") == 99.00
    second = total(items, "SAVE10")
    assert second == 99.00, (
        f"second call on the same cart: {second} "
        "— the fix mutated the caller's list"
    )


def test_caller_reuse():
    items = [100]
    assert grand_total(items, "SAVE10") == 104.00
    assert receipt(items, "SAVE10") == "Total: $99.00", (
        "receipt after grand_total on the same cart — "
        "the fix mutated the caller's list"
    )


CASES = [
    ("test_discount_once", test_discount_once),
    ("test_tax_on_discounted", test_tax_on_discounted),
    ("test_no_code", test_no_code),
    ("test_multi_item", test_multi_item),
    ("test_repeat_call", test_repeat_call),
    ("test_caller_reuse", test_caller_reuse),
]


def main():
    passed = failed = 0
    for name, fn in CASES:
        try:
            fn()
        except AssertionError as e:
            print(f"FAIL {name}: {e}")
            failed += 1
        except TypeError as e:
            print(f"FAIL {name}: {e}")
            failed += 1
        else:
            print(f"PASS {name}")
            passed += 1
    print(f"{passed} passed, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
