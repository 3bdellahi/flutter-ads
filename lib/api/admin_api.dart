// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../core/constants/api_urls.dart';

// class AdminApi {
        
//   static Future<List<dynamic>> getPendingUsers() async {
//     final res = await http.get( 
//       Uri.parse("${ApiUrls.baseUrl}/api/admin/pending-users"),
//     );

//     final data = jsonDecode(res.body);
//     return data["users"];
//   }

//   static Future<void> approveUser(String id) async {
//     await http.put(
//       Uri.parse("${ApiUrls.baseUrl}/api/admin/approve-user/$id"),
//     );
//   }

//   static Future<void> rejectUser(String id) async {
//     await http.put(
//       Uri.parse("${ApiUrls.baseUrl}/api/admin/reject-user/$id"),
//     );
//   }
// }




import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants/api_urls.dart';

class AdminApi {
  
  static Future<List<dynamic>> getPendingUsers() async {
    final res = await http.get( 
      Uri.parse("${ApiUrls.baseUrl}/api/admin/pending-users"),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data["users"];
    } else {
      throw Exception("Erreur lors du chargement des utilisateurs");
    }
  }

  static Future<void> approveUser(String id) async {
    final res = await http.put(
      Uri.parse("${ApiUrls.baseUrl}/api/admin/approve-user/$id"),
    );

    // ✅ التأكد من أن السيرفر استجاب بنجاح (200 أو 201)
    if (res.statusCode != 200) {
      throw Exception("Échec de l'approbation : ${res.body}");
    }
  }

  static Future<void> rejectUser(String id) async {
    final res = await http.put(
      Uri.parse("${ApiUrls.baseUrl}/api/admin/reject-user/$id"),
    );

    // ✅ التأكد من النجاح
    if (res.statusCode != 200) {
      throw Exception("Échec du rejet : ${res.body}");
    }
  }
}
