import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final passwordValidatorProvider = StateProvider<PasswordValidation>((ref) {
  return PasswordValidation.empty();
});

class PasswordValidation {
  final bool hasMinLength;
  final bool hasLowercase;
  final bool hasUppercase;
  final bool hasNumber;
  final bool hasSpecial;

  PasswordValidation({
    required this.hasMinLength,
    required this.hasLowercase,
    required this.hasUppercase,
    required this.hasNumber,
    required this.hasSpecial,
  });

  factory PasswordValidation.from(String password) {
    return PasswordValidation(
      hasMinLength: password.length >= 8,
      hasLowercase: RegExp(r"[a-z]").hasMatch(password),
      hasUppercase: RegExp(r"[A-Z]").hasMatch(password),
      hasNumber: RegExp(r"[0-9]").hasMatch(password),
      hasSpecial: RegExp(r"[!@#\$&*~.,%^&()\-_=+{};:<>?/]").hasMatch(password),
    );
  }

  factory PasswordValidation.empty() {
    return PasswordValidation(
      hasMinLength: false,
      hasLowercase: false,
      hasUppercase: false,
      hasNumber: false,
      hasSpecial: false,
    );
  }

  bool get isValid =>
      hasMinLength && hasLowercase && hasUppercase && hasNumber && hasSpecial;
}
