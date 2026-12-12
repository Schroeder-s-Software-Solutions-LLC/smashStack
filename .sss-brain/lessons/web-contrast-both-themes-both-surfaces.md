---
title: Measure each text color in both themes against the real pixels behind it; a flat-token or dark-only check misses failures.
topic: web
projects: [arenaCoachLab]
updated: 2026-12-04
---
**Problem:** A restyle passed in dark mode, but in light, text on a brass badge was 3.1:1 and a label on the inner card 4.2:1; decoration under text took a 4.6:1 token to 3.7:1 on the page.
**Fix:** Check each text color on every surface it sits on (page, card, inner card), in both themes. Give text on colored fills its own per-theme token (`--on-brass`) and pin the pairs in a test. With decoration behind text, hide the text, screenshot, and take the worst pixel under each text box.
**Why:** A token can pass on one surface or theme and fail on another; nested surfaces and decoration lower the ratio.
**Seen in:** arenaCoachLab dashboard and #54 (tester agent).
