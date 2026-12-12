---
name: work-board
description: Check the project's work board before starting a task and post status there and to the team Discord, so everyone's sessions see who is working on what and nobody repeats work. Use at the start of every task, when its status changes, when a PR opens or merges, when it ends, and when a project has no board yet.
---

# Work Board Skill

## Objective
Every SSS session, for every developer, on every project, reports its work
the same way. Each project has its own board: the repo's open GitHub issue
labeled `work-board`. Every line also goes to the one team Discord channel,
tagged with its project (`[arenacoach] 🟡 Started · ...`, `[pantryessentials] ...`)
so people can tell projects apart. Sessions read the board on GitHub (a
Discord webhook can only post), so both say the same.

**Only work headed to main/prod** (Greg, 2026-12-10): post for tasks that
will ship through a pull request into the default branch, and for merges and
deploys. Leave out experiments, previews and personal or feature branches
that won't be merged to main, and PRs into any other branch (the script
skips a line whose PR doesn't target the default branch). If a task turns
out to stay off main, post `⏸ Stopped` with why.

**Project tag:** the first line of `.work-board-tag` at the repo root, else
the repo name in lowercase. `.sss-brain/work-board-post.sh --tag` prints it.
Pick a short tag people say out loud (`arenacoach`, not `mtgarenacoach`).

## Process
1. **Check before starting.** Find the board
   (`gh api "repos/{owner}/{repo}/issues?labels=work-board&state=open"`), read
   its latest comments (last page of `issues/{n}/comments?per_page=100&page=N`)
   and the open pull requests (`pulls?state=open`). Only this project's lines
   count: skip any line tagged with another project. If anyone started the same
   or overlapping work and hasn't posted Done or Stopped, tell the person who
   asked, name it, and wait for their call before building. A Started line
   older than a day with no PR is probably stale: say so rather than block.
2. **Post every line with** `.sss-brain/work-board-post.sh "<line>"`. It adds
   the project tag, comments on the board and posts to Discord when
   `DISCORD_WORK_WEBHOOK` is set in the environment. Write the line without
   the tag. One line each, only when it changes:
   - `🟡 Started · <who asked> · <the task in plain words> · branch <branch>`
   - `🔴 Blocked · <who> · <task> · waiting on <what>` / `🟢 Unblocked · <who> · <task>`
   - `🔵 PR opened · <who> · <task> · <PR link>`
   - `✅ Merged · <who> · <task> · <PR link>`, or `✅ Done · <who> · <task>` without a PR
   - `⏸ Stopped · <who> · <task> · <why>` (dropped, replaced, or handed off)
   - `🚀 Deployed · <what went live> · <short commit> · <session or machine>`: posted by
     every deploy path itself (a local deploy script, a manual workflow) only
     after the deploy succeeds, so Merged means "on main" and Deployed means
     "live". A deploy path that doesn't post yet gets that step when you touch it.
3. **No board yet:** create the label (`labels`, name `work-board`) and an
   issue titled "Work board: who's working on what" with that label and the
   line formats above. If the repo name isn't the name people use, add
   `.work-board-tag` with the short name in the same change.
4. **Discord skipped?** The script says so. Ask the person once to add the
   channel's webhook URL as the `DISCORD_WORK_WEBHOOK` environment variable
   in the Claude environment's settings, and `discord.com` to its allowed
   hosts. Never write the URL into a file, commit, PR, comment or memory.
   For a deploy script on someone's computer, the variable must be in the shell
   that runs it (an `export` in their shell profile, which they add themselves);
   in a manual workflow it's a repository secret. Without it the deploy still runs and says
   Discord was skipped.

## Output
In your reply, say in one line what the check found (no overlap, or what
overlaps) and whether Discord got the post.

## Constraints
- Plain words a teammate understands without the thread.
- Never put secrets, auth codes, customer or player data in a line.
- Don't edit or delete other people's lines; post a new one.
- A project's own CLAUDE.md can name its board issue and add rules; it wins.
