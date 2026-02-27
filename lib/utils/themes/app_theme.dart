import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: const Color(0xFFF7634F),
    colorScheme: ColorScheme.light(
      background: Colors.white,
      onBackground: Colors.black,
      primary: Color(0xFFF7634F),
    ),
    cardColor: Colors.white,
    dividerColor: Colors.grey.shade300,
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212),
    primaryColor: const Color(0xFFF7634F),
    colorScheme: const ColorScheme.dark(
      background: Color(0xFF121212),
      onBackground: Colors.white,
      primary: Color(0xFFF7634F),
    ),
    cardColor: const Color(0xFF1E1E1E),
    dividerColor: Colors.grey,
  );

  // Heading Style
  static TextStyle headingStyle(BuildContext context) => TextStyle(
    fontFamily: 'Gantari',
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    height: 1,
    letterSpacing: -0.2,
    color:
        Theme.of(context).textTheme.titleLarge?.color ??
        const Color.fromRGBO(29, 29, 26, 1),
  );

  // Body Title Style
  static TextStyle bodyTitle(BuildContext context) => TextStyle(
    fontFamily: 'Gantari',
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0.0,
    color: Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black,
  );

  // Body Content Style
  static TextStyle bodycontentStyle(BuildContext context) => TextStyle(
    fontFamily: 'Gantari',
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    height: 1.5,
    letterSpacing: 0.0,
    color:
        Theme.of(context).textTheme.bodyMedium?.color ??
        const Color.fromRGBO(12, 12, 12, 1),
  );

  // Button Text Style
  static TextStyle buttonTextStyle(BuildContext context) => TextStyle(
    fontFamily: 'Gantari',
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 1,
    letterSpacing: 0.3,
    color: Theme.of(context).textTheme.labelLarge?.color ?? Colors.white,
  );
}
