import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../controllers/theme_controller.dart';

class MechanicSettingsController extends GetxController {
  final userName = 'Jane Smith'.obs;
  final userRole = 'Mechanic'.obs;
  final userId = 'MECH-018'.obs;

  final notifications = true.obs;
  final allowCamera = true.obs;
  final darkMode = false.obs;
  final autoSync = true.obs;

  final _box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    notifications.value = _box.read('mech_notifications') ?? true;
    allowCamera.value = _box.read('mech_camera') ?? true;
    darkMode.value = Get.find<ThemeController>().isDarkMode.value;
    autoSync.value = _box.read('mech_auto_sync') ?? true;
  }

  void toggleNotifications(bool v) {
    notifications.value = v;
    _box.write('mech_notifications', v);
  }

  void toggleCamera(bool v) {
    allowCamera.value = v;
    _box.write('mech_camera', v);
  }

  void toggleDark(bool v) {
    darkMode.value = v;
    Get.find<ThemeController>().changeTheme(v ? AppTheme.dark : AppTheme.light);
  }

  void toggleAutoSync(bool v) {
    autoSync.value = v;
    _box.write('mech_auto_sync', v);
  }

  void logout() {
    Get.offAllNamed('/role');
  }
}
