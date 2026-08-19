import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/auth/domain/entities/app_user.dart';
import 'package:task_manager/features/auth/domain/repositories/auth_repository.dart';

class SignIn {
  const SignIn(this._repository);

  final AuthRepository _repository;

  Future<Result<AppUser>> call({
    required String email,
    required String password,
  }) {
    return _repository.signIn(email: email, password: password);
  }
}
