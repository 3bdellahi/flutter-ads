import 'package:flutter/material.dart';
import '../../api/admin_api.dart';

class PendingUsersPage extends StatefulWidget {
  const PendingUsersPage({Key? key}) : super(key: key);

  @override
  State<PendingUsersPage> createState() => _PendingUsersPageState();
}

class _PendingUsersPageState extends State<PendingUsersPage> {

  late Future<List<dynamic>> pendingUsersFuture;

  @override
  void initState() {
    super.initState();
    pendingUsersFuture = AdminApi.getPendingUsers();
  }

  void refreshUsers() {
    setState(() {
      pendingUsersFuture = AdminApi.getPendingUsers();
    });
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pending Users"),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: pendingUsersFuture,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final users = snapshot.data ?? [];

          if (users.isEmpty) {
            return const Center(child: Text("No pending users"));
          }

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(user["name"]),
                  subtitle: Text(user["phone"]),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      // ✅ APPROVE
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () async {
                          await AdminApi.approveUser(user["_id"]);
                          refreshUsers();
                        },
                      ),

                      // ❌ REJECT
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () async {
                          await AdminApi.rejectUser(user["_id"]);
                          refreshUsers();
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
