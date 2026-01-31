import 'package:shared_preferences/shared_preferences.dart';

class StorageHelper {
  static Future<void> saveUser({
    required String token,
    required String userId,
    required String role,
    required String status,
    required String name,
    required String phone,
    String? avatar,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
    await prefs.setString("userId", userId);
    await prefs.setString("role", role);
    await prefs.setString("status", status);
    await prefs.setString("name", name);
    await prefs.setString("phone", phone);
    if (avatar != null) {
      await prefs.setString("avatar", avatar);
    }
  }
// profile 
static Future<String?> getAvatar() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("avatar");
  }
static Future<String?> getName() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString("name");
}

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("userId");
  }

  static Future<String?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("role");
  }

  static Future<String?> getStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("status");
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
