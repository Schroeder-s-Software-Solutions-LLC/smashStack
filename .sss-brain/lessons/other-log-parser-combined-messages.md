---
title: A log-parser branch that handles one kind of data and returns must check the message carries nothing else; Arena's login message holds the rank and the decks.
topic: other
projects: [arenaCoachLab]
updated: 2026-12-02
---
**Problem:** After an Arena restart, the Lab marked unplayed decks as deleted: the parser reset its deck list at the login message, read the rank in it and returned before its deck summaries.
**Fix:** Return early only when the message carries nothing else the parser wants. Test with a message shaped like the real one, carrying both, and assert both are read.
**Why:** Minimal fixtures never combine kinds, and a reset before the early return turns dropped data into removed data.
**Seen in:** arenaCoachLab `mtgaLogParser.ts` (`block`); check the live app's `mtga_log_parser.dart`.
