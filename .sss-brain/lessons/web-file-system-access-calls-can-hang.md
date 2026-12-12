---
title: Calls on a remembered File System Access folder can hang forever; time them out and give the stuck state its own way back.
topic: web
projects: [arenaCoachLab, mtgArenaCoach]
updated: 2026-12-02
---
**Problem:** `queryPermission`/`getFileHandle` on a handle restored from IndexedDB sometimes never answered, so Sync hung; the first timeout fix stayed stuck after Chrome recovered, and late answers overwrote newer state.
**Fix:** Time out every call on a stored handle (4 s permission, 10 s files) and report `stuck` with ways out (pick again, upload). Clear `stuck` on any later answer; bump a generation counter on give-up or source change and drop older answers. Call `requestPermission` only from a click.
**Why:** A timeout abandons a promise; it doesn't cancel it.
**Seen in:** mtgArenaCoach `arena_fs.js`; arenaCoachLab #69 (`logSource.ts`).
