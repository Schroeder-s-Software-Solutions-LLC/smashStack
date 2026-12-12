---
title: Static hosts without an SPA fallback need hash routes, relative asset paths, and storage calls that may throw.
topic: web
projects: [arenaCoachLab]
updated: 2026-12-01
---
**Problem:** A Vite + React app on static hosting broke on deep links, and its theme toggle crashed in a sandboxed frame.
**Fix:** `HashRouter` when unknown paths can't be rewritten to `index.html`; `base: './'`; Vite multi-page `build.rollupOptions.input` for a landing page plus an app; third-party kits in `public/kit/`, not `public/assets/`; every `localStorage` call in try/catch.
**Why:** Without a rewrite the server 404s deep links; sandboxed frames can deny storage.
**Seen in:** arenaCoachLab `vite.config.ts`, `useTheme.ts`.
