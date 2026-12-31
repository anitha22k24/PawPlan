import 'package:flutter/material.dart';

import '../models/care_task.dart';

class TaskTile extends StatelessWidget {
  final CareTask task;
  final VoidCallback onToggle;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
  });

  IconData _iconForCategory(CareCategory category) {
    switch (category) {
      case CareCategory.feeding:
        return Icons.restaurant;
      case CareCategory.walk:
        return Icons.directions_walk;
      case CareCategory.grooming:
        return Icons.brush;
      case CareCategory.deworming:
        return Icons.medical_services_outlined;
      case CareCategory.play:
        return Icons.sports_baseball_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: task.isCompletedToday
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerHighest,
          child: Icon(
            _iconForCategory(task.category),
            color: task.isCompletedToday
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
          ),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration:
                task.isCompletedToday ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          task.isCompletedToday && task.completedBy != null
              ? '${task.scheduledTime} · Done by ${task.completedBy}'
              : '${task.scheduledTime} · ${task.frequency.name}',
        ),
        trailing: Checkbox(
          value: task.isCompletedToday,
          onChanged: (_) => onToggle(),
        ),
        onTap: onToggle,
      ),
    );
  }
}
