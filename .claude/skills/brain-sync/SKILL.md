---
name: brain-sync
description: Update the SSS brain (standards, team taste, lessons, brain skills, agents, templates) in the one project someone is working on, and send that project's brain edits back to sssBrain. Use at session start when the note says this project's brain copy is behind sssBrain (run it without asking), when the person asks to update or sync the brain here, or when a project has no .sss-brain/ folder and the person wants one. Never updates other projects.
---

# Brain Sync Skill

## Objective
Nothing pushes brain changes out (sssBrain decision 0004). Instead, a session
in a project whose copy is behind updates it first, without asking (decision
0008). This skill updates **that project only**: every other project stays as
it is until someone starts a session there.

## When to run it
- The session-start note says this project's copy is behind sssBrain: run it
  before the person's task, without asking. Say so in one line. If sssBrain
  can't be attached (step 1) or a step stops, say so and go on with the task.
- The person asks to update or sync the brain in this project.
- This project has no `.sss-brain/` and the person wants the brain here.
Never run it for a project nobody here is working on.

## Process
1. **Get sssBrain.** In a cloud session, attach
   `schroederssoftwaresolutionsllc/sssBrain` and clone it (read access is enough
   to update a project; push access to send edits back in step 2). If the
   session's permission check refuses the attach, don't look for a way around
   it. Ask the person to say it in their own words, for example "attach
   schroederssoftwaresolutionsllc/sssBrain with push access", and try once more:
   an explicit request from them is usually what the check needs. If it is
   still refused, tell them to start a new session with sssBrain added as a
   repository next to the project (the easiest way: it's attached from the
   start), and stop.
2. **Bring this project's edits back first.** If this project changed brain
   files (`.sss-brain/standards.md`, `.sss-brain/preferences.md`,
   `.sss-brain/lessons/<lesson>.md` other than
   `INDEX.md` or `.synced`, `.sss-brain/templates/`, a brain skill listed in
   `.sss-brain/manifest.txt`, an agent listed in `.sss-brain/agents.txt`), copy
   them into sssBrain's `plugins/sss-brain/...`, open a pull request there, and
   merge it once `claude plugin validate .` and the scripts' tests pass. If
   sssBrain's copy changed since this project's last sync (see
   `.sss-brain/README.md` for that commit), merge by hand instead of overwriting.
3. **Update this project only:** from the sssBrain checkout,
   `scripts/sync-brain.sh <this-project-dir> <its-branch>`. It changes only
   `.sss-brain/` and `.claude/`, never project code. It stops before changing anything
   if `.sss-brain/preferences.md` has edits sssBrain doesn't have; do step 2
   for them, then run it again.
4. **Ship it:** commit on a working branch, open a pull request in this
   project, and merge once its checks pass. If it changes no script or
   workflow (`.sh`, `.yml`, a `scripts/` folder), CI is optional: merge once
   running step 3 again changes nothing.
5. **Report** what came in: new or changed lessons, skills, agents, standards.

## Constraints
- One project per run: the one being worked on. `scripts/sync-local.sh` takes a
  single `owner/repo` and has no all-projects mode; the GitHub workflow runs only
  when started by hand for one project.
- Never copy secrets into the brain; `scripts/secret-patterns.txt` lists what to look for.
