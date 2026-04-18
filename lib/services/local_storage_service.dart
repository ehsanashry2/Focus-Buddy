import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_settings.dart';
import '../models/goal.dart';
import '../models/study_session.dart';
import '../models/subject.dart';

class LocalStorageService {
  LocalStorageService._internal();

  static final LocalStorageService _instance = LocalStorageService._internal();

  factory LocalStorageService() => _instance;

  late SharedPreferences _prefs;

  static const _subjectsKey = 'subjects';
  static const _goalsKey = 'goals';
  static const _sessionsKey = 'sessions';
  static const _settingsKey = 'settings';

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<List<StudySubject>> loadSubjects() async {
    final raw = _prefs.getString(_subjectsKey);
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((item) => StudySubject.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<void> saveSubjects(List<StudySubject> subjects) async {
    await _prefs.setString(
      _subjectsKey,
      jsonEncode(subjects.map((item) => item.toJson()).toList()),
    );
  }

  Future<List<StudyGoal>> loadGoals() async {
    final raw = _prefs.getString(_goalsKey);
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((item) => StudyGoal.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<void> saveGoals(List<StudyGoal> goals) async {
    await _prefs.setString(
      _goalsKey,
      jsonEncode(goals.map((item) => item.toJson()).toList()),
    );
  }

  Future<List<StudySession>> loadSessions() async {
    final raw = _prefs.getString(_sessionsKey);
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((item) => StudySession.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<void> saveSessions(List<StudySession> sessions) async {
    await _prefs.setString(
      _sessionsKey,
      jsonEncode(sessions.map((item) => item.toJson()).toList()),
    );
  }

  Future<AppSettings> loadSettings() async {
    final raw = _prefs.getString(_settingsKey);
    if (raw == null) return AppSettings.defaults();
    return AppSettings.fromJson(Map<String, dynamic>.from(jsonDecode(raw)));
  }

  Future<void> saveSettings(AppSettings settings) async {
    await _prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }
}
