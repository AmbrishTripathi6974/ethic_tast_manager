import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/auth/domain/entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> watchAuthState();

  AppUser? get currentUser;

  Future<Result<AppUser>> signIn({
    required String email,
    required String password,
  });

  Future<Result<AppUser>> register({
    required String email,
    required String password,
  });

  Future<Result<void>> signOut();
}
