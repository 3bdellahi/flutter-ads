import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider with ChangeNotifier {
  String? _name;
  String? _phone;
  String? _avatar;
  String? get name => _name;
  String? get phone => _phone;
  String? get avatar => _avatar;

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString("name");
    _phone = prefs.getString("phone");
    _avatar = prefs.getString("avatar");
    notifyListeners(); // تنبيه جميع الواجهات بالتحديث
  }

  // // دالة لتحديث البيانات فوراً بعد التعديل (دون الحاجة لإعادة التحميل من prefs)
  // void updateUserInfo(String name, String phone, String? avatar) {
  //   _name = name;
  //   _phone = phone;
  //   _avatar = avatar;
  //   notifyListeners();
  // }
}