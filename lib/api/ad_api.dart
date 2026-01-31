import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../core/constants/api_urls.dart';

class AdApi {

  /// 🔹 إنشاء إعلان مع صورة
  static Future<Map<String, dynamic>> createAdWithImage({
    required String title,
    required String category,
    required String price,
    required String description,
    required String phone,
    required String userId,
    File? image,
  }) async {

    final uri = Uri.parse("${ApiUrls.baseUrl}/api/ads");
    final request = http.MultipartRequest("POST", uri);

    // 📌 البيانات النصية
    request.fields["title"] = title;
    request.fields["category"] = category;
    request.fields["price"] = price;
    request.fields["description"] = description;
    request.fields["phone"] = phone;
    request.fields["user"] = userId;

    // 🖼️ الصورة
    if (image != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "image", // ⚠️ نفس الاسم في Node.js
          image.path,
        ),
      );
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    return jsonDecode(response.body);
  }
    //  admin api
  /// 🔹 الإعلانات المقبولة (للمستخدم)
  static Future<List<dynamic>> getApprovedAds() async {
    final res = await http.get(
      Uri.parse("${ApiUrls.baseUrl}/api/ads"),
    );
    return jsonDecode(res.body)["ads"];
  }

  /// 🔹 الإعلانات المعلقة (للأدمن)
  static Future<List<dynamic>> getPendingAds() async {
    final res = await http.get(
      Uri.parse("${ApiUrls.baseUrl}/api/admin/pending-ads"),
    );
    return jsonDecode(res.body)["ads"];
  }

  /// 🔹 قبول إعلان
  static Future<void> approveAd(String id) async {
    await http.put(
      Uri.parse("${ApiUrls.baseUrl}/api/admin/approve-ad/$id"),
    );
  }

  /// 🔹 رفض إعلان
  static Future<void> rejectAd(String id) async {
    await http.put(
      Uri.parse("${ApiUrls.baseUrl}/api/admin/reject-ad/$id"),
    );
  }

  /// 🔹 جلب إعلانات المستخدم
 static Future<List<dynamic>> getMyAds(String userId) async {
  final res = await http.get(
    // لاحظ أضفنا /ads في المنتصف
    Uri.parse("${ApiUrls.baseUrl}/api/ads/my-ads/$userId"), 
  );

  if (res.statusCode == 200) {
    final data = jsonDecode(res.body);
    return data["ads"];
  } else {
    // debugPrint("Server Error: ${res.body}");
    return [];
  }
}
}
