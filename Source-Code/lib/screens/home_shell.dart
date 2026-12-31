import 'package:flutter/material.dart';

import '../state/pawplan_state.dart';
import 'family_screen.dart';
import 'pets_screen.dart';
import 'streaks_screen.dart';
import 'today_screen.dart';

class HomeShell extends StatefulWidget {
  final PawPlanState state;

  const HomeShell({super.key, required this.state});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Today',
    'Family',
    'Pets',
    'Streaks',
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      TodayScreen(state: widget.state),
      FamilyScreen(state: widget.state),
      PetsScreen(state: widget.state),
      StreaksScreen(state: widget.state),
    ];

    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text('PawPlan · ${_titles[_selectedIndex]}'),
          ),
          body: widget.state.isLoaded
              ? screens[_selectedIndex]
              : const Center(child: CircularProgressIndicator()),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.today_outlined),
                selectedIcon: Icon(Icons.today),
                label: 'Today',
              ),
              NavigationDestination(
                icon: Icon(Icons.group_outlined),
                selectedIcon: Icon(Icons.group),
                label: 'Family',
              ),
              NavigationDestination(
                icon: Icon(Icons.pets_outlined),
                selectedIcon: Icon(Icons.pets),
                label: 'Pets',
              ),
              NavigationDestination(
                icon: Icon(Icons.local_fire_department_outlined),
                selectedIcon: Icon(Icons.local_fire_department),
                label: 'Streaks',
              ),
            ],
          ),
        );
      },
    );
  }
}
