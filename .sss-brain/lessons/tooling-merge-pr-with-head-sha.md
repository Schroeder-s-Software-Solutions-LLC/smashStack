---
title: When Claude merges its own pull request through the API, pin the head commit (`sha`) so commits pushed late aren't left out.
topic: tooling
projects: [arenaCoachLab]
updated: 2026-12-02
---
**Problem:** Two commits were pushed to a pull request's branch, the branch on GitHub showed them, but the pull request's `head.sha` still pointed at the first commit. `PUT /pulls/{n}/merge` merged that stale head, the PR closed as merged, and the later commits never reached `main` (nor the build published from it).
**Fix:** Before merging, read `gh api repos/{owner}/{repo}/pulls/{n} --jq .head.sha` and merge only when it equals local `git rev-parse HEAD` (re-read until it does). Merge with `-f sha=<that sha>`, so GitHub refuses a different head. Afterwards check every commit with `git merge-base --is-ancestor <commit> origin/main`; if one was left out, open a new PR from the same branch. Pinning alone failed once: the merge returned merged while the PR's `head.sha` was still the older commit (arenaCoachLab #54, fixed by #55).
**Why:** The pull request's head is updated asynchronously after a push; a merge called soon after can act on the old head. The merge API takes whatever head it has unless `sha` is given.
**Seen in:** arenaCoachLab #7 (fixed by #8).
