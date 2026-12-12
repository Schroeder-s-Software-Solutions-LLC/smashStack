---
title: Vitest config traps that make tests lie; with `css: false` a stylesheet import is empty, and started from a subfolder Vitest skips its config.
topic: testing
projects: [arenaCoachLab, mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** A test checked that no stylesheet still used an old color name, by importing every `.css` file with `?raw`. It passed for weeks while reading nothing: `css: false` (common, for speed) turns CSS imports into empty strings.
**Fix:** Read stylesheets with `fs.readFileSync` (add `/// <reference types="node" />` to that test file only), and add a guard assertion that the CSS read isn't empty.
**Why:** Vitest's `css` option controls CSS imports, `?raw` included; a check over empty text always passes.
**Also:** Vitest looks for its config only in the current folder; `npx vitest run` from `web/src` ran without jsdom or setup files and failed dozens of passing tests. Run it from the folder with `vitest.config.ts` and pass paths, and say so in agent briefs.
**Seen in:** arenaCoachLab palette test; mtgArenaCoach 2026-12-11 scan.
