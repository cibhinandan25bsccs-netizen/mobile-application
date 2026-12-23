# Train Tail — Implementation Plan

## 1. Goal

**Train Tail** is an offline-first Flutter dog-training coach designed to help dog owners raise well-behaved dogs using structured, step-by-step lessons for **Sit**, **Stay**, **Recall**, and **Leash Manners**.

- A built-in **clicker** and **treat timer** reinforce good behaviour in real time during practice sessions.
- **Progress is tracked per command** (step completion, logged practice sessions, mastery percentage, and streak).
- A **Problem-Solver** section delivers tailored, actionable plans for **Barking**, **Chewing**, and **Jumping Up** for both **puppies** and **rescue dogs**.

**Outcome:** Opening the app immediately gives owners access to guided lessons, a tactile clicker + treat timer, visible per-command training progress, and tailored behaviour-problem plans — all working offline with no login required.

---

## 2. Screens & Bottom Navigation

Bottom navigation uses a Material 3 `NavigationBar` with **4 tabs**:

| Tab | Screen | Purpose |
| --- | --- | --- |
| **Home** | `HomeScreen` | Dog profile banner, overall mastery ring, daily streak, "Continue Next Lesson" card, quick actions (Clicker / Treat Timer / Problem Solver), and recent session feed. |
| **Lessons** | `LessonsScreen` | Card list of the 4 core commands (**Sit**, **Stay**, **Recall**, **Leash Manners**) with difficulty tags, mastery progress bars, and quick status badges. |
| *(pushed)* | `LessonDetailScreen` | Step-by-step coaching flow (prep, cue, luring/shaping steps, common mistakes, tips), persistent step checkoffs, inline "Practice in Clicker" button, and rep logger. |
| **Clicker** | `ClickerScreen` | Large tactile clicker pad with visual pulse, click sound & haptic feedback, live click counter, optional command tagger, and a configurable **Treat Timer** (presets + custom countdown, pause/reset, completion alert). |
| **Solver** | `SolverScreen` | Problem-Solver hub with a **Puppy** / **Rescue Dog** stage toggle and cards for **Barking**, **Chewing**, and **Jumping Up**. |
| *(pushed)* | `SolverPlanScreen` | Root-cause overview, Do/Don't checklist, and multi-phase step-by-step action plan with persistent checkoffs and progress bar. |
| *(sheet)* | `ProfileSettingsSheet` | Edit dog name and stage (Puppy / Rescue), choose theme mode (Light / Dark / System), toggle clicker sound & haptics, and reset local progress. |

---

## 3. Data Model & Offline-First Persistence

All data is stored locally using **`shared_preferences`** as versioned JSON strings (zero network calls, no login, works cleanly on both Android and Web).

### Models (`lib/data/models/`)
- **`DogProfile`**: `name` (`String`), `stage` (`DogStage`: `puppy` | `rescue`), `dailyGoalMinutes` (`int`), `createdAt` (`DateTime`).
- **`CommandLesson`** & **`LessonStep`**:
  - `CommandId`: `sit` | `stay` | `recall` | `leashManners`
  - `CommandLesson`: `id`, `title`, `subtitle`, `difficulty`, `estimatedMinutes`, `cueWord`, `steps` (`List<LessonStep>`), `commonMistakes` (`List<String>`), `proTips` (`List<String>`)
  - `LessonStep`: `id`, `title`, `instruction`, `successCriteria`
- **`TrainingSession`**: `id`, `commandId`, `clicks` (`int`), `durationSeconds` (`int`), `completedAt` (`DateTime`), `source` (`lesson` | `clicker`), `note` (`String?`).
- **`ProblemPlan`** & **`PlanPhase`**:
  - `ProblemType`: `barking` | `chewing` | `jumpingUp`
  - `ProblemPlan`: `id`, `problemType`, `stage` (`puppy` | `rescue`), `title`, `summary`, `whyItHappens`, `dos` (`List<String>`), `donts` (`List<String>`), `phases` (`List<PlanPhase>`)
  - `PlanPhase`: `id`, `title`, `durationHint`, `actions` (`List<String>`)
