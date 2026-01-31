import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/api_urls.dart';

class ProfileApi {
  static Future<void> updateProfile({
    required String userId,
    required String name,
    File? image,
  }) async {
    try {
      // 1. إعداد الرابط والطلب
      final uri = Uri.parse("${ApiUrls.baseUrl}/api/profile/update/$userId");
      final request = http.MultipartRequest("PUT", uri);

      request.fields["name"] = name;

      // 2. إضافة الصورة إذا وجدت
      if (image != null) {
        request.files.add(
          await http.MultipartFile.fromPath("avatar", image.path),
        );
      }

      // 3. إرسال الطلب واستقبال الرد
      final streamedResponse = await request.send();
      final res = await http.Response.fromStream(streamedResponse);

      // 4. معالجة الاستجابة (هنا كان الخطأ في الأقواس)
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final prefs = await SharedPreferences.getInstance();
        
        // التحقق من أن البيانات موجودة قبل محاولة القراءة منها لمنع الـ Crash
        final userData = data["user"] ?? data;

        if (userData["name"] != null) {
          await prefs.setString("name", userData["name"].toString());
        }

        if (userData["avatar"] != null) {
          await prefs.setString("avatar", userData["avatar"].toString());
        }

        print("Data saved locally successfully");
      } else {
        // إذا لم تكن الاستجابة 200، نطبع الخطأ
        print("Server Error: ${res.body}");
        throw Exception("Erreur serveur: ${res.statusCode}");
      }
    } catch (e) {
      // التقاط أي خطأ ومنع خروج التطبيق المفاجئ
      print("Critical Error in updateProfile: $e");
      rethrow; 
    }
  }
}