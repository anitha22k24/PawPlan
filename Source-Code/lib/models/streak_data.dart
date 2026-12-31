class StreakData {
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastCompletedDate;
  final Map<String, bool> weeklyHistory;

  const StreakData({
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastCompletedDate,
    this.weeklyHistory = const {},
  });

  StreakData copyWith({
    int? currentStreak,
    int? longestStreak,
    DateTime? lastCompletedDate,
    Map<String, bool>? weeklyHistory,
  }) {
    return StreakData(
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastCompletedDate: lastCompletedDate ?? this.lastCompletedDate,
      weeklyHistory: weeklyHistory ?? this.weeklyHistory,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'lastCompletedDate': lastCompletedDate?.toIso8601String(),
      'weeklyHistory': weeklyHistory,
    };
  }

  factory StreakData.fromJson(Map<String, dynamic> json) {
    final rawHistory = json['weeklyHistory'] as Map<String, dynamic>? ?? {};
    return StreakData(
      currentStreak: (json['currentStreak'] as int?) ?? 0,
      longestStreak: (json['longestStreak'] as int?) ?? 0,
      lastCompletedDate: json['lastCompletedDate'] != null
          ? DateTime.parse(json['lastCompletedDate'] as String)
          : null,
      weeklyHistory: rawHistory.map(
        (key, value) => MapEntry(key, value as bool),
      ),
    );
  }
}
