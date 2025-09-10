import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppTheme { system, light, dark }

class ThemeController extends GetxController {
  final Rx<AppTheme> currentTheme = AppTheme.system.obs;
  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt('theme') ?? 0;
    currentTheme.value = AppTheme.values[themeIndex];
    _applyTheme(currentTheme.value);
  }

  Future<void> changeTheme(AppTheme theme) async {
    currentTheme.value = theme;
    _applyTheme(theme);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('theme', theme.index);
  }

  void _applyTheme(AppTheme theme) {
    switch (theme) {
      case AppTheme.system:
        isDarkMode.value = Get.isPlatformDarkMode;
        break;
      case AppTheme.light:
        isDarkMode.value = false;
        break;
      case AppTheme.dark:
        isDarkMode.value = true;
        break;
    }

    // Update app theme
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  String getThemeName(AppTheme theme) {
    switch (theme) {
      case AppTheme.system:
        return 'System Default';
      case AppTheme.light:
        return 'Light Mode';
      case AppTheme.dark:
        return 'Dark Mode';
    }
  }

  IconData getThemeIcon(AppTheme theme) {
    switch (theme) {
      case AppTheme.system:
        return Icons.settings_suggest;
      case AppTheme.light:
        return Icons.light_mode;
      case AppTheme.dark:
        return Icons.dark_mode;
    }
  }
}