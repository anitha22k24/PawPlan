enum Species { dog, cat, bird, rabbit, other }

class Pet {
  final String id;
  final String name;
  final Species species;
  final String breed;
  final int ageMonths;
  final double weightKg;
  final int avatarColor;
  final DateTime createdAt;

  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.ageMonths,
    required this.weightKg,
    required this.avatarColor,
    required this.createdAt,
  });
}
