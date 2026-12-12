---
title: An automatic delete-then-recreate of a user's record must gate both halves with the same check, or be one service call.
topic: web
projects: [arenaCoachLab]
updated: 2026-12-02
---
**Problem:** "Correct my report" deleted a ladder result, then the re-add was refused on a paused ladder, so the result vanished. Likewise a click during a quiet sync got the quiet run's result and seemed to do nothing.
**Fix:** Make it one service action, or check the re-create's conditions before deleting and restore on failure. Let a click wait for a quiet run, then start its own. Test the refused cases (paused, locked, ended).
**Why:** Two steps with different guards have a state where only the first runs; happy-path tests miss it.
**Seen in:** arenaCoachLab #71 (`ResultsInbox.tsx`), #69 (`logSyncService.ts`).
