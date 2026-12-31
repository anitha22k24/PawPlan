import 'package:flutter_test/flutter_test.dart';
import 'package:pawplan/main.dart';
import 'package:pawplan/models/care_task.dart';
import 'package:pawplan/models/pet.dart';
import 'package:pawplan/services/routine_generator.dart';
import 'package:pawplan/services/storage_service.dart';
import 'package:pawplan/state/pawplan_state.dart';

void main() {
  group('RoutineGenerator', () {
    test('generates walk tasks for dogs and play tasks for cats', () {
      const dog = Pet(
        id: 'dog-1',
        name: 'Buddy',
        species: 'Dog',
        breed: 'Labrador',
        ageMonths: 24,
        weightKg: 25,
      );
      const cat = Pet(
        id: 'cat-1',
        name: 'Luna',
        species: 'Cat',
        breed: 'Siamese',
        ageMonths: 14,
        weightKg: 4,
      );

      final dogTasks = RoutineGenerator.generateForPet(dog);
      final catTasks = RoutineGenerator.generateForPet(cat);

      expect(dogTasks.any((t) => t.category == CareCategory.walk), isTrue);
      expect(catTasks.any((t) => t.category == CareCategory.play), isTrue);
    });
  });

  group('PawPlanState & StorageService', () {
    test('seeds initial data offline and toggles task completion', () async {
      final storage = StorageService();
      final state = PawPlanState(storage);
      await state.initialize();

      expect(state.isLoaded, isTrue);
      expect(state.pets, isNotEmpty);
      expect(state.tasks, isNotEmpty);

      final firstTask = state.tasks.first;
      await state.toggleTaskCompletion(firstTask.id, memberName: 'Alex');
      expect(state.tasks.first.isCompletedToday, isTrue);
      expect(state.tasks.first.completedBy, 'Alex');
    });
  });

  testWidgets('PawPlanApp renders 4 bottom navigation tabs', (tester) async {
    final storage = StorageService();
    final state = PawPlanState(storage);
    await state.initialize();

    await tester.pumpWidget(PawPlanApp(state: state));
    await tester.pumpAndSettle();

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Family'), findsOneWidget);
    expect(find.text('Pets'), findsOneWidget);
    expect(find.text('Streaks'), findsOneWidget);
  });
}
