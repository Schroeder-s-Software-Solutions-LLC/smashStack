---
title: A new callable deployed by an account without Owner rights can't be called (403); add it as an action on an existing callable, or have an Owner deploy it.
topic: firebase
projects: [mtgArenaCoach]
updated: 2026-12-12
---
**Problem:** The deploy said "Unable to set the invoker for the IAM policy" and every call got an HTML 403. The deployer couldn't grant it either (`run.services.setIamPolicy` denied).
**Fix:** Before adding a callable, check who deploys. Without Owner or Cloud Functions Admin: add a new `action` to an existing callable, or have an Owner do the first deploy or grant that role. Test with a signed-out POST of `{"data":{}}`: 401 "Sign in first" works, 403 is blocked.
**Why:** A new function has no invoker until an IAM change makes it public; updates keep theirs, so non-Owner deploys work until the first new function.
**Seen in:** mtgArenaCoach #277, #282.
