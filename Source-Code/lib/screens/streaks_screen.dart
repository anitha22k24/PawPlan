import 'package:flutter/material.dart';

import '../state/pawplan_state.dart';

class StreaksScreen extends StatelessWidget {
  final PawPlanState state;

  const StreaksScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final streak = state.streakData;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Icon(Icons.local_fire_department, size: 36),
                      const SizedBox(height: 8),
                      Text(
                        '${streak.currentStreak} days',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const Text('Current Streak'),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Icon(Icons.emoji_events_outlined, size: 36),
                      const SizedBox(height: 8),
                      Text(
                        '${streak.longestStreak} days',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const Text('Longest Streak'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weekly Completion',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                      .map((day) {
                    final done = streak.weeklyHistory[day] ?? false;
                    return Chip(
                      avatar: Icon(
                        done ? Icons.check_circle : Icons.circle_outlined,
                        size: 18,
                      ),
                      label: Text(day),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Smart Reminders',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        SwitchListTile(
          title: const Text('Morning feeding & walk reminder'),
          subtitle: const Text('08:00 AM daily'),
          value: state.morningReminder,
          onChanged: state.setMorningReminder,
        ),
        SwitchListTile(
          title: const Text('Evening care reminder'),
          subtitle: const Text('06:00 PM daily'),
          value: state.eveningReminder,
          onChanged: state.setEveningReminder,
        ),
        SwitchListTile(
          title: const Text('Streak protection alert'),
          subtitle: const Text('Notify if tasks remain at 08:30 PM'),
          value: state.streakReminder,
          onChanged: state.setStreakReminder,
        ),
      ],
    );
  }
}
