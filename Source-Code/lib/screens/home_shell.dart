import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HomeShell extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const HomeShell({super.key, required this.onToggleTheme});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final List<Map<String, dynamic>> _tasks = [
    {'title': 'Morning Kibble (200g)', 'pet': 'Bella', 'time': '07:30 AM', 'done': true},
    {'title': 'Morning Walk (30 min)', 'pet': 'Bella', 'time': '08:15 AM', 'done': true},
    {'title': 'Brush Coat & Check Ears', 'pet': 'Milo', 'time': '04:00 PM', 'done': false},
    {'title': 'Evening Meal & Fresh Water', 'pet': 'Bella', 'time': '06:30 PM', 'done': false},
  ];

  @override
  Widget build(BuildContext context) {
    final completed = _tasks.where((t) => t['done'] == true).length;
    final progress = completed / _tasks.length;

    final pages = [
      ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Today's Care Progress",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '$completed/${_tasks.length}',
                        style: const TextStyle(
                          color: AppTheme.primaryOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                    color: AppTheme.primaryOrange,
                    backgroundColor: AppTheme.softPeach,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._tasks.map(
            (task) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: CheckboxListTile(
                value: task['done'] as bool,
                activeColor: AppTheme.primaryOrange,
                onChanged: (val) => setState(() => task['done'] = val ?? false),
                title: Text(
                  task['title'] as String,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    decoration: (task['done'] as bool)
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                subtitle: Text('${task['pet']} • ${task['time']}'),
              ),
            ),
          ),
        ],
      ),
      const Center(child: Text('My Pets — Add & manage pet profiles')),
      const Center(child: Text('Activities — Feeding, Walks & Grooming')),
      const Center(child: Text('Health — Vaccinations & Deworming')),
      const Center(child: Text('Profile & Family Settings')),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('PawPlan', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            icon: const Icon(Icons.brightness_6_outlined),
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        indicatorColor: AppTheme.softPeach,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.pets_outlined), label: 'My Pets'),
          NavigationDestination(icon: Icon(Icons.checklist_outlined), label: 'Activities'),
          NavigationDestination(icon: Icon(Icons.favorite_outline), label: 'Health'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
