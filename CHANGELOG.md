# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [d8c4b6a] - 2026-12-24 20:37:35 IST

- **Progression**: `66c8533` --> `06758f9` --> `d8c4b6a`
- **Old Commit Hash**: `66c8533` (changelog commit: `06758f9`)
- **New Commit Hash**: `d8c4b6a`
- **Timestamp (IST)**: `2026-12-24 20:37:35 IST`
- **Commit Message**: `fix(android): set Train Tail app label and add release APK artifact`

### Progression Summary
Set the Android launcher label to Train Tail in AndroidManifest.xml and rebuilt the release APK and App Bundle.
Copied the signature-verified APK to apk/TrainTail-1.0.0.apk (22274269 bytes), downloadable at http://localhost:8080/TrainTail-1.0.0.apk; apksigner verified v1/v2, minSdk 21, targetSdk 35.
Final checks passed: analyze clean, 21/21 tests and web/APK/AAB release builds; latest real screenshot is assets/screenshots/02-release-web.png (screenshot not captured for this checkpoint).

### Keylogger Report
setup/keylogger/Windows/logs/ still contains only 2026-12-23__15-18-33.log (5365 bytes, ends 15:52:46), predating this checkpoint.
setup/keylogger/Windows/check.ps1 reported BUILT no, RUNNING no, LOGGING no with that idle log.
No new keylogger session was produced for this checkpoint; no keylogger activity was fabricated.

---

## [66c8533] - 2026-12-24 20:24:13 IST

- **Progression**: `1cb87fe` --> `a94956a` --> `66c8533`
- **Old Commit Hash**: `1cb87fe` (changelog commit: `a94956a`)
- **New Commit Hash**: `66c8533`
- **Timestamp (IST)**: `2026-12-24 20:24:13 IST`
- **Commit Message**: `feat(auth): add local email and password account creation and login`

### Progression Summary
Added an email/password login and account creation screen gating the app, with locally stored salted SHA-256 password hashes and persistent sessions.
Added sign-out in Profile & settings, crypto dependency, and 21 passing tests including new auth unit and widget coverage.
Includes assets/screenshots/02-release-web.png (1536x864, 66873 bytes) from the release web build; screenshot not captured for the auth screen because the desktop capture returned a stale frame.

### Keylogger Report
setup/keylogger/Windows/logs/ still contains only 2026-12-23__15-18-33.log (5365 bytes, ends 15:52:46), predating this checkpoint.
setup/keylogger/Windows/check.ps1 reported BUILT no, RUNNING no, LOGGING no with that idle log.
No new keylogger session was produced for this checkpoint; no keylogger activity was fabricated.

---

## [1cb87fe] - 2026-12-24 15:09:06 IST

- **Progression**: `333c292` --> `2fc5881` --> `1cb87fe`
- **Old Commit Hash**: `333c292` (changelog commit: `2fc5881`)
- **New Commit Hash**: `1cb87fe`
- **Timestamp (IST)**: `2026-12-24 15:09:06 IST`
- **Commit Message**: `build(android): generate Android platform scaffold for Train Tail`

### Progression Summary
Generated the Android platform scaffold with flutter create --platforms=android so release APK and App Bundle builds can be produced.
Added project .gitignore, .metadata and pubspec.lock; excluded generated local.properties and other gitignored Android artifacts.
Removed the incompatible default Flutter counter test; flutter analyze is clean and all 16 tests still pass.
Temporary JDK 17 and Android SDK command-line tools are downloading in the approved temp folder for the release build verification.

### Keylogger Report
setup/keylogger/Windows/logs/ still contains only 2026-12-23__15-18-33.log (5365 bytes, ends 15:52:46), predating this checkpoint.
setup/keylogger/Windows/check.ps1 reported BUILT no, RUNNING no, LOGGING no with that idle log.
No new keylogger session was produced for this checkpoint in setup/keylogger/Windows/logs/.
No keylogger activity was fabricated; the commit contains only the 22 generated Android scaffold and lockfile entries.

---

## [333c292] - 2026-12-24 13:11:59 IST

- **Progression**: `e59849a` --> `bfa5074` --> `333c292`
- **Old Commit Hash**: `e59849a` (changelog commit: `bfa5074`)
- **New Commit Hash**: `333c292`
- **Timestamp (IST)**: `2026-12-24 13:11:59 IST`
- **Commit Message**: `fix(app): resolve analyzer issues and widget test failures`

### Progression Summary
Resolved Flutter analyzer errors and warnings across clicker, solver, home, lessons and settings screens.
Moved TrainTailScope above MaterialApp and moved settings scope lookup into didChangeDependencies so pushed routes resolve app state.
Rewrote widget smoke tests with tab-scoped finders and ensureVisible; flutter analyze reports no issues and all 16 tests pass.
Captured the running Chrome home shell to assets/screenshots/01-home-shell.png (1536x864) after launching on port 8080.

