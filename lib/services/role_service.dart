import 'package:shared_preferences/shared_preferences.dart';

enum AppRole { driver, mechanic, admin }

class RoleService {
  static const _roleKey = 'selected_role';

  static Future<void> setRole(AppRole role) async {
    final prefs = await SharedPreferences.getInstance();
    final value = switch (role) {
      AppRole.driver => 'driver',
      AppRole.mechanic => 'mechanic',
      AppRole.admin => 'admin',
    };
    await prefs.setString(_roleKey, value);
  }

  static Future<AppRole?> get role async {
    final prefs = await SharedPreferences.getInstance();
    final v = prefs.getString(_roleKey);
    switch (v) {
      case 'driver':
        return AppRole.driver;
      case 'mechanic':
        return AppRole.mechanic;
      case 'admin':
        return AppRole.admin;
      default:
        return null;
    }
  }

  static Future<bool> get hasRole async => (await role) != null;

  // Optional helpers
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_roleKey);
  }
}
