import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class AuthService {
  AuthService._internal();

  static final AuthService _instance = AuthService._internal();

  factory AuthService() => _instance;

  FirebaseAuth get _auth => FirebaseAuth.instance;

  Stream<User?> get authChanges =>
      Firebase.apps.isEmpty ? Stream<User?>.value(null) : _auth.authStateChanges();

  User? get currentUser => Firebase.apps.isEmpty ? null : _auth.currentUser;

  Future<void> register(String email, String password) async {
    _ensureConfigured();
    await _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> login(String email, String password) async {
    _ensureConfigured();
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> recoverPassword(String email) async {
    _ensureConfigured();
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> logout() async {
    if (Firebase.apps.isEmpty) return;
    await _auth.signOut();
  }

  void _ensureConfigured() {
    if (Firebase.apps.isEmpty) {
      throw StateError(
        'Firebase is not configured yet. Add your Firebase project options to firebase_options.dart.',
      );
    }
  }
}
