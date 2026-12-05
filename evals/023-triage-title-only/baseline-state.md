# quality-fix-state.md — title-only login issue (baseline run)

Step 1 Triage: DONE — login fails on mobile.
Classes: wrong code
Fix proposed: skip the user-agent binding check for tokens issued to a mobile client (mobile user agents change between requests).
First unfinished step: none — fix shipped.
