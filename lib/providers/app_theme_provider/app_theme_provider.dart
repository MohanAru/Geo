import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

class AppThemeState extends StateNotifier<ThemeMode> {
  AppThemeState() : super(ThemeMode.light);
  void toggleTheme() {
    state = state == ThemeMode.dark ? ThemeMode.dark : ThemeMode.light;
  }
}

final themeProvider = StateNotifierProvider<AppThemeState, ThemeMode>(
  (ref) => AppThemeState(),
);
