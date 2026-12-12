---
title: In a cloud session, sign the Firebase CLI in with a link and pasted code before a deploy, and run emulators with HTTPS_PROXY unset.
topic: firebase
projects: [arenaCoachLab, mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** Deploys failed with "have you run firebase login?" and the session stopped to list options. Storage-rules emulator tests got `storage/unauthorized`: `firestore.get()`/`exists()` in the rules found nothing.
**Fix:** Before a deploy, sign in unasked: `firebase_login` (Firebase MCP) or `firebase login --no-localhost`. Give the user the link, take back the code, finish the login, deploy. Never store the code. For emulators, download them first (`firebase setup:emulators:firestore`, `:storage`, `:database`), then run `env -u HTTPS_PROXY -u https_proxy -u HTTP_PROXY -u http_proxy firebase emulators:exec ...`.
**Why:** Containers start with no credentials. firebase-tools sends every request, even to 127.0.0.1 emulators, through `HTTPS_PROXY` and ignores `NO_PROXY`.
**Seen in:** arenaCoachLab after PR #47; mtgArenaCoach `web/package.json`, `tickets.emu.ts`.
