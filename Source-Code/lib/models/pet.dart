class Pet {
  final String id;
  final String name;
  final String species;
  final String breed;
  final int ageMonths;
  final double weightKg;
  final String avatarEmoji;

  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.ageMonths,
    required this.weightKg,
    this.avatarEmoji = '🐾',
  });

  Pet copyWith({
    String? id,
    String? name,
    String? species,
    String? breed,
    int? ageMonths,
    double? weightKg,
    String? avatarEmoji,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      ageMonths: ageMonths ?? this.ageMonths,
      weightKg: weightKg ?? this.weightKg,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'breed': breed,
      'ageMonths': ageMonths,
      'weightKg': weightKg,
      'avatarEmoji': avatarEmoji,
    };
  }

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json['id'] as String,
      name: json['name'] as String,
      species: json['species'] as String,
      breed: json['breed'] as String,
      ageMonths: json['ageMonths'] as int,
      weightKg: (json['weightKg'] as num).toDouble(),
      avatarEmoji: (json['avatarEmoji'] as String?) ?? '🐾',
    );
  }
}
