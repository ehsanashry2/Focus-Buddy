class StudySession {
  final String id;
  final String subjectId;
  final int minutes;
  final DateTime completedAt;

  const StudySession({
    required this.id,
    required this.subjectId,
    required this.minutes,
    required this.completedAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'subjectId': subjectId,
        'minutes': minutes,
        'completedAt': completedAt.toIso8601String(),
      };

  factory StudySession.fromJson(Map<String, dynamic> json) {
    return StudySession(
      id: json['id'] as String,
      subjectId: json['subjectId'] as String,
      minutes: json['minutes'] as int,
      completedAt: DateTime.parse(json['completedAt'] as String),
    );
  }
}
