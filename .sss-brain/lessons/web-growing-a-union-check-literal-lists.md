---
title: When a shared union gains a value, grep for hand-written lists of it and code that reads it from a parent record, and migrate saved data.
topic: web
projects: [arenaCoachLab]
updated: 2026-12-02
---
**Problem:** Adding `Timeless` and `Other` to `Format` compiled, but the Analysis filter couldn't pick them, still filtered by the deck's format, and saved decks kept the old values.
**Fix:** Grep string lists, option arrays and query parsers, and code taking the value from a parent; keep one exported list. Migrate every saved record type idempotently, with a test on saved data.
**Why:** The compiler checks `Record<Union, …>` and switches, not plain arrays or stored data.
**Seen in:** arenaCoachLab #72 (`filters.ts`, `deckRepository.ts`).
