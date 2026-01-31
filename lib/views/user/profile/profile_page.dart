import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/api_urls.dart';
import '../../../helpers/storage_helper.dart';
 

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? name;
  String? phone;
  String? avatar;
  bool isLoading = true; 

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
  final prefs = await SharedPreferences.getInstance();

  if (!mounted) return;

  setState(() {
    name = prefs.getString("name") ?? "Utilisateur";
    phone = prefs.getString("phone") ?? "";
    avatar = prefs.getString("avatar") ?? "";
    isLoading = false;
  });
}

  @override
  Widget build(BuildContext context) {
    // بناء رابط الصورة بطريقة آمنة
    final String fullAvatarUrl = (avatar != null && avatar!.isNotEmpty)
        ? "${ApiUrls.baseUrl}/uploads/profiles/$avatar"
        : "";

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // لون خلفية مريح
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: isLoading 
        ? const Center(child: CircularProgressIndicator()) // منع الانهيار أثناء التحميل
        : SingleChildScrollView( // لتجنب مشاكل المساحة في الشاشات الصغيرة
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // الصورة الشخصية مع معالجة الخطأ
                CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.grey[200],
                  child: ClipOval(
                    child: fullAvatarUrl.isNotEmpty
                        ? Image.network(
                            fullAvatarUrl,
                            width: 110,
                            height: 110,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => 
                              const Icon(Icons.person, size: 60, color: Colors.grey),
                          )
                        : const Icon(Icons.person, size: 60, color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 16),
                Text(
                  name ?? "Utilisateur",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  phone ?? "",
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                ),

                const SizedBox(height: 30),
                
                TextButton.icon(
                  onPressed: () async {
                    await StorageHelper.logout();
                    if (mounted) Navigator.pushReplacementNamed(context, "/login");
                  },
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text("Logout", style: TextStyle(color: Colors.red, fontSize: 16)),
                ),
              ],
            ),
          ),
    );
  }

  // ودجت مساعد لبناء الخيارات بشكل أنيق وسلس
  Widget _buildOptionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: iconColor.withOpacity(0.1),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}