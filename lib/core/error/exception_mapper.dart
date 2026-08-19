import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:task_manager/core/error/failures.dart';

Failure mapException(Object error) {
  if (error is Failure) {
    return error;
  }
  if (error is FirebaseAuthException) {
    return AuthFailure(_authMessage(error.code));
  }
  if (error is FirebaseException) {
    if (error.code == 'unavailable' || error.code == 'network-request-failed') {
      return const NetworkFailure(
        "You're offline. Showing your locally saved tasks.",
      );
    }
    return const UnexpectedFailure('Unable to reach the cloud right now.');
  }
  if (error is DioException) {
    return const NetworkFailure('A network error occurred. Please try again.');
  }
  if (error is PlatformException) {
    return CacheFailure(error.message ?? 'Local storage is unavailable.');
  }
  return const UnexpectedFailure();
}

String _authMessage(String code) {
  return switch (code) {
    'invalid-email' => 'Enter a valid email address.',
    'user-disabled' => 'This account has been disabled.',
    'user-not-found' => 'No account found for that email.',
    'wrong-password' => 'Incorrect email or password.',
    'invalid-credential' => 'Incorrect email or password.',
    'email-already-in-use' => 'An account already exists for that email.',
    'weak-password' => 'Choose a stronger password (at least 6 characters).',
    'operation-not-allowed' => 'Email sign-in is not enabled for this project.',
    'too-many-requests' => 'Too many attempts. Please wait and try again.',
    'network-request-failed' => 'Check your internet connection and try again.',
    _ => 'Unable to authenticate. Please try again.',
  };
}
