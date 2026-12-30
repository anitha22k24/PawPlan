import 'package:flutter/material.dart';

import 'screens/home_shell.dart';
import 'services/storage_service.dart';
import 'state/pawplan_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await StorageService.create();
  final state = PawPlanState(storage);
  await state.initialize();
  runApp(PawPlanApp(state: state));
}

class PawPlanApp extends StatelessWidget {
  final PawPlanState state;

  const PawPlanApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PawPlan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: HomeShell(state: state),
    );
  }
}
