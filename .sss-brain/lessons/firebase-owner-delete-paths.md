---
title: Check every delete path for a user's data; an owner-allowed delete resets once-only fields, and a delete-account function misses top-level docs the user owns.
topic: firebase
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** Two bugs from one blind spot. The rules guarded the one-time trial only on update, so deleting `users/{uid}` and creating it again gave a fresh trial forever. And `deleteAccount` removed `users/{uid}` but not the user's `publicProfiles` page (keyed by `ownerUid`) or its view counts, so the page stayed public with no one able to remove it.
**Fix:** In rules, don't let owners delete docs that hold once-only or server-meaningful fields; add a rules test for delete-then-create. In the delete-account function, list every top-level collection with a uid or owner field and delete each (recursively for subcollections); check the privacy page's retention promises against that list.
**Why:** Update checks never see a delete; a delete of the user doc says nothing about documents keyed elsewhere.
**Seen in:** mtgArenaCoach `firestore.rules` users/{uid}, `functions/src/index.ts` deleteUserData (2026-12-11 scan).
