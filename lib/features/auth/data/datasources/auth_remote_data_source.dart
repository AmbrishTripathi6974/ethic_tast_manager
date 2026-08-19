import 'package:firebase_auth/firebase_auth.dart';
import 'package:task_manager/features/auth/domain/entities/app_user.dart';

class AuthRemoteDataSource {
  AuthRemoteDataSource(this._auth);

  final FirebaseAuth _auth;

  User? get currentUser => _auth.currentUser;

  Stream<User?> watchAuthState() => _auth.authStateChanges();

  Future<User> signIn({required String email, required String password}) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user!;
  }

  Future<User> register({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user!;
  }

  Future<void> signOut() => _auth.signOut();

  static AppUser toDomain(User user) {
    return AppUser(id: user.uid, email: user.email ?? '');
  }
}
