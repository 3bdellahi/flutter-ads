// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../api/profile_api.dart';
// import '../../../providers/user_provider.dart';

// class EditProfilePage extends StatefulWidget {
//   const EditProfilePage({Key? key}) : super(key: key);

//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }

// class _EditProfilePageState extends State<EditProfilePage> {
//   final nameCtrl = TextEditingController();
//   File? selectedImage;
//   bool loading = false;
//   String? userId;

//   @override
//   void initState() {
//     super.initState();
//     // استخدام microtask يضمن أن الـ context أصبح متاحاً قبل الوصول للبروفايدر
//     Future.microtask(() => loadInitialData());
//   }

//   void loadInitialData() async {
//     try {
//       final userProvider = Provider.of<UserProvider>(context, listen: false);
//       final prefs = await SharedPreferences.getInstance();
      
//       if (mounted) {
//         setState(() {
//           nameCtrl.text = userProvider.name ?? "";
//           userId = prefs.getString("userId");
//         });
//       }
//     } catch (e) {
//       debugPrint("Error loading initial data: $e");
//     }
//   }

//   Future<void> pickImage() async {
//     try {
//       final picker = ImagePicker();
//       final XFile? img = await picker.pickImage(
//         source: ImageSource.gallery,
//         maxWidth: 500,
//         imageQuality: 80,
//       );
//       if (img != null && mounted) {
//         setState(() => selectedImage = File(img.path));
//       }
//     } catch (e) {
//       debugPrint("Error picking image: $e");
//     }
//   }

//   Future<void> save() async {
//   FocusScope.of(context).unfocus();

//   if (userId == null || nameCtrl.text.trim().isEmpty) return;

//   setState(() => loading = true);

//   try {
//     await ProfileApi.updateProfile(
//       userId: userId!,
//       name: nameCtrl.text.trim(),
//       image: selectedImage,
//     );

//     if (!mounted) return;

//     final userProvider = Provider.of<UserProvider>(context, listen: false);
//     await userProvider.loadUserData();

//     if (!mounted) return;

//     // ✅ فقط نرجع نتيجة
//     Navigator.of(context).pop(true);

//   } catch (e) {
//     if (!mounted) return;
//     setState(() => loading = false);
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Modifier le profil"),
//         elevation: 0,
//       ),
//       body: SingleChildScrollView( // للحماية من تداخل الكيبورد مع العناصر
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//             GestureDetector(
//               onTap: pickImage,
//               child: Stack(
//                 children: [
//                   CircleAvatar(
//                     radius: 60,
//                     backgroundColor: Colors.grey[200],
//                     backgroundImage: selectedImage != null ? FileImage(selectedImage!) : null,
//                     child: selectedImage == null
//                         ? const Icon(Icons.camera_alt, size: 40, color: Colors.grey)
//                         : null,
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     right: 0,
//                     child: CircleAvatar(
//                       backgroundColor: Theme.of(context).primaryColor,
//                       radius: 18,
//                       child: const Icon(Icons.add, color: Colors.white, size: 20),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 40),
//             TextField(
//               controller: nameCtrl,
//               decoration: InputDecoration(
//                 labelText: "Nom complet",
//                 prefixIcon: const Icon(Icons.person_outline),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//             ),
//             const SizedBox(height: 30),
//             loading
//                 ? const CircularProgressIndicator()
//                 : SizedBox(
//                     width: double.infinity,
//                     height: 55,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       ),
//                       onPressed: save,
//                       child: const Text("Enregistrer les modifications", style: TextStyle(fontSize: 16)),
//                     ),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     nameCtrl.dispose();
//     super.dispose();
//   }
// }