import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Theme Cubit
class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences _prefs;
  static const String _themeKey = 'theme_mode';

  ThemeCubit({required SharedPreferences prefs})
    : _prefs = prefs,
      super(
        (prefs.getBool(_themeKey) ?? false) ? ThemeMode.dark : ThemeMode.light,
      );

  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await _prefs.setBool(_themeKey, newMode == ThemeMode.dark);
    emit(newMode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setBool(_themeKey, mode == ThemeMode.dark);
    emit(mode);
  }
}
