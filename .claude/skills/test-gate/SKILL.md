---
name: test-gate
description: Check a change with checks sized to it - a quick pass while building (touched tests, typecheck or analyzer) and a release pass before a deploy, publish or merge that deploys (full suite once, production build, and only the browser, contrast, store or design checks the diff can affect). Use before pushing or shipping a change, and to decide which checks a change needs; the tester agent follows it.
---

# Test Gate Skill

## Objective
Catch what broke before anything builds on it or it reaches users, with the
fewest checks that can do that. Every check reports its command and result;
"looks fine" is not a result.

## Rules
- Read-only: never edit code or tests to make them pass.
- Judge a step by its own exit code, never through a pipe:
  `npm test > /tmp/test.log 2>&1; echo "exit $?"`, then grep the file for
  totals and failures (standards, Testing). Nothing is
  pushed on a run that wasn't exit 0.
- The full suite runs once per change, at the end; a pass already reported at
  this exact commit counts.
- A check that can't run (missing SDK, tool or credential) is reported as
  BLOCKED with what's missing, never as passed.
- **Actions out of minutes** (jobs not started: "payments have failed or your
  spending limit needs to be increased"): don't wait or retry. Run the checks
  here (Flutter: `flutter-on-demand.sh`), deploy from here or the owner's machine
  via Remote Control (`firebase-cli-login-in-cloud-sessions.md`), merge on those.

## Size the pass
Run what the diff can break, nothing more; sweeps (every route, theme and known
failure) are for large or risky releases and sweep requests. The project's map
in the tester's notebook, `docs/agents/tester.md`, wins over this table.
| The diff | Checks |
|---|---|
| Docs, notes, lessons, brain files | Read it back; no suite, no waiting on CI or deploys |
| Copy, or one existing component (a banner, a switch) | Touched tests; full suite once; one screenshot of it |
| A new or changed text color, or the surface behind text | The above, plus contrast for that color in both themes on its surfaces |
| Layout or CSS class changes | The above, plus web-check at 320/390 on the routes that use it |
| Shared code (models, services, tokens, routing), a new screen | Release pass on the affected routes; production build |
| Sign-in, payments, rules, a store upload | Full release pass, every known failure for the stack |

## Quick pass (while building, a minute or two)
1. **What changed:** `git diff --name-only <base>` (or the files the builder
   reported). Map them to their area: feature folder, service, rules, functions.
2. **That area's tests:** the matching test files (Vitest:
   `npx vitest run <paths>`; Flutter: `flutter test <paths>`), then the
   typecheck or analyzer (`npx tsc -b` / `flutter analyze`).
3. **Known failures for that area** (table below): run each matching check.
4. **Full suite** once, when the step is the last before the push.

## Release pass (before any deploy, publish, or merge that deploys)
1. Full test suite and the production build, unless already reported as
   passing at this exact commit.
2. The known failures the diff can touch (every one for the stack only on the
   table's last row).
3. **Web:**
   - `node .claude/skills/test-gate/scripts/web-check.mjs <dist> --routes-file <routes.txt>`
     checks routes at 320 and 390px for sideways overflow and console errors (the affected routes; all of them for a new screen or shared layout).
   - Keep the routes file in the project (e.g. `scripts/routes.txt`).
   - A changed landing page: the Landing pages row below.
   - Changed motion: it honors `prefers-reduced-motion`.
4. **Flutter** (no SDK in cloud sessions by default):
   - **CI first.** Flutter repos run `flutter analyze` and `flutter test` on
     every pull request (`.sss-brain/templates/flutter-ci.yml`). Push, open
     the pull request, then read the result once:
     `.claude/skills/test-gate/scripts/ci-checks.sh <owner/repo> <sha>`
     (PASS / FAIL / PENDING / NONE). No Flutter CI is a finding.
   - **In-session, only to loop on a failing test:**
     `eval "$(.claude/skills/test-gate/scripts/flutter-on-demand.sh)"` (~45 s).
   - Before any store upload: the `release-prep` checklist.
5. **Firebase:** rules tests in the emulator with real-size documents; functions unit tests.

## Known failures (check these; the lesson says why)
| Area | Check | Lesson |
|---|---|---|
| Any shell step | exit code read per step, output to a file, never judged through a pipe | standards (Testing) |
| Tests with dates | fixed clock, UTC dates, passes in another `TZ` | standards (Testing) |
| Test runner | the suite's own exit code is 0, not only "N passed"; no stray `*.test.*` scripts | `testing-selftests-outside-runner-globs.md` |
| Web layout | web-check at 320/390; hidden tables wrapped in a hidden div; a new item in a crowded bar readable at 320 | `web-hidden-table-stretches-page.md`, `web-crowded-bar-items-get-squeezed.md` |
| Web CSS | new class names grepped first; pages sharing names screenshotted | `web-css-class-names-collide.md` |
| Web color | only when a text color or the surface behind text changes: measured in both themes on each surface (4.5:1 small text) | `web-contrast-both-themes-both-surfaces.md` |
| Vitest config | a test that reads CSS isn't vacuous: with `css: false`, `?raw` CSS imports are empty | `testing-vitest-css-raw-empty.md` |
| Web hosting | hash routes, relative assets, storage in try/catch, cache headers | `web-static-hosting-routes.md`, `debugging` |
| React | no ref or state writes during render; effects clean up; services through the container | `app-architecture`, `code-review` |
| Landing pages | Taste Engine ship gate passed; no open `lookup_slop` flags; P1/P2 brand-adherence fixes done when matching a brand | `web-landing-pages-taste-engine.md` |
| Flutter | data loaded before screens read it; explicit Firebase options; copied query maps; no exact package pins | standards (Flutter, Dependencies), `debugging` |
| Firestore rules | evaluation limit with real-size documents | `app-architecture`, `write-tests` |
| AI prompt or context | one question from outside the page's context (another format, no deck), asked of the live function | none yet |

Lessons: `.sss-brain/lessons/INDEX.md`. A failure seen twice gets a row; once
its check is a standard or automated test, the row points there and the lesson goes.

## Report
```
Test gate: <quick|release> pass on <what> — PASS | FAIL | BLOCKED
- [PASS] <check>: `<command>` → <one-line result>
- [FAIL] <check>: `<command>` → <what broke, where, how to reproduce>
         known: <lesson file> | new: <drafted lesson title, one line>
- [BLOCKED] <check>: <what's missing>
Next: <what the builder should fix first>
Sizing: caught <checks that found something> · unneeded <checks that ran without need> · map: <row to add or change, or "no change">
```
One line per check; no output beyond the failing lines. The coordinator writes
the map change to the notebook.
For a **new** failure, draft a lesson in the `sss-lessons` format; the
coordinator writes it to `.sss-brain/lessons/`.
