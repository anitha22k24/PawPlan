enum CareCategory {
  feeding,
  walk,
  grooming,
  deworming,
  play,
}

enum TaskFrequency {
  daily,
  weekly,
  monthly,
}

class CareTask {
  final String id;
  final String petId;
  final String title;
  final CareCategory category;
  final String scheduledTime;
  final TaskFrequency frequency;
  final bool isCompletedToday;
  final String? completedBy;
  final DateTime? completedAt;

  const CareTask({
    required this.id,
    required this.petId,
    required this.title,
    required this.category,
    required this.scheduledTime,
    this.frequency = TaskFrequency.daily,
    this.isCompletedToday = false,
    this.completedBy,
    this.completedAt,
  });

  CareTask copyWith({
    String? id,
    String? petId,
    String? title,
    CareCategory? category,
    String? scheduledTime,
    TaskFrequency? frequency,
    bool? isCompletedToday,
    String? completedBy,
    DateTime? completedAt,
  }) {
    return CareTask(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      title: title ?? this.title,
      category: category ?? this.category,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      frequency: frequency ?? this.frequency,
      isCompletedToday: isCompletedToday ?? this.isCompletedToday,
      completedBy: completedBy ?? this.completedBy,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'petId': petId,
      'title': title,
      'category': category.name,
      'scheduledTime': scheduledTime,
      'frequency': frequency.name,
      'isCompletedToday': isCompletedToday,
      'completedBy': completedBy,
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory CareTask.fromJson(Map<String, dynamic> json) {
    return CareTask(
      id: json['id'] as String,
      petId: json['petId'] as String,
      title: json['title'] as String,
      category: CareCategory.values.byName(json['category'] as String),
      scheduledTime: json['scheduledTime'] as String,
      frequency: TaskFrequency.values.byName(
        (json['frequency'] as String?) ?? TaskFrequency.daily.name,
      ),
      isCompletedToday: (json['isCompletedToday'] as bool?) ?? false,
      completedBy: json['completedBy'] as String?,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }
}