- **Persisted State Keys (`LocalStore`)**:
  - `tt_dog_profile_v1` — `DogProfile` JSON
  - `tt_completed_lesson_steps_v1` — `Map<commandId, List<stepId>>`
  - `tt_completed_solver_actions_v1` — `Map<planId, List<actionKey>>`
  - `tt_training_sessions_v1` — `List<TrainingSession>` JSON
  - `tt_preferences_v1` — `themeMode` (`system` | `light` | `dark`), `clickerSoundEnabled` (`bool`), `clickerHapticsEnabled` (`bool`)

### Derived Metrics (computed in `TrainTailController`)
- **Per-command mastery %**: completed lesson steps / total steps (weighted bonus cue indicator once at least 1 practice session is logged).
- **Overall mastery %**: average mastery across all 4 commands.
- **Training streak (days)**: consecutive calendar days with ≥ 1 saved `TrainingSession` (or completed step).
- **Solver plan completion %**: checked actions / total actions for that problem & dog stage.

---

## 4. Theme & Project Structure

### Material 3 Theme (`lib/app/theme.dart`)
- **Seed Palette:** Deep coaching teal-sage primary (`#1E6F5C`), warm treat-amber secondary (`#E89B3C`), soft clay-neutral surfaces in light mode (`#F7F5F0`) and calm deep charcoal surfaces in dark mode (`#121716`).
- **Modes:** Full `light` and `dark` `ColorScheme.fromSeed` themes plus `ThemeMode.system` default (switchable in Profile & Settings).
- **Components:** Rounded cards (16–20px radius), high-contrast pill progress bars, generous touch targets (minimum 48dp; oversized circular pad for the clicker), clean Material 3 `NavigationBar`.

### Folder Structure (`Source-Code/lib/`)
```text
Source-Code/lib/
├── main.dart
├── app/
│   ├── app.dart                     # MaterialApp, ThemeMode wiring, 4-tab shell
│   └── theme.dart                   # Material 3 light + dark ThemeData
├── core/
│   ├── constants/
│   │   └── app_constants.dart       # App name, storage keys, timer presets
│   └── widgets/
│       ├── progress_ring.dart       # Reusable circular progress indicator
│       └── section_header.dart      # Consistent section title + optional action
├── data/
│   ├── models/
│   │   ├── command_lesson.dart      # CommandId, LessonStep, CommandLesson
│   │   ├── dog_profile.dart         # DogStage, DogProfile
│   │   ├── problem_plan.dart        # ProblemType, PlanPhase, ProblemPlan
│   │   └── training_session.dart    # SessionSource, TrainingSession
│   ├── seed/
│   │   ├── lessons_seed.dart        # Sit, Stay, Recall, Leash Manners content
│   │   └── solver_seed.dart         # Barking, Chewing, Jumping (Puppy & Rescue)
│   └── storage/
│       └── local_store.dart         # SharedPreferences JSON read/write wrapper
├── state/
│   └── train_tail_controller.dart   # ChangeNotifier managing all app state
└── features/
    ├── home/
    │   └── home_screen.dart
    ├── lessons/
    │   ├── lessons_screen.dart
    │   └── lesson_detail_screen.dart
    ├── clicker/
    │   ├── clicker_screen.dart
    │   └── treat_timer_controller.dart
    ├── solver/
    │   ├── solver_screen.dart
    │   └── solver_plan_screen.dart
    └── settings/
        └── profile_settings_sheet.dart
```

### Tests (`Source-Code/test/`)
- `unit/train_tail_controller_test.dart` — step completion, mastery %, streak logic, solver checkoffs, persistence round-trip.
- `unit/treat_timer_controller_test.dart` — countdown, pause/resume, reset, preset changes.
- `widget/app_smoke_test.dart` — navigation across all 4 tabs, lesson detail checkoff, clicker increment, problem-solver stage toggle.

### Dependencies (minimal, Android + Web compatible)
- `flutter` (SDK)
- `shared_preferences` (offline-first persistence)
- Optional (pending decision): `audioplayers` + small bundled click WAV if true audible click audio is desired on web; otherwise zero-dependency `SystemSound` + `HapticFeedback`.

---

## 5. Milestones (M1 – M6) & Screenshots

