import '../models/care_task.dart';
import '../models/pet.dart';

class RoutineGenerator {
  static List<CareTask> generateForPet(Pet pet) {
    final tasks = <CareTask>[];
    final isPuppyOrKitten = pet.ageMonths < 12;
    final isDog = pet.species.toLowerCase() == 'dog';
    final isLargeDog = isDog && pet.weightKg >= 20;

    tasks.add(
      CareTask(
        id: '${pet.id}-feed-am',
        petId: pet.id,
        title: isPuppyOrKitten
            ? 'Morning puppy/kitten meal (${pet.name})'
            : 'Morning meal & fresh water (${pet.name})',
        category: CareCategory.feeding,
        scheduledTime: '08:00 AM',
      ),
    );

    if (isPuppyOrKitten) {
      tasks.add(
        CareTask(
          id: '${pet.id}-feed-noon',
          petId: pet.id,
          title: 'Midday portion (${pet.name})',
          category: CareCategory.feeding,
          scheduledTime: '01:00 PM',
        ),
      );
    }

    if (isDog) {
      tasks.add(
        CareTask(
          id: '${pet.id}-walk-am',
          petId: pet.id,
          title: isLargeDog
              ? '40-min brisk morning walk (${pet.name})'
              : '25-min morning walk (${pet.name})',
          category: CareCategory.walk,
          scheduledTime: '08:30 AM',
        ),
      );
      tasks.add(
        CareTask(
          id: '${pet.id}-walk-pm',
          petId: pet.id,
          title: 'Evening walk (${pet.name})',
          category: CareCategory.walk,
          scheduledTime: '06:00 PM',
        ),
      );
    } else {
      tasks.add(
        CareTask(
          id: '${pet.id}-play-pm',
          petId: pet.id,
          title: 'Interactive play session (${pet.name})',
          category: CareCategory.play,
          scheduledTime: '06:00 PM',
        ),
      );
    }

    tasks.add(
      CareTask(
        id: '${pet.id}-feed-pm',
        petId: pet.id,
        title: 'Evening meal (${pet.name})',
        category: CareCategory.feeding,
        scheduledTime: '07:00 PM',
      ),
    );

    tasks.add(
      CareTask(
        id: '${pet.id}-groom-wk',
        petId: pet.id,
        title: 'Brush coat & check ears (${pet.breed})',
        category: CareCategory.grooming,
        scheduledTime: '10:00 AM',
        frequency: TaskFrequency.weekly,
      ),
    );

    tasks.add(
      CareTask(
        id: '${pet.id}-deworm-mo',
        petId: pet.id,
        title: 'Monthly deworming & weight check (${pet.name})',
        category: CareCategory.deworming,
        scheduledTime: '09:00 AM',
        frequency: TaskFrequency.monthly,
      ),
    );

    return tasks;
  }
}
