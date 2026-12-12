# SSS team standards (sss-brain)

Schroeder's Software Solutions builds Flutter apps (iOS, Android, web, and
desktop) on Firebase, with RevenueCat for purchases and AdMob for ads.
Older apps started in FlutterFlow; new hand-written apps follow mtgArenaCoach
(app-architecture skill). Web projects (React, Vite) keep the same intent; see
the `web-*` lessons. A project's own CLAUDE.md overrides this.

## Working approach
- First read the project's CLAUDE.md, docs/ARCHITECTURE.md if present, and the code being changed.
- Before a task, check the work board for overlap; post Started, changes, the end and each live deploy there (work-board skill; all mirrored to Discord).
- Ask first when a wrong guess would be costly; otherwise make a reasonable call and state it.
- Match existing patterns; make the smallest change that solves the problem.
- Size the work and its checks to the ask: "remove the switch" removes the switch, not the feature behind it or nearby copy. Report other things you notice; don't do them. Wide sweeps (removing a capability, related cleanup, full screenshot sets, contrast audits) need an overnight or sweep request.
- Before listing a step as the user's to-do, check it's really needed (code, live behavior, what's configured); if it can't be checked, call it a check, not a task.
- Finish with what changed, how it was verified (or not), risks, and any new dependency, public API change or deleted file.
- Delegation-first: the main session coordinates (talks with the user, briefs agents, up to 4 at once, reviews, and alone merges, deploys and runs brain-sync) and builds small changes itself. One change per agent and per pull request, so each ships alone. The `sss-team` skill has the roles and order; run it without pausing between steps, then report.

## Growing the team brain
The brain lives in every project: `.sss-brain/` (standards, team taste in `preferences.md`, lessons, templates), the skills in `.sss-brain/manifest.txt` and the agents in `.sss-brain/agents.txt`. A copy behind sssBrain is synced at session start without asking (brain-sync skill). Never change another project's code, branches or pull requests unless someone working on it asks.
- Before pushing a change, ask: did it teach something reusable across SSS projects (a pitfall, a root cause, a user correction that applies beyond the task)? Most changes don't; then do nothing.
- If it did, record it in the same commit without asking (sss-lessons skill) and mention it in your summary. A rule every session must follow goes in `.sss-brain/standards.md`, a workflow step in its brain skill (brain-update skill).
- The brain gets better, not bigger: update or merge into what's there before adding, and delete a lesson once a standard or skill step says the same.
- Never put secrets, keys, customer or personal data, or large code excerpts in the brain. Don't edit generated files (`lessons/INDEX.md`, `.sss-brain/README.md`).

## FlutterFlow projects
- `lib/flutter_flow/` means the project came from FlutterFlow; its CLAUDE.md says whether it is still synced.
- While synced, each export overwrites generated code (`lib/flutter_flow/`, pages, components, `backend/schema`). Hand-written logic goes in `lib/custom_code/` or `lib/services/`, or the change belongs in FlutterFlow.
- FlutterFlow export commits stay separate from hand-written changes.

## Flutter and Dart
- `flutter analyze` passes with no new issues; code is `dart format`ted; lints from `flutter_lints`.
- Hand-written apps: `lib/core/` (models, services, config, pure logic) and `lib/features/<feature>/` (screens and widgets). Pure logic has no Flutter imports.
- Every backend-facing service is an abstract class with a real implementation and a fake (in-memory/noop), wired in one services container and provided with Provider. Widgets never call Firebase, RevenueCat, or HTTP directly.
- Platform-specific code uses conditional imports (`_io.dart` / `_web.dart` / `_stub.dart`), not `Platform` checks scattered through widgets.
- Data a screen depends on loads before the UI reads it (controller init or `FutureBuilder`), never fire-and-forget from `main`.
- Firebase is initialized with explicit options (`DefaultFirebaseOptions`).
- Use `const` where possible; dispose controllers and subscriptions; never notify listeners during teardown.
- Free text from users or external sources goes through the shared sanitizer before display and writes.
- Dates and resets use UTC on the server; anything shown to a user uses their local time. Release notes store when they shipped as a UTC instant and show it in the user's time zone, never a hand-written date.

## Dependencies
- Prefer packages already in use; a new one needs a reason and active maintenance.
- Caret versions (`^1.2.3`); pin exactly only to work around a break, with a comment why.
- After upgrades, run on every platform the app ships.

## Firebase backend
- Rules default to deny. Never `if true` on writes or user data. User data lives under `users/{uid}`, owned by that uid.
- Writes are validated: `keys().hasOnly([...])`, types, size limits, `request.time` for timestamps. Entitlements, quotas, and counters are server-only fields.
- Admins come from an allowlist collection, never a client-set flag.
- Rules changes ship with rules tests (emulator) covering allowed and denied cases.
- Cloud Functions are TypeScript (Node 22, v2 API) with unit tests. Secrets (API keys, webhook auth) live in Secret Manager; paid APIs like Claude are called only from functions, with server-side quotas.
- Webhooks verify their auth header. Turn on App Check before a public launch for anything paid per call.
- Users can delete their own account and data in-app.

## Keys and secrets
- Never committed: keystores, `key.properties`, `.p8`/`.p12`, service-account JSON, `.env`, release env files. Commit a `.example` template.
- Firebase client config, RevenueCat public SDK keys, and AdMob IDs ship in the app and aren't secret; restrict API keys (Maps, browser keys) to the app in Google Cloud.

## Ads and purchases
- AdMob IDs live in one config class: Google sample IDs in debug, production IDs in release, empty production ID = ads off. iOS ads need an ATT prompt first.
- Purchases go through a subscription service with named entitlements; restore purchases works; entitlement checks fail closed. Paid UI (plans, prices, Remove Ads) is hidden from users who can't buy.

## Builds and releases
- Version is `major.minor.patch+build`; the build number rises for every store upload; bumps are their own commit.
- iOS minimum 15.0, identical in the Podfile, `project.pbxproj`, and `AppFrameworkInfo.plist`.
- Android: current AGP, Gradle, and Kotlin (`compilerOptions`), latest required target SDK, release signing from `key.properties`, no unused permissions.
- GitHub Actions never run on their own, so failed runs don't email the team: every workflow is `workflow_dispatch` only (no push, pull_request or schedule trigger) and runs only when someone asks. Checks, builds and deploys run in the session or on the owner's machine (test-gate); the Flutter version is pinned.
- Run the release-prep skill before every store submission.

## Testing
- New and changed logic gets tests: models, parsers, services, rules, quotas, entitlement and ad gating, game rules. Every bug fix gets a test that fails without it.
- Tests use the fakes from the services container, real-data fixtures, and no network. They pass in any time zone.
- UI that must work on phones and desktops is tested at several widths. Long audits and perf tests run separately from the main suite.
- Checks match the change (`test-gate` skill): the touched tests while working, the full suite once before the push, the release pass before a deploy. A text or docs change needs no screenshot set or audit.
- Never judge a run through a pipe: write the output to a file, check the exit code, then grep it.
- FlutterFlow-generated pages don't need tests; custom code does. Report tests as passing only after running them.

## Git and docs
- `main` stays releasable; work on `feature/…`, `fix/…`, or `chore/…` branches.
- One logical change per commit. Message: the area, then what changed in user-visible terms, e.g. "Ladders: both players confirm a manual result before it counts".
- Pull requests say what changed, why, and how it was tested on each platform. Run the code-review skill first.
- No Claude attribution in commits or pull requests: no `Co-Authored-By: Claude`, `Claude-Session` or "Generated with Claude Code" lines (owner's rule, 2026-12-04).
- Claude merges its own pull requests (in the project being worked on and in sssBrain) without waiting for the user, but only after tests and the build pass locally (and the release pass where a merge deploys). A failing check leaves it open, with the reason in the summary.
- Merge with the plain command on its own, pinned to the head: `gh api -X PUT repos/{owner}/{repo}/pulls/{n}/merge -f merge_method=merge -f sha=<head sha>` (no pipes, `--jq` or `&&`: the permission allowlist matches only that form). Then `git merge-base --is-ancestor <commit> origin/main` for each commit. Never ask the user to merge; if it's refused, say why.
- After a merge, don't wait on the deploy unless someone needs it live now; say it's on its way.
- Keep README, docs/ARCHITECTURE.md (data model) and the deployment checklist current with the change.
