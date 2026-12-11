---
title: Split a slow Flutter suite across CI jobs by dealing out test files by weight (--total-shards still compiles every file); a workflow switched off in GitHub's settings fails silently.
topic: testing
projects: [mtgArenaCoach]
updated: 2026-12-03
---
**Problem:** One "flutter analyze + test" job hit its 30-minute limit with about 1,000 tests. `flutter test --total-shards 4 --shard-index N` barely helped: every job still compiled all 237 test files. Separately, the pull-request workflow was switched off in the Actions settings by mistake: pushes produced no run and no error.
**Fix:** Give each matrix job its own files: weight each test file by its number of `test(`/`testWidgets(` calls (times four for widget and qa tests), sort heaviest first, and take every Nth (`awk 'NR % 4 == part % 4'`); parts then ran in 7 to 16 minutes. Run the analyzer in one part only. To stop a workflow, change its triggers in a pull request; never switch it off in settings. A job in the deploy workflow reads `actions/workflows/ci.yml` (`.state`, `permissions: actions: read`) and fails clearly when it isn't `active`.
**Why:** `--total-shards` splits test cases after loading, so compile time is paid in every shard. A disabled workflow leaves no failed run; only `gh api repos/{owner}/{repo}/actions/workflows` shows `disabled_manually`.
**Seen in:** mtgArenaCoach `.github/workflows/ci.yml` (`app-test`), `deploy.yml` (`ci-on`).
