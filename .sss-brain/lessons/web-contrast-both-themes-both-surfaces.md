---
title: Measure every text color in both themes against the real pixels behind it (surfaces, tints, decoration); a flat-token or dark-only check misses failures.
topic: web
projects: [arenaCoachLab]
updated: 2026-12-04
---
**Problem:** A dashboard restyle looked right in dark mode, but in the light theme dark text on a brass badge was 3.1:1, a green label on the inner card surface 4.2:1, and notes in the "faint" ink about 3.6:1 in both themes.
**Fix:** For each text color, compute contrast against every background it's used on (page, card, inner card), in dark and light; small text needs 4.5:1. Give text on a colored fill its own per-theme token (`--on-brass`), keep the faint ink for decoration, and pin the pairs in a test.
**Also:** darkening a background or strengthening decoration under text (mosaic, washes) lowers every text color on it: a tweak that passed on the flat token (4.6:1) measured 3.7–4.4:1 on the page. Measure the rendered page: hide the text, screenshot, take the worst pixel under each text box.
**When:** only when a change adds or changes a text color, or the surface or decoration behind text. A copy or layout change reusing existing tokens needs no contrast audit.
**Why:** The same token can pass on one surface or theme and fail on another; nested surfaces and decoration lower the ratio, and a token-only check can't see them.
**Seen in:** arenaCoachLab dashboard (Theme A) and PR #54's light theme, both caught by the tester agent.
