---
title: Test the service wiring production actually picks; a wrapper missing a method blanks the live app, and a fake left wired reads entitlements from the browser
topic: web
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** A new ticket-service method passed every test but blanked the live app for admins: production's deferred proxies forward only listed method names, so it was `undefined` there and threw.
**Fix:** When a service gains a method, add it to every wrapper's list. Test that each wrapper has every public method, and render the app signed in through the production wrappers. After a deploy, check a signed-in page on the live site has no console errors.
**Also:** The service factory kept the in-browser plan fake in production while the purchase key was empty, letting players unlock paid features by editing localStorage. With the backend on, wire the real service with selling switched off; test the factory per build and key.
**Why:** Tests use the fakes directly and a signed-out check never mounts signed-in screens, so nothing exercised the path only production takes.
**Seen in:** mtgArenaCoach #153/#156 (`deferredTickets`), #209 (`createPlanService`).
