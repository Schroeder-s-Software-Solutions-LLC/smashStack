---
title: A localStorage cache shares the ~5 MB origin quota with user data; cap it, and make the data save evict caches and retry on a quota error.
topic: web
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** Never-expiring deck-art caches (44-92 KB each) filled localStorage, and the player's next sync save failed.
**Fix:** Give each cache an LRU budget; on a quota error the data save clears cache keys by prefix and retries once. Test both with a store that throws past a size.
**Why:** Every key on the origin counts against one quota.
**Seen in:** mtgArenaCoach `artContours.ts`, `deckRepository.ts`.
