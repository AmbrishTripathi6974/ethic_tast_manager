import 'package:task_manager/core/error/exception_mapper.dart';
import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/core/preferences/preferences_local_data_source.dart';
import 'package:task_manager/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:task_manager/features/auth/domain/entities/app_user.dart';
import 'package:task_manager/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required PreferencesLocalDataSource preferences,
  }) : _remote = remote,
       _preferences = preferences;

  final AuthRemoteDataSource _remote;
  final PreferencesLocalDataSource _preferences;

  @override
  AppUser? get currentUser {
    final user = _remote.currentUser;
    return user == null ? null : AuthRemoteDataSource.toDomain(user);
  }

  @override
  Stream<AppUser?> watchAuthState() {
    return _remote.watchAuthState().asyncMap((user) async {
      if (user == null) {
        await _preferences.clearLastUserId();
        return null;
      }
      await _preferences.setLastUserId(user.uid);
      return AuthRemoteDataSource.toDomain(user);
    });
  }

  @override
  Future<Result<AppUser>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remote.signIn(
        email: email.trim(),
        password: password,
      );
      await _preferences.setLastUserId(user.uid);
      return Success(AuthRemoteDataSource.toDomain(user));
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<AppUser>> register({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remote.register(
        email: email.trim(),
        password: password,
      );
      await _preferences.setLastUserId(user.uid);
      return Success(AuthRemoteDataSource.toDomain(user));
    } catch (error) {
      return Err(mapException(error));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await _remote.signOut();
      await _preferences.clearLastUserId();
      return const Success(null);
    } catch (error) {
      return Err(mapException(error));
    }
  }
}
