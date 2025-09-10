import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../controllers/theme_controller.dart'; // reuse app ThemeController

class AdminSettingsController extends GetxController {
  final userName = 'Admin User'.obs;
  final userRole = 'Admin'.obs;
  final userId = 'ADM-001'.obs;

  final notifications = true.obs;
  final location = true.obs;
  final darkMode = false.obs;
  final autoRefresh = true.obs;

  final _box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    notifications.value = _box.read('admin_notifications') ?? true;
    location.value = _box.read('admin_location') ?? true;
    darkMode.value = Get.find<ThemeController>().isDarkMode.value;
    autoRefresh.value = _box.read('admin_auto_refresh') ?? true;
  }

  void toggleNotifications(bool v) {
    notifications.value = v;
    _box.write('admin_notifications', v);
  }

  void toggleLocation(bool v) {
    location.value = v;
    _box.write('admin_location', v);
  }

  void toggleDark(bool v) {
    darkMode.value = v;
    final theme = Get.find<ThemeController>();
    theme.changeTheme(v ? AppTheme.dark : AppTheme.light);
  }

  void toggleAutoRefresh(bool v) {
    autoRefresh.value = v;
    _box.write('admin_auto_refresh', v);
  }

  void changeBrandColor(int colorValue) {
    // Get.find<ThemeController>().setCustomSeed(Color(colorValue));
  }

  void showComingSoon(String title) {
    Get.snackbar(title, 'Coming soon', snackPosition: SnackPosition.BOTTOM);
  }

  void logout() {
    Get.offAllNamed('/role');
  }
}
