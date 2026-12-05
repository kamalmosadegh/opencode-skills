# Definition of done

The standing bar every change clears. A change is done only when every
item holds.

- The repro test failed before the fix and passes after it.
- The full test suite passes with no skips added and no test weakened.
- No new warnings appear in the build or the test run.
- The public interface is unchanged, or the change is justified in the
  report.
- The second review has zero Blocker and zero unresolved Should-fix
  findings.
- The mutation check failed exactly the tests it should have, and the
  suite is green again after restoring the fix.
- Every assumption is written down in the code or the report.
- The change is small enough to review, about 100 lines per diff.
- The skill files stay under the 20,000-byte size limit
  (`sh scripts/check-size.sh` passes).
- The report says what changed, what was assumed, what the review
  found, and what is still untested.
