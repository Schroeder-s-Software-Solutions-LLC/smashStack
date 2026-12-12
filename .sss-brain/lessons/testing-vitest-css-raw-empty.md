---
title: Two Vitest traps that make tests lie: with `css: false` a CSS import is empty, and run from a subfolder Vitest skips its config.
topic: testing
projects: [arenaCoachLab, mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** A test scanning every stylesheet through `?raw` imports passed for weeks while reading nothing. `npx vitest run` from `web/src` ran without jsdom or setup files and failed passing tests.
**Fix:** Read stylesheets with `fs.readFileSync` and assert the text isn't empty. Run Vitest from the folder holding `vitest.config.ts` and pass paths; say so in agent briefs.
**Why:** `css: false` empties every CSS import, `?raw` included; Vitest looks for its config only in the current folder.
**Seen in:** arenaCoachLab palette test; mtgArenaCoach.
