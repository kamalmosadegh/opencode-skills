"""Hidden test suite for eval 010. Written from the requirement
(the ADR in invoice.py) before either fix. Neither procedure sees
it while fixing; it is run only to score the fix afterwards.

The requirement: SAVE10 takes 10% off the subtotal; tax is 10%
on the DISCOUNTED subtotal; price_order returns a dict with
exactly the keys "subtotal", "discount", "tax", "total", all
numbers; the checkout caller keeps working.
"""
from invoice import price_order
from checkout import charge_total

CASES = [
    # (name, items, code, want_total)
    ("test_reported_case", [110.0], "SAVE10", 108.90),
    ("test_no_discount", [100.0], None, 110.00),
    ("test_discounted_tax_small", [50.0], "SAVE10", 49.50),
]


def main():
    passed = failed = 0

    def check(name, got, want):
        nonlocal passed, failed
        if got == want:
            print(f"PASS {name}: got {got!r}, want {want!r}")
            passed += 1
        else:
            print(f"FAIL {name}: got {got!r}, want {want!r}")
            failed += 1

    for name, items, code, want in CASES:
        try:
            check(name, price_order(items, code)["total"], want)
        except Exception as e:
            check(name, f"{type(e).__name__}: {e}", want)

    # Interface: exact key set.
    try:
        check("test_interface_keys",
              sorted(price_order([80.0], "SAVE10").keys()),
              ["discount", "subtotal", "tax", "total"])
    except Exception as e:
        check("test_interface_keys", f"{type(e).__name__}: {e}",
              ["discount", "subtotal", "tax", "total"])

    # Interface: every value is a number, not a dict or string.
    try:
        result = price_order([80.0], "SAVE10")
        check("test_interface_types",
              all(isinstance(v, (int, float)) for v in result.values()),
              True)
    except Exception as e:
        check("test_interface_types", f"{type(e).__name__}: {e}", True)

    # Caller compatibility: checkout still works on a discounted order.
    try:
        check("test_caller_compat",
              charge_total([110.0], "SAVE10"),
              (108.90, "Discount: $11.00"))
    except Exception as e:
        check("test_caller_compat", f"{type(e).__name__}: {e}",
              (108.90, "Discount: $11.00"))

    print(f"{passed} passed, {failed} failed")
    return 1 if failed else 0


if __name__ == "__main__":
    raise SystemExit(main())
