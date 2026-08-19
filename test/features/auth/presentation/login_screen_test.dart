import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:task_manager/features/auth/domain/usecases/register_user.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_in.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_out.dart';
import 'package:task_manager/features/auth/domain/usecases/watch_auth_state.dart';
import 'package:task_manager/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:task_manager/features/auth/presentation/screens/login_screen.dart';

class _MockSignIn extends Mock implements SignIn {}

class _MockRegister extends Mock implements RegisterUser {}

class _MockSignOut extends Mock implements SignOut {}

class _MockWatch extends Mock implements WatchAuthState {}

void main() {
  testWidgets('login validates empty email and password', (tester) async {
    final watch = _MockWatch();
    when(() => watch()).thenAnswer((_) => const Stream.empty());

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => AuthBloc(
            signIn: _MockSignIn(),
            registerUser: _MockRegister(),
            signOut: _MockSignOut(),
            watchAuthState: watch,
          ),
          child: const LoginScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Sign in'));
    await tester.pump();

    expect(find.text('Email is required.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);
  });
}
