#!/usr/bin/env python3
"""Routing self-test for opencode-quality-fix.

Deterministic lexical check, in the style of addyosmani's Tier 2
routing eval: every positive prompt (a request this skill should
trigger on) must share vocabulary with the skill's trigger phrases,
and every negative prompt (a request it must stay quiet on) must
share none. This is a lexical approximation, not a semantic test —
it catches a description that lost its trigger vocabulary, nothing
more. Prompts live in evals/004-routing/prompts.json.

Usage: python3 scripts/route-test.py
Exit 0 when every prompt is classified correctly, else 1.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PROMPTS = os.path.join(HERE, "..", "evals", "004-routing", "prompts.json")

# Trigger vocabulary: words from the skill's description and
# "When to Use" section. A prompt triggers when it contains one.
# The skill's own name is also a trigger: a prompt that names the
# skill must route to it (addyosmani #602 — agents did not invoke
# skills named only as "see X").
TRIGGERS = [
    "fail", "bug", "wrong", "ambiguous", "hard to change",
    "refactor", "review", "architecture", "requirement",
    "fix", "break", "behav",
    "opencode-quality-fix", "quality-fix",
]


def triggers(prompt):
    low = prompt.lower()
    return [t for t in TRIGGERS if t in low]


def main():
    with open(PROMPTS) as f:
        data = json.load(f)
    if not data["positive"] or not data["negative"]:
        # An empty prompt list must fail, not pass: with zero
        # prompts the loop ran nothing and still printed
        # "0/0 ... RESULT: PASS" (round-15 audit — same silent-pass
        # shape as verify.sh in round 14). A missing key still
        # fails closed via KeyError, as before.
        print("FAIL prompts.json has an empty positive or negative list")
        print("RESULT: FAIL")
        return 1
    failures = 0
    for prompt in data["positive"]:
        hits = triggers(prompt)
        ok = bool(hits)
        print(f"{'PASS' if ok else 'FAIL'} positive: {prompt!r} -> {hits}")
        failures += 0 if ok else 1
    for prompt in data["negative"]:
        hits = triggers(prompt)
        ok = not hits
        print(f"{'PASS' if ok else 'FAIL'} negative: {prompt!r} -> {hits}")
        failures += 0 if ok else 1
    total = len(data["positive"]) + len(data["negative"])
    print(f"{total - failures}/{total} prompts classified correctly")
    print("RESULT: PASS" if failures == 0 else "RESULT: FAIL")
    return 0 if failures == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
