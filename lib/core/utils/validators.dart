// /// Form validators for common use cases
// class Validators {
//   /// Validate email
//   static String? validateEmail(String? value) {
//     if (value?.isEmpty ?? true) {
//       return 'Email is required';
//     }
//     if (!value!.contains('@') || !value.contains('.')) {
//       return 'Enter a valid email';
//     }
//     return null;
//   }
//
//   /// Validate password
//   static String? validatePassword(String? value) {
//     if (value?.isEmpty ?? true) {
//       return 'Password is required';
//     }
//     if (value!.length < 6) {
//       return 'Password must be at least 6 characters';
//     }
//     return null;
//   }
//
//   /// Validate name
//   static String? validateName(String? value) {
//     if (value?.isEmpty ?? true) {
//       return 'Name is required';
//     }
//     if (value!.length < 2) {
//       return 'Name must be at least 2 characters';
//     }
//     return null;
//   }
//
//   /// Validate phone number
//   static String? validatePhoneNumber(String? value) {
//     if (value?.isEmpty ?? true) {
//       return 'Phone number is required';
//     }
//     if (!value!.isNumeric()) {
//       return 'Phone number must contain only digits';
//     }
//     if (value.length < 10) {
//       return 'Phone number must be at least 10 digits';
//     }
//     return null;
//   }
// }
//
// extension on String {
//   bool isNumeric() => double.tryParse(this) != null;
// }
