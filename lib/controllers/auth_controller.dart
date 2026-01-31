import 'package:flutter/material.dart';
import '../api/auth_api.dart';
import '../helpers/storage_helper.dart';

class AuthController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  // ---- REGISTER (كما كان سابقًا) ----
  Future<bool> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final res = await AuthApi.register(
        name: name,
        phone: phone,
        password: password,
      ); 

      if (res["success"] == true) return true;

      errorMessage = res["message"];
      return false;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ---- LOGIN مع حفظ SharedPreferences ----
  Future<String> login({
    required String phone,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final res = await AuthApi.login(
        phone: phone,
        password: password,
      );

      if (res["success"] == true) {
        // حفظ البيانات بعد تسجيل الدخول
        await StorageHelper.saveUser(
          token: res["token"],
          userId: res["user"]["_id"],
          role: res["user"]["role"],
          status: res["user"]["status"],
          name: res["user"]["name"],
          phone: res["user"]["phone"],
          avatar: res["user"]["avatar"],
        );
        return "success";
      } else {
        return res["message"] ?? "Erreur inconnue";
      }
    } catch (e) {
      return e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
