import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PawPlanApp());
}

class PawPlanApp extends StatefulWidget {
  const PawPlanApp({super.key});

  @override
  State<PawPlanApp> createState() => _PawPlanAppState();
}

class _PawPlanAppState extends State<PawPlanApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PawPlan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: SplashScreen(onToggleTheme: toggleTheme),
    );
  }
}
