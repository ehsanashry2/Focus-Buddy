import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/app_settings.dart';
import '../models/goal.dart';
import '../models/study_session.dart';
import '../models/subject.dart';

class FirestoreSyncService {
  FirestoreSyncService._internal();

  static final FirestoreSyncService _instance = FirestoreSyncService._internal();

  factory FirestoreSyncService() => _instance;

  FirebaseFirestore get _firestore => FirebaseFirestore.instance;
  FirebaseAuth get _auth => FirebaseAuth.instance;

  String? get _uid => Firebase.apps.isEmpty ? null : _auth.currentUser?.uid;

  Future<void> configureOfflinePersistence() async {
    if (Firebase.apps.isEmpty) return;
    _firestore.settings = const Settings(persistenceEnabled: true);
  }

  Future<void> syncAll({
    required List<StudySubject> subjects,
    required List<StudyGoal> goals,
    required List<StudySession> sessions,
    required AppSettings settings,
  }) async {
    if (Firebase.apps.isEmpty) return;
    final uid = _uid;
    if (uid == null) return;
    final batch = _firestore.batch();
    final userDoc = _firestore.collection('users').doc(uid);
    batch.set(
      userDoc,
      {'updatedAt': FieldValue.serverTimestamp(), 'settings': settings.toJson()},
      SetOptions(merge: true),
    );
    for (final subject in subjects) {
      batch.set(userDoc.collection('subjects').doc(subject.id), subject.toJson());
    }
    for (final goal in goals) {
      batch.set(userDoc.collection('goals').doc(goal.id), goal.toJson());
    }
    for (final session in sessions) {
      batch.set(userDoc.collection('sessions').doc(session.id), session.toJson());
    }
    await batch.commit();
  }
}
