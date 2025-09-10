import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school/controllers/theme_controller.dart';
import '../services/auth_service.dart';

class SettingsController extends GetxController {
  // User preferences
  var notificationsEnabled = true.obs;
  var locationEnabled = true.obs;
  var darkModeEnabled = Get.find<ThemeController>().isDarkMode;
  var autoStartTrips = false.obs;

  // App info
  final String appVersion = '1.2.0';
  final String buildNumber = '20230908';

  // User data
  final userName = 'John Doe'.obs;
  final userRole = 'Driver'.obs;
  final userId = 'D-12345'.obs;

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
  }

  void toggleLocation(bool value) {
    locationEnabled.value = value;
  }

  void toggleDarkMode(bool value) {
    darkModeEnabled.value = value;
    if(value){
      Get.find<ThemeController>().changeTheme(AppTheme.dark);
    }else{
      Get.find<ThemeController>().changeTheme(AppTheme.light);
    }
  }

  void toggleAutoStart(bool value) {
    autoStartTrips.value = value;
  }

  void showComingSoon(String feature) {
    Get.snackbar(
      feature,
      'Coming soon!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue[100],
      colorText: Colors.black,
    );
  }

  void logout() {
    AuthService.setAuthenticated(false);
    Get.offAllNamed('/role');
    Get.snackbar(
      'Logged Out',
      'You have been successfully logged out',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green[100],
      colorText: Colors.black,
      duration: const Duration(seconds: 2),
    );
  }

  void showAppInfo() {
    Get.dialog(
      AlertDialog(
        title: const Text('App Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version: $appVersion'),
            Text('Build: $buildNumber'),
            const SizedBox(height: 8),
            const Text('School Bus Tracker'),
            const Text('© 2023 School Transport Inc.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}