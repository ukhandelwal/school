import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';

class ThemeColors {
  static Color get primary => const Color(0xFF1565C0); // use Theme.of(context).colorScheme.primary where possible
  static Color get secondary => const Color(0xFF00BFA6);

  static Color background(BuildContext context) {
    return Theme.of(context).colorScheme.surfaceContainerHighest; // uses theme’s surface variant
  }

  static Color cardBackground(BuildContext context) {
    return Theme.of(context).colorScheme.surface;
  }

  static Color textPrimary(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface;
  }

  static Color textSecondary(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface.withOpacity(0.7);
  }

  static Color textTertiary(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface.withOpacity(0.5);
  }

  static Color border(BuildContext context) {
    return Theme.of(context).dividerColor;
  }

  static Color success(BuildContext context) => const Color(0xFF48BB78);
  static Color warning(BuildContext context) => const Color(0xFFED8936);
  static Color error(BuildContext context) => const Color(0xFFF56565);
  static Color info(BuildContext context) => const Color(0xFF4299E1);
}
