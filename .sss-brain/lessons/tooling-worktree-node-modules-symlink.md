---
title: In a scratch worktree, stage files by name and ignore `node_modules` without a trailing slash, or a symlinked node_modules gets committed.
topic: tooling
projects: [mtgArenaCoach]
updated: 2026-12-05
---
**Problem:** A worktree symlinked `functions/node_modules` to save an install; `git add functions` committed the link, and pulling it broke every build.
**Fix:** `git add` changed files by name and check `git status --short`. Ignore `node_modules` (no slash); if a link was committed, `git rm --cached` it and `npm ci`.
**Why:** `node_modules/` matches only directories; to git a symlink is a file.
**Seen in:** mtgArenaCoach hotfix (2026-12-05).
