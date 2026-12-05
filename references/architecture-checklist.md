# Architecture checklist

Use this checklist for Step 5 of the skill.

## Smells

Name the smell before changing anything. One change removes one smell.

- God module: one module knows about everything and changes for every
  reason.
- Circular dependency: two modules import each other, so neither can be
  understood alone.
- Leaky abstraction: callers must know the internals to use the
  interface correctly.
- Duplicated logic: the same rule lives in two places and they can drift
  apart.
- Hidden coupling: modules share mutable state, globals, or implicit
  ordering.

## Design target

A good module is deep: a lot of behaviour behind a small interface,
placed at a clean seam, testable through that interface.

- The interface is small enough to hold in your head.
- The behaviour behind it is large enough to be worth hiding.
- The seam sits where the system naturally splits: one reason to change
  per module.
- The module is testable through its public interface alone, with no
  setup of internals.

## How to measure improvement

Before and after the change, check these three numbers.

- Lines in the largest function: smaller is better.
- Number of modules the changed code depends on: fewer is better.
- Number of tests that need internal setup: fewer is better.

If none of the three improves, the restructure did not help. Revert it
and try a different seam.

## Rules

- Move behaviour with its data, not away from it.
- Keep public interfaces stable unless the fix requires a change, and
  justify the change in the report.
- Keep each change small enough to review, about 100 lines.
- Rerun the tests after each structural move, not only at the end.
- Fix first, restructure second. Never mix the two in one diff.
