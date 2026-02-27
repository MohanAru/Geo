import 'package:flutter/material.dart';

class UIHelper {
  static const double _VerticalSpaceExtraSmall = 4.0;
  static const double _VerticalSpaceSmall = 8.0;
  static const double _VerticalSpaceMedium = 16.0;
  static const double _VerticalSpaceLarge = 24.0;
  static const double _VerticalSpaceExtraLarge = 48;
  static const double _VerticalSpaceExtraLarge1 = 58;
  static const double _VerticalSpaceExtraLarge2 = 78;
  static const double _VerticalSpaceExtraLarge3 = 178;
  static const double _VerticalSpaceExtraLarge4 = 240;

  static const double _HorizontalSpaceExtraSmall = 4;
  static const double _HorizontalSpaceSmall = 8.0;
  static const double _HorizontalSpaceMedium = 16.0;
  static const double _HorizontalSpaceLarge = 24.0;
  static const double _HorizontalSpaceExtraLarge = 48.0;
  static const double _HorizontalSpaceExtraLarge1 = 80.0;

  static SizedBox verticalSpaceExtraSmall() =>
      verticalSpace(_VerticalSpaceExtraSmall);
  static SizedBox verticalSpaceSmall() => verticalSpace(_VerticalSpaceSmall);
  static SizedBox verticalSpaceMedium() => verticalSpace(_VerticalSpaceMedium);
  static SizedBox verticalSpaceLarge() => verticalSpace(_VerticalSpaceLarge);
  static SizedBox verticalSpaceExtraLarge() =>
      verticalSpace(_VerticalSpaceExtraLarge);
  static SizedBox verticalSpaceExtraLarge1() =>
      verticalSpace(_VerticalSpaceExtraLarge1);
  static SizedBox verticalSpaceExtraLarge2() =>
      verticalSpace(_VerticalSpaceExtraLarge2);
  static SizedBox verticalSpaceExtraLarge3() =>
      verticalSpace(_VerticalSpaceExtraLarge3);
  static SizedBox verticalSpaceExtraLarge4() =>
      verticalSpace(_VerticalSpaceExtraLarge4);

  static SizedBox verticalSpace(double height) => SizedBox(height: height);

  static SizedBox horizontalSpaceExtraSmall() =>
      horizontalSpace(_HorizontalSpaceExtraSmall);
  static SizedBox horizontalSpaceSmall() =>
      horizontalSpace(_HorizontalSpaceSmall);
  static SizedBox horizontalSpaceMedium() =>
      horizontalSpace(_HorizontalSpaceMedium);
  static SizedBox horizontalSpaceLarge() =>
      horizontalSpace(_HorizontalSpaceLarge);
  static SizedBox horizontalSpaceExtraLarge() =>
      horizontalSpace(_HorizontalSpaceExtraLarge);
  static SizedBox horizontalSpaceExtraLarge1() =>
      horizontalSpace(_HorizontalSpaceExtraLarge1);

  static SizedBox horizontalSpace(double width) => SizedBox(width: width);
  // ---------- VALIDATION HELPERS ----------

  static String? validateEmailOrMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Field cannot be empty";
    }

    final input = value.trim();

    // ✅ Strict email pattern
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

    // ✅ Strict Indian mobile: only digits, must be 10 digits, starts with 6–9
    final mobileRegex = RegExp(r'^[6-9][0-9]{9}$');

    // ✅ Reject if user mixes letters and digits (like "abc123")
    final hasLetters = RegExp(r'[a-zA-Z]').hasMatch(input);
    final hasDigits = RegExp(r'\d').hasMatch(input);
    if (hasLetters && hasDigits && !emailRegex.hasMatch(input)) {
      return "Enter a valid Email ID or Mobile Number";
    }

    // ✅ Main validation
    if (emailRegex.hasMatch(input) || mobileRegex.hasMatch(input)) {
      return null; // Valid input
    }

    return "Enter a valid Email ID or Mobile Number";
  }

  /// 🔐 Password validation
  /// Must contain:
  /// - At least 8 characters
  /// - One uppercase
  /// - One lowercase
  /// - One number
  /// - One special character
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password cannot be empty";
    }

    final passwordRegex = RegExp(
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~_])[A-Za-z\d!@#\$&*~_]{8,}$');

    if (!passwordRegex.hasMatch(value)) {
      return "Password must be at least 8 characters,\ninclude upper, lower, number & special character";
    }

    return null; // ✅ Valid password
  }
}
