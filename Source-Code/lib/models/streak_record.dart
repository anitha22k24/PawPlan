class StreakRecord {
  final String petId;
  final int currentStreak;
  final int bestStreak;
  final DateTime? lastCompletedDate;

  const StreakRecord({
    required this.petId,
    required this.currentStreak,
    required this.bestStreak,
    this.lastCompletedDate,
  });
}
