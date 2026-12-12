---
title: Check every delete path for a user's data: an owner delete can reset once-only fields, and delete-account misses top-level docs the user owns.
topic: firebase
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** Rules guarded the one-time trial only on update, so deleting and re-creating `users/{uid}` gave a fresh trial. `deleteAccount` left the user's `publicProfiles` page (keyed by `ownerUid`) public.
**Fix:** Don't let owners delete docs holding once-only or server-set fields; rules-test delete-then-create. Delete-account removes every top-level collection with a uid or owner field (subcollections recursively); check it against the privacy page.
**Why:** Update checks never see a delete, and deleting the user doc says nothing about docs keyed elsewhere.
**Seen in:** mtgArenaCoach `firestore.rules`, `deleteUserData` (2026-12-11).
