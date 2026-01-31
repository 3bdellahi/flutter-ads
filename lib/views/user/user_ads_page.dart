// import 'package:flutter/material.dart';
// import '../../api/ad_api.dart';
// import '../../core/constants/api_urls.dart';

// class UserAdsPage extends StatelessWidget {
//   const UserAdsPage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Toutes les annonces"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.add),
//             onPressed: () {
//               Navigator.pushNamed(context, "/add-ad");
//             },
//           ),
//         ],
//       ),
//       body: FutureBuilder<List<dynamic>>(
//         future: AdApi.getApprovedAds(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (snapshot.hasError) {
//             return const Center(child: Text("Erreur serveur"));
//           }

//           final ads = snapshot.data ?? [];

//           if (ads.isEmpty) {
//             return const Center(child: Text("Aucune annonce disponible"));
//           }

//           return ListView.builder(
//             itemCount: ads.length,
//             itemBuilder: (context, index) {
//               final ad = ads[index];

//              return Card(
//   margin: const EdgeInsets.all(10),
//   child: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [

//       // 🖼️ IMAGE
//       if (ad["images"] != null && ad["images"].isNotEmpty)
//         Image.network(
//           "${ApiUrls.baseUrl}/uploads/ads/${ad["images"][0]}",
//           height: 180,
//           width: double.infinity,
//           fit: BoxFit.cover,
//           errorBuilder: (context, error, stackTrace) {
//             return const Padding(
//               padding: EdgeInsets.all(8),
//               child: Text("❌ Image non disponible"),
//             );
//           },
//         ),

//       Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               ad["title"],
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 6),

//             Text(ad["description"] ?? ""),

//             const SizedBox(height: 8),

//             Row(
//               children: [
//                 const Icon(Icons.category, size: 16),
//                 const SizedBox(width: 6),
//                 Text("Catégorie: ${ad["category"]}"),
//               ],
//             ),

//             const SizedBox(height: 4),

//             Row(
//               children: [
//                 const Icon(Icons.phone, size: 16),
//                 const SizedBox(width: 6),
//                 Text("Téléphone: ${ad["phone"]}"),
//               ],
//             ),

//             const SizedBox(height: 4),

//             Row(
//               children: [
//                 const Icon(Icons.attach_money, size: 16),
//                 const SizedBox(width: 6),
//                 Text("Prix: ${ad["price"]}"),
//               ],
//             ),
//           ],
//         ),
//       ),
//     ],
//   ),
// );

//             },
//           );
//         },
//       ),
//     );
//   }
// }