| Milestone | Scope / What It Delivers | Screenshot | Verification |
| --- | --- | --- | --- |
| **M1** | Material 3 light/dark theme, 4-tab `NavigationBar` shell, `DogProfile` model, `LocalStore` persistence wrapper, `TrainTailController` skeleton | `assets/screenshots/01-home-shell.png` | `flutter analyze` + `flutter test` |
| **M2** | `LessonsScreen` + `LessonDetailScreen` with rich step-by-step seed content for **Sit**, **Stay**, **Recall**, and **Leash Manners**, persistent step checkoffs & mastery bars | `assets/screenshots/02-lessons.png` | `flutter analyze` + `flutter test` |
| **M3** | `ClickerScreen` with large tactile clicker pad (ripple, counter, sound/haptic feedback, command tagger) + `TreatTimerController` (presets, custom timer, pause/reset, completion alert) | `assets/screenshots/03-clicker-timer.png` | `flutter analyze` + `flutter test` |
| **M4** | Full per-command progress tracking, `TrainingSession` logging from both Clicker and Lessons, streak calculation, wired `HomeScreen` dashboard (ring, stats, Continue Lesson, recent feed) | `assets/screenshots/04-dashboard-progress.png` | `flutter analyze` + `flutter test` |
| **M5** | `SolverScreen` + `SolverPlanScreen` with **Puppy / Rescue Dog** toggle and actionable multi-phase plans for **Barking**, **Chewing**, and **Jumping Up** with persistent checkoffs | `assets/screenshots/05-problem-solver.png` | `flutter analyze` + `flutter test` |
| **M6** | `ProfileSettingsSheet` (dog name, stage, theme Light/Dark/System, sound/haptics, reset), dark-mode visual polish, responsive/empty-state pass, full unit + widget test suite | `assets/screenshots/06-settings-dark-mode.png` | `flutter analyze` + `flutter test` |

---

## 6. Verification Strategy

At the end of every milestone:
1. Run `flutter analyze` inside `Source-Code/` — must report **0 errors** (fix warnings cleanly where practical).
2. Run `flutter test` inside `Source-Code/` — all unit & widget tests must pass.
3. Paste real command output into the checkpoint report.
4. Capture a real screenshot of the running web build (`flutter run -d chrome --web-port=8080`, or report "screenshot not captured" if unavailable) into `assets/screenshots/NN-short-name.png`.
5. Wait for user confirmation before staging/committing via `commit-progression-changelog-builder` (2 commits per checkpoint: primary commit + `docs(changelog): record progression for <hash>`).

### Planned Commit Budget
| Checkpoint | Commits |
| --- | --- |
| Step 1 — Audit baseline | 2 |
| Step 2 — `IMPLEMENTATION_PLAN.md` | 2 |
| Step 3 — Flutter scaffold & `lib/` skeleton + first push | 2 |
| M1 – M6 (6 milestones) | 12 |
| Step 5 — Final polish, artifacts & report | 2 |
| **Total** | **20** |

---

## 7. Risks & Open Questions

1. **Missing toolchain (blocker for Step 3+):** `flutter`, `dart`, and `adb` (Android SDK) are not currently installed/on `PATH` on this machine. They are required to run `flutter create`, `flutter analyze`, `flutter test`, `flutter run`, and release APK/AAB builds.
2. **Chrome not found:** `chrome.exe` was not found in standard Windows install directories; Microsoft Edge is installed at `C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`. Confirm whether to install Chrome or use Edge (`-d edge`) for web previews/screenshots.
3. **Repo vs. template layout mismatch:** `Common-Template-main/` contains the template files (`Source-Code/`, `apk/`, `assets/`, `setup/`, `opencode.json`, `CHANGELOG.md`, `PROMPT.md`, `README.md`) with **no `.git`**. Sibling folder `mobile-application/` contains **`.git`** (remote `origin`: `https://github.com/cibhinandan25bsccs-netizen/mobile-application.git`) and only `README.md`. Confirm which folder should be the single repo root before any commit or push.
4. **Package ID confirmation:** Default proposed package ID is `com.example.train_tail` (`--project-name train_tail --org com.example`). Confirm if you want a custom org/ID.
5. **Clicker audio:** Zero-dependency `SystemSound.play(SystemSoundType.click)` + `HapticFeedback` works reliably on Android; confirm if you want `audioplayers` + a bundled click WAV for audible sound on web browsers as well.
6. **Keylogger status:** Windows-only (`setup/keylogger/Windows/`); must be verified during Step 5 (`check.ps1`) and never fabricated.
