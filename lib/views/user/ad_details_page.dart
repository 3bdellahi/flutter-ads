import 'package:flutter/material.dart';
import '../../core/constants/api_urls.dart';

class AdDetailsPage extends StatelessWidget {
  const AdDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 👈 استلام الإعلان من الصفحة السابقة
    final Map<String, dynamic> ad =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    String imageUrl = "";
    if (ad["images"] != null && ad["images"].isNotEmpty) {
      imageUrl = "${ApiUrls.baseUrl}/uploads/ads/${ad["images"][0]}";
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(ad["title"] ?? "Annonce"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🖼️ صورة الإعلان
            imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  )
                : Container(
                    height: 250,
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.image, size: 80)),
                  ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // العنوان
                  Text(
                    ad["title"] ?? "",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // السعر
                  Text(
                    "${ad["price"]} MRU",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // التصنيف
                  Text(
                    ad["category"] ?? "",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const Divider(height: 32),

                  // الوصف
                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(ad["description"] ?? ""),

                  const Divider(height: 32),

                  // 📞 رقم الهاتف
                  const Text(
                    "Contact",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ad["phone"] ?? "",
                    style: const TextStyle(fontSize: 18),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
