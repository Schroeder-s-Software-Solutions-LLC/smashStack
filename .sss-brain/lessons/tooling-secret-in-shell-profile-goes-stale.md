---
title: A secret changed in ~/.zshrc doesn't reach shells or Claude sessions opened before the change; a script that posts with it reads it fresh.
topic: tooling
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** The Discord webhook in `~/.zshrc` was replaced. Three deploys from new shells posted fine (204), but a deploy run by a Claude session opened before the change still used the old URL and Discord rejected its post (401). A read-only check from a fresh shell had passed, which hid it.
**Fix:** A script that sends with a profile secret reads it fresh before sending: `env -u VAR zsh -ic 'printf "\nV=%s\n" "${VAR:-}"' </dev/null | sed -n 's/^V=//p' | tail -n1`, and uses it if non-empty. Use `zsh -ic` only to read the value: run `jq`/`curl` from the script's own shell, because that zsh may not have Homebrew on its PATH. Check a changed secret from the shell or session that will use it, never by printing it.
**Why:** Environment variables are copied when a process starts; editing the profile changes only shells started afterwards. Non-interactive shells don't read `~/.zshrc` at all.
**Seen in:** mtgArenaCoach local deploy, `scripts/deploy-local.sh` (2026-12-11).
