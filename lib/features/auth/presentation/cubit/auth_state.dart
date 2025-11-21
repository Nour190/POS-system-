part of 'auth_cubit.dart';

/// Base state for authentication
abstract class AuthState {
  const AuthState();
}

/// Initial state
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Loading state
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Authenticated state
class AuthAuthenticated extends AuthState {
  final String email;
  const AuthAuthenticated({required this.email});
}

/// Error state
class AuthError extends AuthState {
  final String message;
  const AuthError({required this.message});
}
