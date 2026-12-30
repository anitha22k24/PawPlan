# Implementation Plan: Pet and Animal Care

## 1. Goal
Build **Pet and Animal Care**, an offline-first Flutter mobile and web application that generates personalised daily care routines (feeding, walks, grooming, deworming, and play) based on each pet's species, breed, age, and weight. It provides smart reminders, tracks completed tasks with streaks, and offers a shared family checklist so every household member knows what the pet still needs today.

## 2. Screens & Bottom Navigation
Bottom navigation bar (4 destinations):
1. **Today (`TodayScreen`)**: Daily care checklist grouped by time of day, quick-complete toggles, pet switcher, and streak banner.
2. **Pets (`PetsScreen`)**: List of household pets with species, breed, age, weight, and add/edit pet profile flows.
3. **Family (`FamilyScreen`)**: Shared household checklist view showing who completed which task today and remaining tasks for the family.
4. **Settings (`SettingsScreen`)**: Smart reminder preferences, notification timing, light/dark/system theme toggle, and data reset/export options.

Additional modal/detail routes:
- **Pet Form (`PetFormScreen`)**: Create or edit a pet profile and auto-generate its personalised routine.
- **Care Schedule (`RoutineDetailScreen`)**: View and customize feeding, walk, grooming, deworming, and play intervals for a pet.

## 3. Data Model & Local Persistence (Offline-First)
- **Models**:
  - `Pet`: `id`, `name`, `species` (dog, cat, bird, rabbit, other), `breed`, `ageMonths`, `weightKg`, `avatarColor`, `createdAt`
  - `CareTask`: `id`, `petId`, `title`, `category` (feeding, walk, grooming, deworming, play), `frequency` (daily, weekly, monthly), `timeOfDay` (morning, afternoon, evening), `reminderTime`, `isCompletedToday`, `completedBy`, `completedAt`
  - `StreakRecord`: `petId`, `currentStreak`, `bestStreak`, `lastCompletedDate`
  - `FamilyMember`: `id`, `name`, `role`, `colorHex`
- **Persistence**: `shared_preferences` (JSON-serialized state via a lightweight `LocalStorageService`) for zero-native-build-friction offline-first storage across Android and Web, with deterministic seed data on first launch.

## 4. Theme & `lib/` Folder Structure
- **Theme**: Material 3 (`useMaterial3: true`) with `ColorScheme.fromSeed` (warm teal/sage primary), full **Light** and **Dark** `ThemeData` configurations, and `ThemeMode` persisted in settings.
- **Folder Structure (`Source-Code/lib/`)**:
  - `main.dart`: App entry point, theme & state initialization
  - `app.dart`: `MaterialApp` with light/dark themes and bottom navigation shell
  - `models/`: `pet.dart`, `care_task.dart`, `family_member.dart`, `streak_record.dart`
  - `services/`: `local_storage_service.dart`, `routine_generator_service.dart`, `reminder_service.dart`
  - `state/`: `care_provider.dart` (ChangeNotifier managing pets, tasks, streaks, family members, and theme)
  - `theme/`: `app_theme.dart`
  - `screens/`: `today_screen.dart`, `pets_screen.dart`, `pet_form_screen.dart`, `family_screen.dart`, `settings_screen.dart`
  - `widgets/`: `task_tile.dart`, `streak_banner.dart`, `pet_card.dart`, `empty_state.dart`

## 5. Milestones (M1 – M6)

| Milestone | Deliverable | Screenshot |
| :--- | :--- | :--- |
| **M1** | App shell, Material 3 light/dark theme, 4-tab bottom navigation, and core data models | `01-app-shell.png` |
| **M2** | Local persistence (`LocalStorageService`), seed data, and `RoutineGeneratorService` (species/breed/age/weight rules) | `02-today-checklist.png` |
| **M3** | `TodayScreen` with interactive task completion, pet switcher, and streak tracking (`StreakBanner`) | `03-streak-progress.png` |
| **M4** | `PetsScreen` & `PetFormScreen` to add/edit pets and auto-generate personalised routines | `04-pet-profiles.png` |
| **M5** | `FamilyScreen` shared household checklist with member attribution and remaining-task filter | `05-family-checklist.png` |
| **M6** | `SettingsScreen` (smart reminders, theme toggle, reset), polish, and full widget/unit tests | `06-settings-theme.png` |

## 6. Verification at Each Milestone
- Run `flutter analyze` (must report 0 errors).
- Run `flutter test` (all unit and widget tests must pass).
- Run `flutter run -d chrome --web-port=8080` and capture the milestone screenshot to `assets/screenshots/NN-short-name.png`.

## 7. Risks & Open Questions
- **Missing Tools (from Step 1 Audit)**: `flutter`, `adb`, and `opencode` CLI were not found in `PATH` during Step 1. `flutter` is required for Step 3–5 (`flutter create`, `flutter analyze`, `flutter test`, `flutter run`, `flutter build`).
- **Git Remote**: No `origin` remote is configured yet; will need the remote URL before pushing in Step 3.
