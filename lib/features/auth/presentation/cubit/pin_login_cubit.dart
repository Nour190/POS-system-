import 'package:flutter_bloc/flutter_bloc.dart';

part 'pin_login_state.dart';

/// Cubit for managing PIN login flow
class PinLoginCubit extends Cubit<PinLoginState> {
  PinLoginCubit() : super(PinLoginInitial());

  /// Add a digit to the PIN
  void addDigit(String digit) {
    if (state.pin.length < 6) {
      final newPin = state.pin + digit;
      emit(state.copyWith(pin: newPin));
    }
  }

  /// Remove last digit from PIN
  void deleteDigit() {
    if (state.pin.isNotEmpty) {
      final newPin = state.pin.substring(0, state.pin.length - 1);
      emit(state.copyWith(pin: newPin));
    }
  }

  /// Select an account
  void selectAccount(String account, String role) {
    emit(state.copyWith(selectedAccount: account, selectedRole: role));
  }

  /// Reset PIN
  void resetPin() {
    emit(state.copyWith(pin: ''));
  }

  /// Submit PIN and authenticate
  Future<void> submitPin() async {
    if (state.pin.length != 6) return;

    emit(state.copyWith(isLoading: true));
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
      ));
      
      // Reset after success
      resetPin();
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Invalid PIN',
      ));
    }
  }
}
