part of 'pin_login_cubit.dart';

/// PIN login state
class PinLoginState {
  final String pin;
  final String selectedAccount;
  final String selectedRole;
  final bool isLoading;
  final bool isSuccess;
  final String? error;

  const PinLoginState({
    this.pin = '',
    this.selectedAccount = 'Mohamed Ahmed',
    this.selectedRole = 'Cashier',
    this.isLoading = false,
    this.isSuccess = false,
    this.error,
  });

  PinLoginState copyWith({
    String? pin,
    String? selectedAccount,
    String? selectedRole,
    bool? isLoading,
    bool? isSuccess,
    String? error,
  }) {
    return PinLoginState(
      pin: pin ?? this.pin,
      selectedAccount: selectedAccount ?? this.selectedAccount,
      selectedRole: selectedRole ?? this.selectedRole,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error ?? this.error,
    );
  }
}

/// Initial state
class PinLoginInitial extends PinLoginState {
  const PinLoginInitial();
}
