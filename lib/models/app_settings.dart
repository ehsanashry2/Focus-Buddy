class AppSettings {
  final int focusMinutes;
  final int breakMinutes;
  final bool notificationsEnabled;
  final bool darkMode;
  final String breakExercise;

  const AppSettings({
    required this.focusMinutes,
    required this.breakMinutes,
    required this.notificationsEnabled,
    required this.darkMode,
    required this.breakExercise,
  });

  factory AppSettings.defaults() {
    return const AppSettings(
      focusMinutes: 25,
      breakMinutes: 5,
      notificationsEnabled: true,
      darkMode: false,
      breakExercise: 'Eye rest and neck stretch',
    );
  }

  AppSettings copyWith({
    int? focusMinutes,
    int? breakMinutes,
    bool? notificationsEnabled,
    bool? darkMode,
    String? breakExercise,
  }) {
    return AppSettings(
      focusMinutes: focusMinutes ?? this.focusMinutes,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkMode: darkMode ?? this.darkMode,
      breakExercise: breakExercise ?? this.breakExercise,
    );
  }

  Map<String, dynamic> toJson() => {
        'focusMinutes': focusMinutes,
        'breakMinutes': breakMinutes,
        'notificationsEnabled': notificationsEnabled,
        'darkMode': darkMode,
        'breakExercise': breakExercise,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      focusMinutes: json['focusMinutes'] as int? ?? 25,
      breakMinutes: json['breakMinutes'] as int? ?? 5,
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      darkMode: json['darkMode'] as bool? ?? false,
      breakExercise: json['breakExercise'] as String? ?? 'Eye rest and neck stretch',
    );
  }
}
