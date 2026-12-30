# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

### Added
- Milestones M2–M6 (`6dac77d`): Added `RoutineGenerator`, `PawPlanState`, `TaskTile`, full `PetsScreen` (add/edit pet form), `TodayScreen` (progress, streak chip, category filters), `FamilyScreen` (household attribution & remaining tasks), `StreaksScreen` (streak cards, weekly history, smart reminders), and `test/pawplan_test.dart`.
- Milestone M1 (`47cb5f2`): Added `Source-Code/pubspec.yaml`, data models (`Pet`, `CareTask`, `FamilyMember`, `StreakData`), `StorageService` (offline-first with in-memory fallback), Material 3 `AppTheme`, and 4-tab `HomeShell`.
- Initial commit (`51d7bf2`): Added `IMPLEMENTATION_PLAN.md` defining the PawPlan offline-first daily pet care planner architecture, data models, screens, milestones (M1–M6), and verification steps, along with the `test-application` submodule reference.

### Fixed & Changed
- (`f3f4bae`) Fixed `PawPlanState.initialize()` to copy seeded lists into mutable lists (`List.from`).
- (`9358826`) Initialized Flutter `web/` platform and project configuration.
- (`2ad420d`) Removed auto-generated `test/widget_test.dart` so `flutter analyze` passes with 0 errors.
