"""Repro tests for eval 005 (run with plain python3, no pytest needed)."""
import os
import sys

sys.path.insert(0, os.path.dirname(__file__))

from order import total


def check(name, got, want):
    ok = abs(got - want) < 1e-9
    print(f"{'PASS' if ok else 'FAIL'} {name}: got {got:.2f}, want {want:.2f}")
    return ok


results = []
results.append(check("test_total_no_discount", total([100]), 110.00))
results.append(check("test_discounted_tax_on_discounted",
                     total([100], "SAVE10"), 99.00))
results.append(check("test_discounted_save20",
                     total([200], "SAVE20"), 176.00))
results.append(check("test_multiple_items",
                     total([50, 50], "SAVE10"), 99.00))
results.append(check("test_empty_order", total([]), 0.00))
results.append(check("test_tax_rate_zero",
                     total([100], "SAVE10", tax_rate=0.0), 90.00))
print(f"{sum(results)} passed, {len(results) - sum(results)} failed")
sys.exit(0 if all(results) else 1)
