import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../core/constants/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileApi {
  static Future<void> updateProfile({
    required String userId,
    required String name,
    File? image,
  }) async {
    // إرسال الـ ID في نهاية الرابط
    final uri = Uri.parse("${ApiUrls.updateProfile}/$userId");
    final request = http.MultipartRequest("PUT", uri);

    request.fields["name"] = name;

    if (image != null) {
      request.files.add(
        await http.MultipartFile.fromPath("avatar", image.path),
      );
    }

    final response = await request.send();
    final res = await http.Response.fromStream(response);

    if (response.statusCode == 200) {
      final data = jsonDecode(res.body);
      final prefs = await SharedPreferences.getInstance();
      
      // تحديث البيانات محلياً
      await prefs.setString("name", data["user"]["name"]);
      if (data["user"]["avatar"] != null) {
        await prefs.setString("avatar", data["user"]["avatar"]);
      }
    } else {
      print("Raw Server Error: ${res.body}");
      throw Exception("Server Error: ${response.statusCode}");
    }
  }
}
