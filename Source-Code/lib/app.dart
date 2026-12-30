import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/today_screen.dart';
import 'screens/pets_screen.dart';
import 'screens/family_screen.dart';
import 'screens/settings_screen.dart';

class PetCareApp extends StatefulWidget {
  const PetCareApp({super.key});

  @override
  State<PetCareApp> createState() => _PetCareAppState();
}

class _PetCareAppState extends State<PetCareApp> {
  int _currentIndex = 0;

  static const List<Widget> _screens = [
    TodayScreen(),
    PetsScreen(),
    FamilyScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet and Animal Care',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: Scaffold(
        body: _screens[_currentIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) => setState(() => _currentIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.today), label: 'Today'),
            NavigationDestination(icon: Icon(Icons.pets), label: 'Pets'),
            NavigationDestination(icon: Icon(Icons.group), label: 'Family'),
            NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      ),
    );
  }
}
