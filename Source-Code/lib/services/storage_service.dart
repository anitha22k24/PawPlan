import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/care_task.dart';
import '../models/family_member.dart';
import '../models/pet.dart';
import '../models/streak_data.dart';

class PawPlanSnapshot {
  final List<Pet> pets;
  final List<CareTask> tasks;
  final List<FamilyMember> familyMembers;
  final StreakData streakData;

  const PawPlanSnapshot({
    required this.pets,
    required this.tasks,
    required this.familyMembers,
    required this.streakData,
  });
}

class StorageService {
  static const String _petsKey = 'pawplan_pets';
  static const String _tasksKey = 'pawplan_tasks';
  static const String _familyKey = 'pawplan_family';
  static const String _streakKey = 'pawplan_streak';
  static const String _seededKey = 'pawplan_seeded';

  final SharedPreferences? _prefs;
  final Map<String, String> _memoryStore = {};

  StorageService({SharedPreferences? prefs}) : _prefs = prefs;

  static Future<StorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs: prefs);
  }

  String? _readString(String key) {
    if (_prefs != null) {
      return _prefs.getString(key);
    }
    return _memoryStore[key];
  }

  Future<void> _writeString(String key, String value) async {
    if (_prefs != null) {
      await _prefs.setString(key, value);
    } else {
      _memoryStore[key] = value;
    }
  }

  bool _readBool(String key) {
    if (_prefs != null) {
      return _prefs.getBool(key) ?? false;
    }
    return _memoryStore[key] == 'true';
  }

  Future<void> _writeBool(String key, bool value) async {
    if (_prefs != null) {
      await _prefs.setBool(key, value);
    } else {
      _memoryStore[key] = value ? 'true' : 'false';
    }
  }

  Future<PawPlanSnapshot> loadOrSeed() async {
    if (!_readBool(_seededKey)) {
      final seeded = _defaultSeed();
      await saveAll(
        pets: seeded.pets,
        tasks: seeded.tasks,
        familyMembers: seeded.familyMembers,
        streakData: seeded.streakData,
      );
      await _writeBool(_seededKey, true);
      return seeded;
    }

    return PawPlanSnapshot(
      pets: _decodeList(_readString(_petsKey), Pet.fromJson),
      tasks: _decodeList(_readString(_tasksKey), CareTask.fromJson),
      familyMembers: _decodeList(_readString(_familyKey), FamilyMember.fromJson),
      streakData: _decodeStreak(_readString(_streakKey)),
    );
  }

  Future<void> saveAll({
    required List<Pet> pets,
    required List<CareTask> tasks,
    required List<FamilyMember> familyMembers,
    required StreakData streakData,
  }) async {
    await _writeString(
      _petsKey,
      jsonEncode(pets.map((e) => e.toJson()).toList()),
    );
    await _writeString(
      _tasksKey,
      jsonEncode(tasks.map((e) => e.toJson()).toList()),
    );
    await _writeString(
      _familyKey,
      jsonEncode(familyMembers.map((e) => e.toJson()).toList()),
    );
    await _writeString(_streakKey, jsonEncode(streakData.toJson()));
  }

  List<T> _decodeList<T>(
    String? raw,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => fromJson(item as Map<String, dynamic>))
        .toList();
  }

  StreakData _decodeStreak(String? raw) {
    if (raw == null || raw.isEmpty) return const StreakData();
    return StreakData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  PawPlanSnapshot _defaultSeed() {
    const samplePet = Pet(
      id: 'pet-1',
      name: 'Milo',
      species: 'Dog',
      breed: 'Golden Retriever',
      ageMonths: 18,
      weightKg: 26.5,
      avatarEmoji: '🐶',
    );

    const sampleFamily = [
      FamilyMember(id: 'fam-1', name: 'Alex', role: 'Owner'),
      FamilyMember(id: 'fam-2', name: 'Sam', role: 'Partner'),
    ];

    const sampleTasks = [
      CareTask(
        id: 'task-1',
        petId: 'pet-1',
        title: 'Morning kibble & fresh water',
        category: CareCategory.feeding,
        scheduledTime: '08:00 AM',
      ),
      CareTask(
        id: 'task-2',
        petId: 'pet-1',
        title: '30-minute morning walk',
        category: CareCategory.walk,
        scheduledTime: '08:30 AM',
      ),
      CareTask(
        id: 'task-3',
        petId: 'pet-1',
        title: 'Evening play & fetch',
        category: CareCategory.play,
        scheduledTime: '06:00 PM',
      ),
      CareTask(
        id: 'task-4',
        petId: 'pet-1',
        title: 'Evening meal',
        category: CareCategory.feeding,
        scheduledTime: '07:00 PM',
      ),
    ];

    const sampleStreak = StreakData(
      currentStreak: 3,
      longestStreak: 7,
      weeklyHistory: {
        'Mon': true,
        'Tue': true,
        'Wed': true,
      },
    );

    return const PawPlanSnapshot(
      pets: [samplePet],
      tasks: sampleTasks,
      familyMembers: sampleFamily,
      streakData: sampleStreak,
    );
  }
}
