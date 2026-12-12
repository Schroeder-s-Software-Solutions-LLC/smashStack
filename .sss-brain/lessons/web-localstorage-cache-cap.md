---
title: A localStorage cache shares the ~5 MB origin quota with the user's data; cap it, and make the data save evict caches and retry on a quota error.
topic: web
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** Cached deck-art tracings (44–92 KB each, never expiring) filled localStorage, and the player's next sync save failed.
**Fix:** Give each cache a budget with LRU eviction (a small key index). Make the real data save catch the quota error, clear cache keys by prefix and retry once. Test both against a store that throws past a size.
**Why:** Every key on the origin counts against one quota.
**Seen in:** mtgArenaCoach `artContours.ts`, `deckRepository.ts` (2026-12-11).
