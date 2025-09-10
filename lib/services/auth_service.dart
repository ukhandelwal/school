import 'dart:developer';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _key = 'authenticated';

  static Future<void> setAuthenticated(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  static Future<bool?> get isAuthenticated async {
    final prefs = await SharedPreferences.getInstance();
    final v = prefs.getBool(_key) ?? false;
    log('isAuthenticated - $v');
    return v;
  }
}
