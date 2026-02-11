import 'package:firebase_auth/firebase_auth.dart';
import 'package:hive/hive.dart';
import '../models/user_session_model.dart';
import '../providers/auth_provider.dart' as local_auth;

class AuthRepository {
  final local_auth.AuthProvider _provider = local_auth.AuthProvider();
  static const String sessionBoxName = 'userSession';

  Future<User?> signIn({
    required String email,
    required String password,
  }) async {
    final userCredential = await _provider.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (userCredential.user != null) {
      await _saveSession(userCredential.user!);
    }

    return userCredential.user;
  }

  Future<User?> signUp({
    required String email,
    required String password,
  }) async {
    final userCredential = await _provider.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (userCredential.user != null) {
      await _saveSession(userCredential.user!);
    }

    return userCredential.user;
  }

  Future<void> signOut() async {
    await _provider.signOut();
    await _clearSession();
  }

  Future<UserSessionModel?> getStoredSession() async {
    final box = await Hive.openBox<UserSessionModel>(sessionBoxName);
    if (box.isNotEmpty) {
      return box.getAt(0);
    }
    return null;
  }

  Future<void> _saveSession(User user) async {
    final box = await Hive.openBox<UserSessionModel>(sessionBoxName);
    final session = UserSessionModel(
      uid: user.uid,
      email: user.email ?? '',
      isLoggedIn: true,
    );
    await box.clear();
    await box.add(session);
  }

  Future<void> _clearSession() async {
    final box = await Hive.openBox<UserSessionModel>(sessionBoxName);
    await box.clear();
  }
}