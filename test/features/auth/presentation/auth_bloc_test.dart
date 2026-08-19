import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:task_manager/core/error/failures.dart';
import 'package:task_manager/core/error/result.dart';
import 'package:task_manager/features/auth/domain/entities/app_user.dart';
import 'package:task_manager/features/auth/domain/usecases/register_user.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_in.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_out.dart';
import 'package:task_manager/features/auth/domain/usecases/watch_auth_state.dart';
import 'package:task_manager/features/auth/presentation/bloc/auth_bloc.dart';

class _MockSignIn extends Mock implements SignIn {}

class _MockRegister extends Mock implements RegisterUser {}

class _MockSignOut extends Mock implements SignOut {}

class _MockWatch extends Mock implements WatchAuthState {}

void main() {
  late _MockSignIn signIn;
  late _MockRegister registerUser;
  late _MockSignOut signOut;
  late _MockWatch watchAuthState;

  const user = AppUser(id: 'u1', email: 'a@b.com');

  setUp(() {
    signIn = _MockSignIn();
    registerUser = _MockRegister();
    signOut = _MockSignOut();
    watchAuthState = _MockWatch();
    when(() => watchAuthState()).thenAnswer((_) => const Stream.empty());
  });

  AuthBloc buildBloc() {
    return AuthBloc(
      signIn: signIn,
      registerUser: registerUser,
      signOut: signOut,
      watchAuthState: watchAuthState,
    );
  }

  blocTest<AuthBloc, AuthState>(
    'emits authenticated on successful sign in',
    build: buildBloc,
    act: (bloc) => bloc.add(
      const AuthEvent.signInRequested(email: 'a@b.com', password: 'secret1'),
    ),
    setUp: () {
      when(
        () => signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => const Success(user));
    },
    expect: () => [
      const AuthState.loading(),
      const AuthState.authenticated(user),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'emits unauthenticated with message on failed sign in',
    build: buildBloc,
    setUp: () {
      when(
        () => signIn(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer(
        (_) async => const Err(AuthFailure('Incorrect email or password.')),
      );
    },
    act: (bloc) => bloc.add(
      const AuthEvent.signInRequested(email: 'a@b.com', password: 'bad'),
    ),
    expect: () => [
      const AuthState.loading(),
      const AuthState.unauthenticated(message: 'Incorrect email or password.'),
    ],
  );
}
