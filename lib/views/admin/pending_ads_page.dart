import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/ads_provider.dart';

class PendingAdsPage extends StatefulWidget {
  const PendingAdsPage({Key? key}) : super(key: key);

  @override
  State<PendingAdsPage> createState() => _PendingAdsPageState();
}

class _PendingAdsPageState extends State<PendingAdsPage> {
  @override
  void initState() {
    super.initState();
    // جلب الإعلانات المعلقة عند فتح الصفحة
    Future.microtask(() =>
        context.read<AdsProvider>().fetchPendingAds());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("طلبات الإعلانات المعلقة"),
        backgroundColor: Colors.orange,
      ),
      body: Consumer<AdsProvider>(
        builder: (context, provider, child) {
          // 1. حالة التحميل
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. حالة القائمة فارغة
          if (provider.pendingAds.isEmpty) {
            return const Center(
              child: Text("لا توجد طلبات إعلانات حالياً"),
            );
          }

         
          return ListView.builder(
            itemCount: provider.pendingAds.length,
            itemBuilder: (context, index) {
              final ad = provider.pendingAds[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: const Icon(Icons.ad_units, color: Colors.blue),
                  title: Text(ad.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("هاتف المعلن: ${ad.phone}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                    
                      IconButton(
                        icon: const Icon(Icons.check_circle, color: Colors.green, size: 30),
                        onPressed: () async {
                          await provider.approveAd(ad.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("تم قبول الإعلان بنجاح")),
                          );
                        },
                      ),
                      // زر الرفض
                      IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.red, size: 30),
                        onPressed: () async {
                          await provider.rejectAd(ad.id);
                          if (!context.mounted) return; 
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("تم رفض الإعلان")),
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