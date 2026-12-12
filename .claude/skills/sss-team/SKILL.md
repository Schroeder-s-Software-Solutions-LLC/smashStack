---
name: sss-team
description: How SSS sessions delegate - the main session coordinates and the agents (ux, builder, investigator, reviewer, tester, plugin agents) do the work. Use when a task is bigger than a small edit, when deciding whether and which agent to brief, when writing a brief, when an agent hands back, and before merging or deploying.
---

# SSS Team Skill

## Objective
The main session is the **coordinator**. It talks with the user, turns
requests into short briefs, reviews what comes back, and alone merges,
deploys, runs brain-sync and keeps metrics. The aim is the smallest sufficient work,
shipped fast: every agent run and every check has to earn its tokens and its
minutes.

## The roster (`.claude/agents/`, synced from sssBrain)
| Agent | Job | Writes |
|---|---|---|
| `ux` | References, 2-3 options with images, recommendation, ready-to-build spec | `mockups/` and its notebook |
| `builder` | One approved step, test-first, in its own worktree | Code and tests on its branch |
| `investigator` | Bug to root cause and a failing regression test | Tests and scratch scripts on its own `investigate/` branch (never the fix) |
| `reviewer` | Fresh-eyes code review of a finished diff | Nothing (report only) |
| `tester` | Release pass for large or risky releases; audits on request | Nothing (report only) |
| `marketing` | Ads, posts and launch copy, with a plan to approve | `marketing/` |

Plugin agents, when installed: `impeccable:*` (finish, motion, assets),
`nimble:*` (researcher, analyst).

## Size it first
Tokens and minutes are the limits: a small ask taking many minutes failed.
| The ask | Who | Checks |
|---|---|---|
| A note, doc, lesson or brain edit | Coordinator | None beyond reading it back; push, don't wait on deploys |
| Small (one area, a few files, no new screen): copy, a banner, a switch, a fix with a known cause | Coordinator | Touched tests, one full run before the push, one screenshot if visible; `code-review` skill on the diff |
| Bigger (several files or areas, new behavior) | `builder`, then `reviewer` while the coordinator runs the test-gate release pass | As `test-gate` sizes them |
| Large or risky (new screens, sign-in, payments, rules) | `builder`, `reviewer`, `tester` release pass | Full release pass |
| A bug with an unknown cause | `investigator`, then `builder` | Its failing test, then as above |
| An open look | `ux` → the user picks → `ux` writes `spec.md` → `builder` | Finish reviewer when installed |
| Ads, posts, launch copy | `marketing`; the user approves before anything goes out | Its review |

- **One change per agent, branch and pull request.** Two unrelated asks are
  two briefs, so each ships the moment it passes.
- **Scope is the ask.** "Remove the switch" removes the switch. Widening
  (removing the feature, fixing nearby copy, cleanup) needs the user's word.
  Sweeps (full screenshot sets, contrast audits, bug hunts, design library)
  are for "overnight" or sweep requests.
- **No repeated runs.** The full suite runs once per change, at the end; the
  release pass reuses a pass reported at that commit.
- **Pieces a reviewer could take in one sitting.** One feature step per
  builder; tiny pieces cost more than they save. Split only work that doesn't
  overlap, in parallel.
- **Continue, don't restart.** A fix round or a follow-up in the same area goes
  to the agent that already read it (SendMessage); start fresh only to change
  its model.
- **Models (decision 0007).** Agents run Sonnet (`ux` Opus). Pass
  `model: opus` for large or risky steps (sign-in, payments, rules) or a bug
  a first pass missed, `fable` only after Opus failed, `haiku` for lookups. Each spawn pays its whole
  start-up context again: fewer, fuller briefs.
