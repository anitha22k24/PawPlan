class FamilyMember {
  final String id;
  final String name;
  final String role;

  const FamilyMember({
    required this.id,
    required this.name,
    required this.role,
  });

  FamilyMember copyWith({
    String? id,
    String? name,
    String? role,
  }) {
    return FamilyMember(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
    };
  }

  factory FamilyMember.fromJson(Map<String, dynamic> json) {
    return FamilyMember(
      id: json['id'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
    );
  }
}
