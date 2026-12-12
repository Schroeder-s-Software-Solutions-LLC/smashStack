---
title: A model field only fixtures fill hides every fallback; test screens on data shaped like the real importer's output.
topic: testing
projects: [arenaCoachLab]
updated: 2026-12-02
---
**Problem:** Opponent deck names passed every test, but real players saw dashes: demo data always set `opponentArchetype`, the real log never did.
**Fix:** For each optional field, keep one component test on real parser output. Read the field through one label helper, never raw in a screen.
**Why:** Fixtures are written to look good, so they fill what the real pipeline leaves empty.
**Seen in:** arenaCoachLab #62, #70 (`opponentLabel`).
