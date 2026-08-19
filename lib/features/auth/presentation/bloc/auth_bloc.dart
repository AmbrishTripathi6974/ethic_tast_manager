import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:task_manager/features/auth/domain/entities/app_user.dart';
import 'package:task_manager/features/auth/domain/usecases/register_user.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_in.dart';
import 'package:task_manager/features/auth/domain/usecases/sign_out.dart';
import 'package:task_manager/features/auth/domain/usecases/watch_auth_state.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required SignIn signIn,
    required RegisterUser registerUser,
    required SignOut signOut,
    required WatchAuthState watchAuthState,
  }) : _signIn = signIn,
       _registerUser = registerUser,
       _signOut = signOut,
       _watchAuthState = watchAuthState,
       super(const AuthState.unknown()) {
    on<_Started>(_onStarted);
    on<_SignInRequested>(_onSignInRequested);
    on<_RegisterRequested>(_onRegisterRequested);
    on<_SignOutRequested>(_onSignOutRequested);
    on<_UserChanged>(_onUserChanged);
  }

  final SignIn _signIn;
  final RegisterUser _registerUser;
  final SignOut _signOut;
  final WatchAuthState _watchAuthState;
  StreamSubscription<AppUser?>? _subscription;

  Future<void> _onStarted(_Started event, Emitter<AuthState> emit) async {
    await _subscription?.cancel();
    _subscription = _watchAuthState().listen((user) {
      add(AuthEvent.userChanged(user));
    });
  }

  Future<void> _onSignInRequested(
    _SignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _signIn(email: event.email, password: event.password);
    result.fold(
      onSuccess: (user) => emit(AuthState.authenticated(user)),
      onFailure: (failure) =>
          emit(AuthState.unauthenticated(message: failure.message)),
    );
  }

  Future<void> _onRegisterRequested(
    _RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _registerUser(
      email: event.email,
      password: event.password,
    );
    result.fold(
      onSuccess: (user) => emit(AuthState.authenticated(user)),
      onFailure: (failure) =>
          emit(AuthState.unauthenticated(message: failure.message)),
    );
  }

  Future<void> _onSignOutRequested(
    _SignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    final result = await _signOut();
    result.fold(
      onSuccess: (_) => emit(const AuthState.unauthenticated()),
      onFailure: (failure) =>
          emit(AuthState.unauthenticated(message: failure.message)),
    );
  }

  void _onUserChanged(_UserChanged event, Emitter<AuthState> emit) {
    final user = event.user;
    if (user == null) {
      emit(const AuthState.unauthenticated());
    } else {
      emit(AuthState.authenticated(user));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
