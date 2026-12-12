---
title: Test the service wiring production actually uses: a wrapper missing a method blanks the live app, and a fake left wired trusts the browser.
topic: web
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** A new ticket-service method passed tests but blanked the live app: production's deferred proxies forward only listed methods. Separately, production kept the in-browser plan fake while the purchase key was empty, so editing localStorage unlocked paid features.
**Fix:** Add each new method to every wrapper's list and test each wrapper has every public method; render the app signed in through the production wrappers, and after a deploy check a signed-in page for console errors. Test the service factory per build and key.
**Why:** Tests use the fakes directly, so nothing exercises the path only production takes.
**Seen in:** mtgArenaCoach #153/#156 (`deferredTickets`), #209 (`createPlanService`).
