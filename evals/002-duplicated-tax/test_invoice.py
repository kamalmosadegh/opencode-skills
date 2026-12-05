"""Tests for the invoice builder (eval 002).

The repro is test_total_matches_display: the total must equal
subtotal + the displayed tax. On the buggy code the displayed tax
uses 8% while the total uses 10%.
"""

from invoice import make_invoice


def test_total_matches_display():
    _, total = make_invoice([("book", 100.0)])
    # 100 + 8% tax = 108.00
    assert total == 108.00


def test_two_items():
    _, total = make_invoice([("pen", 10.0), ("book", 40.0)])
    # 50 + 8% tax = 54.00
    assert total == 54.00


def test_empty_invoice():
    _, total = make_invoice([])
    assert total == 0.00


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
