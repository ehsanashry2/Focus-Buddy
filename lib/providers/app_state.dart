import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/app_settings.dart';
import '../models/goal.dart';
import '../models/study_session.dart';
import '../models/subject.dart';
import '../services/firestore_sync_service.dart';
import '../services/local_storage_service.dart';

class AppState extends ChangeNotifier {
  final LocalStorageService localStorage;
  final FirestoreSyncService syncService;
  final _uuid = const Uuid();

  List<StudySubject> subjects = [];
  List<StudyGoal> goals = [];
  List<StudySession> sessions = [];
  AppSettings settings = AppSettings.defaults();
  bool isLoading = true;

  AppState({required this.localStorage, required this.syncService});

  Future<void> initialize() async {
    subjects = await localStorage.loadSubjects();
    goals = await localStorage.loadGoals();
    sessions = await localStorage.loadSessions();
    settings = await localStorage.loadSettings();
    isLoading = false;
    notifyListeners();
  }

  Future<void> addSubject(String name) async {
    final clean = name.trim();
    if (clean.isEmpty) throw ArgumentError('Subject name is required');
    subjects = [...subjects, StudySubject(id: _uuid.v4(), name: clean, createdAt: DateTime.now())];
    await _persist();
  }

  Future<void> updateSubject(String id, String name) async {
    final clean = name.trim();
    if (clean.isEmpty) throw ArgumentError('Subject name is required');
    subjects = subjects.map((item) => item.id == id ? item.copyWith(name: clean) : item).toList();
    await _persist();
  }

  Future<void> deleteSubject(String id) async {
    subjects = subjects.where((item) => item.id != id).toList();
    goals = goals.where((item) => item.subjectId != id).toList();
    sessions = sessions.where((item) => item.subjectId != id).toList();
    await _persist();
  }

  Future<void> addGoal(String subjectId, String title, DateTime deadline) async {
    final clean = title.trim();
    if (clean.isEmpty) throw ArgumentError('Goal title is required');
    goals = [...goals, StudyGoal(id: _uuid.v4(), subjectId: subjectId, title: clean, deadline: deadline, status: GoalStatus.active, createdAt: DateTime.now())];
    await _persist();
  }

  Future<void> toggleGoal(String id) async {
    goals = goals.map((item) => item.id == id ? item.copyWith(status: item.status == GoalStatus.completed ? GoalStatus.active : GoalStatus.completed) : item).toList();
    await _persist();
  }

  Future<void> deleteGoal(String id) async {
    goals = goals.where((item) => item.id != id).toList();
    await _persist();
  }

  Future<void> recordSession(String subjectId, int minutes) async {
    if (minutes < settings.focusMinutes / 2) return;
    sessions = [...sessions, StudySession(id: _uuid.v4(), subjectId: subjectId, minutes: minutes, completedAt: DateTime.now())];
    await _persist();
  }

  Future<void> updateSettings(AppSettings next) async {
    final safe = next.focusMinutes <= 0 || next.breakMinutes <= 0 ? AppSettings.defaults().copyWith(darkMode: next.darkMode) : next;
    settings = safe;
    await _persist();
  }

  int totalMinutesForSubject(String subjectId) => sessions.where((item) => item.subjectId == subjectId).fold(0, (sum, item) => sum + item.minutes);
  int get totalStudyMinutes => sessions.fold(0, (sum, item) => sum + item.minutes);
  int get completedGoals => goals.where((item) => item.status == GoalStatus.completed).length;
  List<StudyGoal> get upcomingGoals => goals.where((item) => item.status == GoalStatus.active && item.deadline.difference(DateTime.now()).inDays <= 3).toList();

  Future<void> syncNow() async {
    await syncService.syncAll(subjects: subjects, goals: goals, sessions: sessions, settings: settings);
  }

  Future<void> _persist() async {
    await localStorage.saveSubjects(subjects);
    await localStorage.saveGoals(goals);
    await localStorage.saveSessions(sessions);
    await localStorage.saveSettings(settings);
    notifyListeners();
    await syncNow();
  }
}
