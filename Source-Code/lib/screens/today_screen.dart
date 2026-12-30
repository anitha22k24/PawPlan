import 'package:flutter/material.dart';

import '../models/care_task.dart';
import '../state/pawplan_state.dart';
import '../widgets/task_tile.dart';

class TodayScreen extends StatefulWidget {
  final PawPlanState state;

  const TodayScreen({super.key, required this.state});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  CareCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final tasks = _selectedCategory == null
        ? state.tasks
        : state.tasks.where((t) => t.category == _selectedCategory).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Today\'s Progress',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Chip(
                      avatar: const Icon(Icons.local_fire_department, size: 18),
                      label: Text('${state.streakData.currentStreak}d streak'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: state.completionProgress),
                const SizedBox(height: 8),
                Text(
                  '${state.completedTodayCount} of ${state.tasks.length} tasks completed',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _selectedCategory == null,
                onSelected: (_) => setState(() => _selectedCategory = null),
              ),
              const SizedBox(width: 8),
              ...CareCategory.values.map(
                (category) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category.name),
                    selected: _selectedCategory == category,
                    onSelected: (_) => setState(
                      () => _selectedCategory =
                          _selectedCategory == category ? null : category,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (tasks.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(
              child: Text('No tasks match this filter.'),
            ),
          )
        else
          ...tasks.map(
            (task) => TaskTile(
              task: task,
              onToggle: () => state.toggleTaskCompletion(task.id),
            ),
          ),
      ],
    );
  }
}
