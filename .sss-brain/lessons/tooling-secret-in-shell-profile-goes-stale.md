---
title: A secret changed in ~/.zshrc doesn't reach shells or Claude sessions started before the change; a script that sends with it should read it fresh.
topic: tooling
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** After the Discord webhook in `~/.zshrc` changed, a Claude session opened earlier still posted with the old URL (401), while a check from a fresh shell passed.
**Fix:** Before sending, read it fresh: `env -u VAR zsh -ic 'printf "\nV=%s\n" "${VAR:-}"' </dev/null | sed -n 's/^V=//p' | tail -n1`, used if non-empty; run `curl`/`jq` from the script's own shell (that zsh may lack Homebrew's PATH). Check a secret from the shell that will use it, never by printing it.
**Why:** Environment variables are copied at process start; non-interactive shells don't read `~/.zshrc`.
**Seen in:** mtgArenaCoach `scripts/deploy-local.sh`.