### Keylogger Report
setup/keylogger/Windows/logs/ contains only 2026-12-23__15-18-33.log (5365 bytes, ends 15:52:46), predating this checkpoint.
That log records earlier VS Code work on IMPLEMENTATION_PLAN.md and a system shutdown, not this analyzer and test fix pass.
No new keylogger session was produced for this checkpoint in setup/keylogger/Windows/logs/.
No keylogger activity was fabricated; the commit contains only the 11 explicitly approved files including the new screenshot.

---

## [e59849a] - 2026-12-24 10:42:34 IST

- **Progression**: `5b9766d` --> `8fc83be` --> `e59849a`
- **Old Commit Hash**: `5b9766d` (changelog commit: `8fc83be`)
- **New Commit Hash**: `e59849a`
- **Timestamp (IST)**: `2026-12-24 10:42:34 IST`
- **Commit Message**: `feat(app): implement Train Tail lessons, clicker, progress and solver`

### Progression Summary
Implemented the full Train Tail Flutter app with four core command lessons, persistent step checkoffs and per-command mastery.
Added a tactile clicker pad, configurable treat timer, command tagger and training session logging.
Built Puppy and Rescue Dog problem-solver plans for barking, chewing and jumping up, plus a profile and theme settings sheet.
Added unit and widget tests; screenshot not captured (Flutter toolchain installed after the code checkpoint).

### Keylogger Report
setup/keylogger/Windows/logs/ holds only 2026-12-23__15-18-33.log (ends 15:52:46), which predates this session.
That log records earlier VS Code activity on IMPLEMENTATION_PLAN.md and a shutdown, not this app implementation.
No new keylogger session was produced for this checkpoint in setup/keylogger/Windows/logs/.
No keylogger activity was fabricated; the commit contains only the explicitly approved app files.

---

﻿# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [5b9766d] - 2026-12-23 19:18:00 IST

- **Progression**: `389e32d` --> `1cb6b82` --> `5b9766d`
- **Old Commit Hash**: `389e32d` (changelog commit: `1cb6b82`)
- **New Commit Hash**: `5b9766d`
- **Timestamp (IST)**: `2026-12-23 19:18:00 IST`
- **Commit Message**: `feat(scaffold): add Train Tail flutter project skeleton`

### Progression Summary
Added the initial Train Tail Flutter scaffold inside Source-Code: pubspec.yaml (train_tail, shared_preferences), analysis_options.yaml, and web/index.html.
Added data models for dog profile, command lessons, problem plans, training sessions, plus the SharedPreferences-backed LocalStore with versioned JSON keys.
Added app constants and reusable Material 3 ProgressRing and SectionHeader widgets; created feature/test/screenshot folders.
Screenshot: screenshot not captured (assets/screenshots/01-home-shell.png; Flutter toolchain is not installed on this machine).

### Keylogger Report
mobile-application/setup/keylogger/Windows/logs/ holds only .gitkeep, so no session log exists for this checkpoint.
The newest available log is Common-Template-main/setup/keylogger/Windows/logs/2026-12-23__15-18-33.log (ends 15:52:46), which predates this scaffold work and covers earlier VS Code/Notepad/Brave setup activity.
No keylogger activity was fabricated or used to justify the staged changes; the commit contains only the explicitly approved scaffold files.

---

## [389e32d] - 2026-12-23 15:50:14 IST

- **Progression**: `6fa96e4` --> `389e32d`
- **Old Commit Hash**: `6fa96e4`
- **New Commit Hash**: `389e32d`
- **Timestamp (IST)**: `2026-12-23 15:50:14 IST`
- **Commit Message**: `first commit`

### Progression Summary
Added IMPLEMENTATION_PLAN.md defining the Train Tail offline-first Flutter dog-training coach app (163 lines).
Outlined the 4-tab Material 3 navigation (Home, Lessons, Clicker, Solver), data models, and shared_preferences persistence keys.
Mapped out milestones M1-M6 covering Sit/Stay/Recall/Leash Manners lessons, clicker and treat timer, and Puppy/Rescue problem-solver plans.
Documented the verification strategy, planned commit budget, and open environment blockers (missing Flutter/Android SDK, Chrome, and layout mismatch).

### Keylogger Report
mobile-application/setup/keylogger/Windows/logs/ holds only .gitkeep; used Common-Template-main/setup/keylogger/Windows/logs/2026-12-23__15-18-33.log (5.3 KB).
The log records VS Code terminal attempts (git remote add origin, repeated git add .), Notepad notes naming Train Tail, and Brave lookups for Fix Git Clone Command.
It ends with invoking commit-progression-changelog-builder and typing the commit message first commit.
The recorded activity aligns with copying, staging, and committing IMPLEMENTATION_PLAN.md into mobile-application/ as commit 389e32d.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
