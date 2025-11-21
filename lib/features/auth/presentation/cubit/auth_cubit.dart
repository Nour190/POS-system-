import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

/// Cubit for authentication logic
class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  /// Login with email and password
  Future<void> login(String email, String password) async {
    try {
      emit(AuthLoading());
      // TODO: Implement login logic
      await Future.delayed(const Duration(seconds: 2)); // Simulated delay
      emit(AuthAuthenticated(email: email));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  /// Logout
  void logout() {
    emit(AuthInitial());
  }

  /// Check authentication status
  Future<void> checkAuthStatus() async {
    try {
      // TODO: Check stored token
      await Future.delayed(const Duration(milliseconds: 500));
      emit(AuthInitial());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}
