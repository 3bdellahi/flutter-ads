import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pending_users_page.dart';
import 'pending_ads_page.dart';
import '../user/auth/login_page.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({Key? key}) : super(key: key);

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    if (!context.mounted) return;
    
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD), // Fond clair et moderne
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          "Tableau de Bord",
          style: TextStyle(color: Color(0xFF2D3142), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
              tooltip: "Déconnexion",
              onPressed: () => logout(context),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Bienvenue
            const Text(
              "Bonjour, Admin 👋",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
            ),
            const SizedBox(height: 8),
            Text(
              "Voici le résumé des activités en attente.",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
            ),
            const SizedBox(height: 30),

            // Cartes de Statistiques Rapides
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: "Utilisateurs",
                    color: Colors.blueAccent,
                    icon: Icons.group_add_rounded,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PendingUsersPage())),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _StatCard(
                    title: "Annonces",
                    color: Colors.orangeAccent,
                    icon: Icons.campaign_rounded,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PendingAdsPage())),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 35),
            const Text(
              "Gestion Principale",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D3142)),
            ),
            const SizedBox(height: 15),

            // Liste des actions avec le nouveau design
            _AdminTile(
              icon: Icons.person_search_rounded,
              title: "Demandes d'inscription",
              subtitle: "Valider les nouveaux comptes utilisateurs",
              color: Colors.blue,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PendingUsersPage())),
            ),
            const SizedBox(height: 16),
            _AdminTile(
              icon: Icons.fact_check_rounded,
              title: "Modération des annonces",
              subtitle: "Approuver ou rejeter les annonces",
              color: Colors.orange,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PendingAdsPage())),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget pour les cartes de statistiques (Utilisateurs / Annonces)
class _StatCard extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _StatCard({required this.title, required this.color, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 25),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 35),
            const SizedBox(height: 12),
            Text(
              title, 
              style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)
            ),
          ],
        ),
      ),
    );
  }
}

// Widget pour les lignes de menu (Tiles)
class _AdminTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _AdminTile({
    required this.icon, 
    required this.title, 
    required this.subtitle, 
    required this.color, 
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04), 
            blurRadius: 15, 
            offset: const Offset(0, 8)
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1), 
            borderRadius: BorderRadius.circular(12)
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title, 
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
        ),
        subtitle: Text(
          subtitle, 
          style: TextStyle(color: Colors.grey.shade500, fontSize: 13)
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
      ),
    );
  }
}