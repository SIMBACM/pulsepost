import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveloginstate(String fullName) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool("isLoggedIn", true);
  await prefs.setString("fullName", fullName);
}

Future<void> deleteloginstate() async {
  final prefs = await SharedPreferences.getInstance();
  prefs.clear();
}

Future<void> markAsFollowed(String label) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool("followed_$label", true);
}

Future<bool> isLabelFollowed(String label) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool("followed_$label") ?? false;
}

class AppPreferences {
  static Future<void> saveDouble(String key, double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(key, value);
  }

  static Future<double?> getDouble(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(key);
  }

  static Future<void> saveInt(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value);
  }

  static Future<int?> getInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }
}
