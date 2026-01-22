import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants/api_urls.dart';

class AdminApi {
        
  static Future<List<dynamic>> getPendingUsers() async {
    final res = await http.get( 
      Uri.parse("${ApiUrls.baseUrl}/api/admin/pending-users"),
    );

    final data = jsonDecode(res.body);
    return data["users"];
  }

  static Future<void> approveUser(String id) async {
    await http.put(
      Uri.parse("${ApiUrls.baseUrl}/api/admin/approve-user/$id"),
    );
  }

  static Future<void> rejectUser(String id) async {
    await http.put(
      Uri.parse("${ApiUrls.baseUrl}/api/admin/reject-user/$id"),
    );
  }
}
