---
title: Screenshots taken right after load catch entrance animations mid-way; emulate reduced motion or wait before judging a layout.
topic: web
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** Full-page Playwright shots showed empty win-rate bars that were only still growing in.
**Fix:** Use `reducedMotion: 'reduce'` (with CSS that honours it) or wait past the animation. If a bar is still empty, check the fill has a width (a flex `<i>` needs `width: 100%`).
**Why:** Grow and fade animations start at width or opacity 0.
**Seen in:** mtgArenaCoach PublicProfilePage, PR #191.
