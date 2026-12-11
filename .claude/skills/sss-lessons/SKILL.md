---
name: sss-lessons
description: Look up and record lessons learned across SSS projects (pitfalls with a known cause and fix in Firebase, store releases, builds, Flutter, React/Vite web, tests, CI and tooling). Use when starting work in an unfamiliar area or debugging something that may have happened before, and when a change or a user correction taught something reusable that should be recorded, merged into an existing lesson, or retired.
---

# SSS Lessons Skill

## Objective
Reuse what earlier SSS work already learned, and record new lessons so every
project benefits from them.

## Where lessons live
The brain's `lessons/` folder: `.sss-brain/lessons/` in an SSS project,
or `plugins/sss-brain/lessons/` in sssBrain. In a project, `INDEX.md` there lists
every lesson by topic; it is generated, so never edit it. Where there is no
`INDEX.md`, list the folder: file names start with the topic.

## Using lessons
1. Read `INDEX.md` and open the lessons whose topic or title matches the task.
2. Apply them. If a lesson turns out to be wrong or outdated, fix it (below).

## Recording a lesson
Do this before the push, when a change taught something that applies beyond
this one task. Most changes teach nothing new; then skip it.

1. **Merge before adding.** Read `INDEX.md`. If a lesson covers it or sits
   next to it (same cause, same area), update that file (sharpen it, add the
   project, change `updated`), keeping it under the limit by cutting what the
   new case makes redundant.
2. **Otherwise add** `lessons/<topic>-<short-slug>.md` (lowercase, hyphens), using
   the format below. One lesson per file, at most 1,500 characters.
3. **Include it in the same push** as the change. Then offer to run the brain-sync
   skill, which sends it to sssBrain; other projects get it when someone working
   on them updates their brain.
4. **Promote, then delete.** If every session must follow it, it becomes one
   line in the standards (brain-update skill); if it's a check, a row or step
   in the owning skill. Once the standard or skill says the same thing, delete
   the lesson: one home per fact.

## Pruning
The brain holds at most 30 lessons (`scripts/test-brain-size.sh` in sssBrain).
Whenever you add one, look at the same topic's lessons and retire or merge
any that is now a standard or skill step, a duplicate, or about code or a
tool that no longer exists. Deleting a lesson file is how it's retired; the
next brain-sync removes it from projects.

## Format
```
---
title: <one sentence: the lesson itself>
topic: <firebase | ios-build | android-build | store-release | ads | purchases | flutter | testing | ci-cd | web | flutterflow | tooling | other>
projects: [<repo>, ...]
updated: <YYYY-MM-DD>
---
**Problem:** what went wrong or was slow, in one or two sentences.
**Fix:** what to do instead. Concrete: file names, settings, commands.
**Why:** the root cause, so it can be recognized next time.
**Seen in:** repo and file or commit (no secrets).
```

## Constraints
- Never include secrets, keys, tokens, customer data, personal information,
  or more than a few lines of code.
- Write lessons for any SSS project, not only the one you're in.
- Don't edit `INDEX.md` or rename other lessons' files.
