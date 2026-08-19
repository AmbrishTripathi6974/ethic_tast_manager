part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = _Started;
  const factory AuthEvent.signInRequested({
    required String email,
    required String password,
  }) = _SignInRequested;
  const factory AuthEvent.registerRequested({
    required String email,
    required String password,
  }) = _RegisterRequested;
  const factory AuthEvent.signOutRequested() = _SignOutRequested;
  const factory AuthEvent.userChanged(AppUser? user) = _UserChanged;
}
