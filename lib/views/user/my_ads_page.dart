import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import '../../providers/ad_provider.dart';

class MyAdsPage extends StatefulWidget {
  const MyAdsPage({Key? key}) : super(key: key);

  @override
  State<MyAdsPage> createState() => _MyAdsPageState();
}

class _MyAdsPageState extends State<MyAdsPage> {
  String? userId;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString("userId");

    if (userId != null && mounted) {
      Provider.of<AdProvider>(context, listen: false).loadMyAds(userId!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final adProvider = Provider.of<AdProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100], // خلفية فاتحة لإبراز البطاقات
      appBar: AppBar(
        title: const Text("Mes annonces", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: adProvider.loading
          ? const Center(child: CircularProgressIndicator())
          : adProvider.myAds.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemCount: adProvider.myAds.length,
                  itemBuilder: (context, index) {
                    final ad = adProvider.myAds[index];
                    return _buildAdCard(ad);
                  },
                ),
    );
  }

  // تصميم واجهة "لا توجد إعلانات"
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.ads_click_rounded, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            "Aucune annonce pour le moment",
            style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // تصميم بطاقة الإعلان الاحترافية
  Widget _buildAdCard(dynamic ad) {
    final bool isApproved = ad["status"] == "approved";

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isApproved ? Colors.green[50] : Colors.orange[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            isApproved ? Icons.check_circle_rounded : Icons.pending_actions_rounded,
            color: isApproved ? Colors.green : Colors.orange,
            size: 30,
          ),
        ),
        title: Text(
          ad["title"] ?? "Sans titre",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            children: [
              const Text("Statut: ", style: TextStyle(fontSize: 14)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isApproved ? Colors.green[100] : Colors.orange[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isApproved ? "Approuvé" : "En attente",
                  style: TextStyle(
                    color: isApproved ? Colors.green[800] : Colors.orange[800],
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ),
    );
  }
}