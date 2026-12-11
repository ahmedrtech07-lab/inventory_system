import 'package:shared_preferences/shared_preferences.dart';

class CashHelper {
  static SharedPreferences? sharedPreferences;

  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static Future<bool> putBoolean({
    required String key,
    required bool value,
  }) async {
    return await sharedPreferences?.setBool(key, value) ?? false;
  }

  static bool? getBoolean({
    required String key,
  }) {
    return sharedPreferences?.getBool(key);
  }
}