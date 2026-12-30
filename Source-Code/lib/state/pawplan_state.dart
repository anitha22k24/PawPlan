import 'package:flutter/foundation.dart';

import '../models/care_task.dart';
import '../models/family_member.dart';
import '../models/pet.dart';
import '../models/streak_data.dart';
import '../services/routine_generator.dart';
import '../services/storage_service.dart';

class PawPlanState extends ChangeNotifier {
  final StorageService _storage;

  List<Pet> _pets = [];
  List<CareTask> _tasks = [];
  List<FamilyMember> _familyMembers = [];
  StreakData _streakData = const StreakData();
  bool _isLoaded = false;

  bool _morningReminder = true;
  bool _eveningReminder = true;
  bool _streakReminder = true;

  PawPlanState(this._storage);

  List<Pet> get pets => List.unmodifiable(_pets);
  List<CareTask> get tasks => List.unmodifiable(_tasks);
  List<FamilyMember> get familyMembers => List.unmodifiable(_familyMembers);
  StreakData get streakData => _streakData;
  bool get isLoaded => _isLoaded;

  bool get morningReminder => _morningReminder;
  bool get eveningReminder => _eveningReminder;
  bool get streakReminder => _streakReminder;

  int get completedTodayCount =>
      _tasks.where((task) => task.isCompletedToday).length;

  double get completionProgress =>
      _tasks.isEmpty ? 0.0 : completedTodayCount / _tasks.length;

  Future<void> initialize() async {
    final snapshot = await _storage.loadOrSeed();
    _pets = List<Pet>.from(snapshot.pets);
    _tasks = List<CareTask>.from(snapshot.tasks);
    _familyMembers = List<FamilyMember>.from(snapshot.familyMembers);
    _streakData = snapshot.streakData;
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> addOrUpdatePet(Pet pet) async {
    final existingIndex = _pets.indexWhere((p) => p.id == pet.id);
    if (existingIndex >= 0) {
      _pets[existingIndex] = pet;
      _tasks.removeWhere((t) => t.petId == pet.id);
    } else {
      _pets.add(pet);
    }
    _tasks.addAll(RoutineGenerator.generateForPet(pet));
    await _persist();
    notifyListeners();
  }

  Future<void> deletePet(String petId) async {
    _pets.removeWhere((p) => p.id == petId);
    _tasks.removeWhere((t) => t.petId == petId);
    await _persist();
    notifyListeners();
  }

  Future<void> toggleTaskCompletion(
    String taskId, {
    String? memberName,
  }) async {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index < 0) return;

    final current = _tasks[index];
    final nextCompleted = !current.isCompletedToday;
    final actor = memberName ??
        (_familyMembers.isNotEmpty ? _familyMembers.first.name : 'You');

    _tasks[index] = current.copyWith(
      isCompletedToday: nextCompleted,
      completedBy: nextCompleted ? actor : null,
      completedAt: nextCompleted ? DateTime.now() : null,
    );

    if (nextCompleted && completedTodayCount == _tasks.length) {
      final nextStreak = _streakData.currentStreak + 1;
      final nextLongest = nextStreak > _streakData.longestStreak
          ? nextStreak
          : _streakData.longestStreak;
      final updatedHistory = Map<String, bool>.from(_streakData.weeklyHistory);
      updatedHistory['Today'] = true;
      _streakData = _streakData.copyWith(
        currentStreak: nextStreak,
        longestStreak: nextLongest,
        lastCompletedDate: DateTime.now(),
        weeklyHistory: updatedHistory,
      );
    }

    await _persist();
    notifyListeners();
  }

  void setMorningReminder(bool value) {
    _morningReminder = value;
    notifyListeners();
  }

  void setEveningReminder(bool value) {
    _eveningReminder = value;
    notifyListeners();
  }

  void setStreakReminder(bool value) {
    _streakReminder = value;
    notifyListeners();
  }

  Future<void> _persist() async {
    await _storage.saveAll(
      pets: _pets,
      tasks: _tasks,
      familyMembers: _familyMembers,
      streakData: _streakData,
    );
  }
}
