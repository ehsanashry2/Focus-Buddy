class StudySubject {
  final String id;
  final String name;
  final DateTime createdAt;

  const StudySubject({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  StudySubject copyWith({String? name}) {
    return StudySubject(
      id: id,
      name: name ?? this.name,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory StudySubject.fromJson(Map<String, dynamic> json) {
    return StudySubject(
      id: json['id'] as String,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
