# PawPlan — Implementation Plan

## 1. Goal
Build **PawPlan**, an offline-first daily care planner for pet owners that generates a personalised care routine (feeding, walks, grooming, deworming, and play) based on species, breed, age, and weight, sends smart reminders, tracks completed tasks with streaks, and provides a shared family checklist so every household member knows what the pet still needs today.

## 2. Screens & Bottom Navigation
Bottom navigation bar (4 destinations):
1. **Today (`TodayScreen`)**: Today's personalised care routine, active streak banner, completion progress, and quick-check actions.
2. **Family (`FamilyScreen`)**: Shared household checklist showing who completed what today and what the pet still needs.
3. **Pets (`PetsScreen`)**: Pet profiles (species, breed, age, weight) with add/edit forms that auto-generate or update personalised routines.
4. **Streaks (`StreaksScreen`)**: Active & longest care streaks, weekly completion calendar, and smart reminder preferences.

## 3. Data Model & Local Persistence (Offline-First)
- **Models** (`lib/models/`):
  - `Pet`: `id`, `name`, `species` (Dog, Cat, etc.), `breed`, `ageMonths`, `weightKg`, `avatarEmoji`
  - `CareTask`: `id`, `petId`, `title`, `category` (feeding, walk, grooming, deworming, play), `scheduledTime`, `frequency` (daily, weekly, monthly), `isCompletedToday`, `completedBy`, `completedAt`
  - `FamilyMember`: `id`, `name`, `role`
  - `StreakData`: `currentStreak`, `longestStreak`, `lastCompletedDate`, `weeklyHistory`
- **Persistence**: Local JSON serialization via `shared_preferences` (with in-memory fallback for unit tests), seeded with a sample pet & household on first launch so the app is immediately usable offline.

## 4. Theme & Folder Structure (`Source-Code/lib/`)
- **Theme**: Material 3 (`useMaterial3: true`) with Light and Dark `ColorScheme`s seeded from a warm teal/amber palette (`lib/theme/app_theme.dart`).
- **Folder structure**:
  - `lib/main.dart` — App entry point, theme setup, state provider
  - `lib/theme/app_theme.dart` — Material 3 light & dark themes
  - `lib/models/pet.dart` — `Pet` model & routine generator helper
  - `lib/models/care_task.dart` — `CareTask` & `CareCategory`
  - `lib/models/family_member.dart` — `FamilyMember` model
  - `lib/services/storage_service.dart` — Offline-first local persistence
  - `lib/services/routine_generator.dart` — Personalised routine builder by species, breed, age, weight
  - `lib/state/pawplan_state.dart` — `ChangeNotifier` managing pets, tasks, streaks, and family checklist
  - `lib/screens/home_shell.dart` — Bottom navigation shell
  - `lib/screens/today_screen.dart` — Today's routine & quick-complete
  - `lib/screens/family_screen.dart` — Shared family checklist
  - `lib/screens/pets_screen.dart` — Pet profiles & add/edit sheet
  - `lib/screens/streaks_screen.dart` — Streak tracking & reminder settings
  - `lib/widgets/task_tile.dart` — Reusable care task card

## 5. Milestones (M1 – M6) & Screenshots
- **M1 — App Shell & Theme**: Material 3 light/dark theme, 4-tab bottom navigation shell, placeholder screens.
  - *Screenshot*: `assets/screenshots/01-app-shell.png`
- **M2 — Pet Profiles & Routine Generator**: `Pet` model, `RoutineGenerator` (species/breed/age/weight), `PetsScreen` with add/edit pet form.
  - *Screenshot*: `assets/screenshots/02-pets-profile.png`
- **M3 — Today's Care Routine**: `CareTask` model, `TodayScreen` with personalised daily tasks, category filters, and task completion.
  - *Screenshot*: `assets/screenshots/03-today-routine.png`
- **M4 — Shared Family Checklist**: `FamilyMember` model, `FamilyScreen` showing household member attribution and remaining tasks.
  - *Screenshot*: `assets/screenshots/04-family-checklist.png`
- **M5 — Streak Tracking & Smart Reminders**: `StreaksScreen` with current/longest streak, weekly history, and reminder toggles.
  - *Screenshot*: `assets/screenshots/05-streaks-reminders.png`
- **M6 — Offline Persistence & Polish**: `StorageService` with `shared_preferences`, empty states, dark mode verification, and full widget/unit test suite.
  - *Screenshot*: `assets/screenshots/06-final-polish.png`

## 6. Verification at Each Milestone
- `flutter analyze` (must report 0 errors)
- `flutter test` (all unit and widget tests must pass)

## 7. Risks / Open Questions
- `flutter`, `python`, `adb`, and `opencode` are currently missing from `PATH` in this environment, and the template repo (`Source-Code/`, `setup/`, etc.) is not yet present in `c:\Users\acer\Desktop\mobile-application`. These will be needed before running Step 3+.
