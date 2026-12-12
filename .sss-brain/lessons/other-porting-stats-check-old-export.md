---
title: When porting stats, check the new numbers against the old app's own export, and when a stat helper changes unit, update every caller and its label.
topic: other
projects: [arenaCoachLab]
updated: 2026-12-02
---
**Problem:** The web rewrite matched demo data but not real history: records counted games, not matches; formats followed the deck, not the event; deckless games were dropped; screens kept "games" labels after `record()` switched to matches.
**Fix:** Run the old app's export through the new importer in a scratch test and compare totals and per-deck and per-format counts with the old app's summaries. When a helper's unit changes, grep every caller (`record(`, `winRate(`) and the label beside it; name the other unit clearly (`gameWinRate`).
**Why:** Demo fixtures match the new code's assumptions (Bo1, one format per deck), so unit and grouping mistakes show only on real data.
**Seen in:** arenaCoachLab #45 (`stats.ts`, `oldAppExport.ts`).
