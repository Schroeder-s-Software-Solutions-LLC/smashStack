---
title: In a cloud session, sign the Firebase CLI in (a link and a pasted code) before a deploy, and run emulators with the proxy variables unset.
topic: firebase
projects: [arenaCoachLab, mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** Deploys failed with "have you run firebase login?", and Storage-rules emulator tests got `storage/unauthorized` because the rules' `firestore.get()` found nothing.
**Fix:** Before a deploy, sign in unasked (`firebase_login` in the Firebase MCP, or `firebase login --no-localhost`): give the user the link, take back the code, never store it. Emulators: download them first (`firebase setup:emulators:<name>`), then `env -u HTTPS_PROXY -u https_proxy -u HTTP_PROXY -u http_proxy firebase emulators:exec ...`.
**Why:** Containers start with no credentials, and firebase-tools sends even 127.0.0.1 emulator requests through `HTTPS_PROXY`, ignoring `NO_PROXY`.
**Seen in:** arenaCoachLab #47; mtgArenaCoach `tickets.emu.ts`.
