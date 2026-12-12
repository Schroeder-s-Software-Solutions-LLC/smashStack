---
title: In jsdom, Motion exit animations may never finish; assert the closed state, not that the element is gone.
topic: testing
projects: [arenaCoachLab]
updated: 2026-12-01
---
**Problem:** A popover in `<AnimatePresence>` (through a portal) closed in the browser, but a Vitest wait for it to leave the DOM timed out.
**Fix:** Assert what drives the exit (`aria-expanded="false"`, the open flag), or animate exits with `opacity` only. Keep one Playwright check that it really leaves.
**Why:** jsdom has no Web Animations API, so some exits (transform through a portal) never complete there.
**Seen in:** arenaCoachLab CardName preview.
