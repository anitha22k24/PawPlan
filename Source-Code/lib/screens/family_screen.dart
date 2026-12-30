import 'package:flutter/material.dart';

import '../state/pawplan_state.dart';
import '../widgets/task_tile.dart';

class FamilyScreen extends StatelessWidget {
  final PawPlanState state;

  const FamilyScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final completed = state.tasks.where((t) => t.isCompletedToday).toList();
    final remaining = state.tasks.where((t) => !t.isCompletedToday).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Household Members',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: state.familyMembers
              .map(
                (member) => Chip(
                  avatar: const Icon(Icons.person_outline, size: 18),
                  label: Text('${member.name} (${member.role})'),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        Text(
          'Still Needed Today (${remaining.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (remaining.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('All tasks for today are complete!'),
            ),
          )
        else
          ...remaining.map(
            (task) => TaskTile(
              task: task,
              onToggle: () => state.toggleTaskCompletion(
                task.id,
                memberName: state.familyMembers.isNotEmpty
                    ? state.familyMembers.first.name
                    : 'You',
              ),
            ),
          ),
        const SizedBox(height: 16),
        Text(
          'Completed Today (${completed.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (completed.isEmpty)
          const Text('No tasks completed yet today.')
        else
          ...completed.map(
            (task) => TaskTile(
              task: task,
              onToggle: () => state.toggleTaskCompletion(task.id),
            ),
          ),
      ],
    );
  }
}
