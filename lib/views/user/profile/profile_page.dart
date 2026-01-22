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

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString("name");
      phone = prefs.getString("phone");
      avatar = prefs.getString("avatar");
    });
  }

  @override
  Widget build(BuildContext context) {
    String avatarUrl = avatar != null && avatar!.isNotEmpty
        ? "${ApiUrls.baseUrl}/uploads/profiles/$avatar"
        : "";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // 🖼️ صورة البروفايل
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.grey[300],
              backgroundImage:
                  avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
              child: avatarUrl.isEmpty
                  ? const Icon(Icons.person, size: 60, color: Colors.white)
                  : null,
            ),

            const SizedBox(height: 16),

            // 👤 الاسم
            Text(
              name ?? "",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // 📞 الهاتف
            Text(
              phone ?? "",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // ✏️ تعديل البروفايل
            ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text("Edit Profile"),
              // داخل ProfilePage
onPressed: () async {
  // انتظر نتيجة العودة
  final result = await Navigator.pushNamed(context, "/edit-profile");
  
  // إذا عادت النتيجة بـ true، قم بتحديث الصفحة
  if (result == true) {
    loadUser(); // هذه الدالة ستجلب الاسم والصورة الجديدة من SharedPreferences
  }
}, 
            ),

            const Spacer(),

            // 🚪 تسجيل الخروج
            TextButton(
              onPressed: () async {
                await StorageHelper.logout();
                Navigator.pushReplacementNamed(context, "/login");
              },
              child: const Text(
                "Logout",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
