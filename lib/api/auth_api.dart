import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants/api_urls.dart';

class AuthApi {
 static Future<Map<String, dynamic>> register({
  required String name,
  required String phone,
  required String password,
}) async {
  final url = Uri.parse("http://192.168.100.20:5000/api/auth/register");

  // print("➡️ REQUEST URL: $url");
  // print("➡️ BODY: $name | $phone | $password");

  final res = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "name": name,
      "phone": phone,
      "password": password,
    }),
  );

  print("⬅️ STATUS: ${res.statusCode}");
  print("⬅️ RESPONSE: ${res.body}");

  return jsonDecode(res.body);
}

  static Future<Map<String, dynamic>> login({
    required String phone,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse(ApiUrls.login),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "phone": phone,
        "password": password,
      }),
    );
    return jsonDecode(res.body);
  }
}
