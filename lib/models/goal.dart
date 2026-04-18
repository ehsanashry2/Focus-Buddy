enum GoalStatus { active, completed }

class StudyGoal {
  final String id;
  final String subjectId;
  final String title;
  final DateTime deadline;
  final GoalStatus status;
  final DateTime createdAt;

  const StudyGoal({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.deadline,
    required this.status,
    required this.createdAt,
  });

  StudyGoal copyWith({String? title, DateTime? deadline, GoalStatus? status}) {
    return StudyGoal(
      id: id,
      subjectId: subjectId,
      title: title ?? this.title,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'subjectId': subjectId,
        'title': title,
        'deadline': deadline.toIso8601String(),
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory StudyGoal.fromJson(Map<String, dynamic> json) {
    return StudyGoal(
      id: json['id'] as String,
      subjectId: json['subjectId'] as String,
      title: json['title'] as String,
      deadline: DateTime.parse(json['deadline'] as String),
      status: GoalStatus.values.firstWhere(
        (item) => item.name == json['status'],
        orElse: () => GoalStatus.active,
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
