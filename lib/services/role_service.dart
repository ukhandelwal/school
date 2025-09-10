import 'package:get_storage/get_storage.dart';

enum AppRole { driver, mechanic, admin }

class RoleService {
  static final _box = GetStorage();
  static const _roleKey = 'selected_role';

  static void setRole(AppRole role) {
    _box.write(_roleKey, switch (role) {
      AppRole.driver => 'driver',
      AppRole.mechanic => 'mechanic',
      AppRole.admin => 'admin',
    });
  }

  static AppRole? get role {
    final v = _box.read<String>(_roleKey);
    switch (v) {
      case 'driver': return AppRole.driver;
      case 'mechanic': return AppRole.mechanic;
      case 'admin': return AppRole.admin;
      default: return null;
    }
  }

  static bool get hasRole => role != null;
}
