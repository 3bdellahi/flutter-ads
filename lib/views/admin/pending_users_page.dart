import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin_provider.dart';

class PendingUsersPage extends StatefulWidget {
  const PendingUsersPage({Key? key}) : super(key: key);

  @override
  State<PendingUsersPage> createState() => _PendingUsersPageState();
}

class _PendingUsersPageState extends State<PendingUsersPage> {
  @override
  void initState() {
    super.initState();
    // جلب البيانات عند بدء الصفحة
    Future.microtask(() =>
        context.read<AdminProvider>().fetchPendingUsers());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Utilisateurs en attente"),
        backgroundColor: const Color(0xFF3B7C75), // نفس لون الهوية في تطبيقك
        elevation: 0,
      ),
      body: Consumer<AdminProvider>(
        builder: (context, adminProvider, child) {
          if (adminProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (adminProvider.pendingUsers.isEmpty) {
            return const Center(
              child: Text("Aucun utilisateur en attente d'approbation"),
            );
          }

          return ListView.builder(
            itemCount: adminProvider.pendingUsers.length,
            itemBuilder: (context, index) {
              final user = adminProvider.pendingUsers[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF3B7C75),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(
                    user["name"] ?? "Utilisateur sans nom",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(user["phone"] ?? ""),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      
                      IconButton(
                        icon: const Icon(Icons.check_circle, color: Colors.green, size: 30),
                     onPressed: () async {
                       final messenger = ScaffoldMessenger.of(context);

                        await adminProvider.approveUser(user["_id"]);
                      if (!mounted) return;

                         messenger.showSnackBar(
                         const SnackBar(content: Text("تم قبول الطلب بنجاح")),
                  );
                        },
                      ),
                      
                      IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.red, size: 30),
                        onPressed: () async {
                          await adminProvider.rejectUser(user["_id"]);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("تم رفض الطلب بنجاح")),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}