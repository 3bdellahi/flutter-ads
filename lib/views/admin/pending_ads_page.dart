import 'package:flutter/material.dart';
import '../../api/ad_api.dart';
import '../../models/ad_model.dart';

class PendingAdsPage extends StatefulWidget {
  const PendingAdsPage({Key? key}) : super(key: key);

  @override
  State<PendingAdsPage> createState() => _PendingAdsPageState();
}

class _PendingAdsPageState extends State<PendingAdsPage> {
  late Future<List<Ad>> ads;

  @override
  void initState() {
    super.initState();
    ads = load();
  }

  Future<List<Ad>> load() async {
    final data = await AdApi.getPendingAds();
    return data.map<Ad>((e) => Ad.fromJson(e)).toList();
  }

  Future<void> approve(String id) async {
    await AdApi.approveAd(id);
    setState(() => ads = load());
  }

  Future<void> reject(String id) async {
    await AdApi.rejectAd(id);
    setState(() => ads = load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Annonces en attente")),
      body: FutureBuilder<List<Ad>>(
        future: ads,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            children: snap.data!.map((ad) {
              return Card(
                child: ListTile(
                  title: Text(ad.title),
                  subtitle: Text(ad.phone),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () => approve(ad.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => reject(ad.id),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
