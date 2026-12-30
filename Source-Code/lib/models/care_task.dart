enum CareCategory { feeding, walk, grooming, deworming, play }

enum TimeOfDaySlot { morning, afternoon, evening }

class CareTask {
  final String id;
  final String petId;
  final String title;
  final CareCategory category;
  final String frequency;
  final TimeOfDaySlot timeOfDay;
  final String reminderTime;
  final bool isCompletedToday;
  final String? completedBy;
  final DateTime? completedAt;

  const CareTask({
    required this.id,
    required this.petId,
    required this.title,
    required this.category,
    required this.frequency,
    required this.timeOfDay,
    required this.reminderTime,
    this.isCompletedToday = false,
    this.completedBy,
    this.completedAt,
  });
}