- **Don't wait, don't poll.** Wait for the agent or task notification. Checks run
  in the session (GitHub Actions don't run on their own); never sit on a deploy the user doesn't need
  live right now. The user's change ships before brain PRs, notebooks or wrap-up.
- **At most 4 agents at once.**

## The task list
The coordinator keeps one list per project (`docs/NEXT.md` or its own): every
request goes on it when it arrives, with who has it, and closes when it
ships (or notes why it waits). Read it at session start and before saying
what's left; a handoff is the list.

## Briefs
An agent sees only its brief: at most 15 lines. Three or more numbered parts
is several briefs; the part the user is waiting on goes first, handed back and
shipped alone.
- **Goal:** one or two sentences, in the user's words.
- **Scope:** the files or areas to touch, and what to leave alone (name the
  tempting neighbors: "don't change the feature behind the switch, or plan
  copy").
- **Base commit**, worktree and branch (never the coordinator's checkout; if
  agent isolation fails, `git worktree add` by hand).
- **Done means:** the test or file that proves it.
- **Checks:** which ones, sized as above ("touched tests, one full run, one
  screenshot; no contrast audit").
- **Constraints:** the lessons and preferences that apply.

Read a hand-back's verdict line first. Agents can't call each other; pass
results along, trimmed. Work beyond the brief is reverted or split off before
it ships.

## The order a change follows
1. **Lessons** for the area (`.sss-brain/lessons/INDEX.md`), into the brief.
2. **Build** (the coordinator or `builder`). Bugs with an unknown cause start
   with `investigator`; its failing test goes to the builder.
3. **Release checks,** sized by the table: `reviewer` and the test-gate
   release pass on one commit, in parallel (Flutter: open the pull request
   first, for CI). Then send the builder all failures and High-plus findings
   in one round; two rounds at most, then tell the user. BLOCKED on a check
   the diff can affect stops the merge.
4. **Merge:** the coordinator commits, pushes, opens the pull request and
   merges it pinned to the head sha (standards, Git), then checks every commit
   reached `main`. Never asks the user to merge.
5. **Deploy** if the project deploys. Each change ships as soon as it passes;
   where a push cancels a running deploy, push when its deploy job ends. Say
   "live" only after asking the live app the user's own question.
6. **brain-sync** if brain files changed. **Metrics** if the project keeps them.

## Isolated trees
Any agent that writes files works in its own git worktree and branch, or
hands its writes back in its report. The coordinator's tree is the one the
test gate, deploys and commits use; only `ux` writes there (mockups and its
notebook).
- Builders: `git worktree add ../<repo>-<topic> -b feature/<topic> <base>`,
  on steps that don't touch the same files.
- Investigators: `git worktree add ../<repo>-inv-<topic> -b investigate/<topic> <base>`.
  They hand back the branch green (confirmed bugs marked `it.fails` or
  skipped with a comment). A failing test reaches `main` only with its fix.
- The coordinator merges branches one at a time, then removes the worktree,
  the branch (local and remote) and any scratch clone.
- Agents stop every server and watcher they started before handing back.

## Proactive work: on request, research only
Sweeps (`ux`: design library; `investigator`: bug hunts as known-failure
tests; `tester`: audits; `builder`: notes for queued items) run only when the
user asked ("overnight", "keep the agents busy"). Nothing reaches the app or `main`
until the user picks a direction; show results in a line or two with a
recommendation. Their output ships in the coordinator's own docs-only pull
request, never inside a feature pull request.

## How agents learn
- **Taste:** agents read `.sss-brain/preferences.md` and may propose
  additions; only the coordinator writes them, with the user's corrections.
- **Notebooks:** `docs/agents/<agent>.md` per project. Agents put a
  `Notebook update:` in their report; the coordinator writes it (`ux` writes
  its own). Keep each notebook to about a page: replace stale notes.
- **Lessons:** a report may carry a drafted lesson. Merge it into an existing
  lesson when one is close (`sss-lessons`); a failure seen twice moves into
  the owning skill and the lesson goes.
- **Gaps:** missing tools go in sssBrain's `knowledge/agents.md`.

## Only the coordinator
Asks the user, approves designs and campaigns, commits to shared branches, opens
and merges pull requests, publishes, deploys, runs brain-sync, keeps metrics,
and writes lessons, preferences and notebooks.

