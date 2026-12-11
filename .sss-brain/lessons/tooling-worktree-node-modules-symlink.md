---
title: In a scratch worktree, stage files by name and ignore `node_modules` without a trailing slash; a symlinked node_modules gets committed otherwise.
topic: tooling
projects: [mtgArenaCoach]
updated: 2026-12-05
---
**Problem:** A hotfix worktree symlinked `functions/node_modules` to the main checkout's to skip an install. `git add functions` staged the symlink and it reached `main`; pulling it replaced the real folder with a link to itself, and every local build then failed (exit 216).
**Fix:** In scratch worktrees, `git add` the changed files by name and check `git status --short` before committing. Ignore `node_modules` (no trailing slash) so a symlink matches too; if one was committed, `git rm --cached` it and `npm ci`.
**Why:** `node_modules/` with a slash matches only directories; a symlink is a file to git.
**Seen in:** mtgArenaCoach hotfix (2026-12-05).
