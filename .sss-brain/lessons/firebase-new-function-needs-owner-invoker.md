---
title: A new callable function deployed by an account without Owner rights can't be called (403); add the action to an existing function or have an Owner deploy it.
topic: firebase
projects: [mtgArenaCoach]
updated: 2026-12-12
---
**Problem:** A new 2nd-gen callable deployed with "Unable to set the invoker for the IAM policy", and every call got an HTML 403. The deployer couldn't grant it (`setIamPolicy` denied).
**Fix:** Before adding a callable, check who deploys. Without Owner or Cloud Functions Admin rights, add the work as a new `action` on an existing callable, or have an Owner run the first deploy. Test with a signed-out POST of `{"data":{}}`: working answers 401, blocked answers 403.
**Why:** A new function starts with no invoker and making it public needs `setIamPolicy`; updates keep the existing invoker, so non-Owner deploys work until the first new function.
**Seen in:** mtgArenaCoach #277, #282 (`resetMyTrial` moved into `freeAccess`).
