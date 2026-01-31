import 'package:ads_app/views/user/my_ads_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; //
import '../../api/ad_api.dart'; 
import '../../core/constants/api_urls.dart'; 
import 'profile/profile_page.dart';
import 'package:provider/provider.dart';
import '../../providers/ads_provider.dart';
import '../../providers/ad_provider.dart';



class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  
  // 1. متغيرات لحفظ بيانات المستخدم
  String? userName;
  String? userAvatar;

  final Color primaryColor = const Color(0xFF3B7C75);
  final Color backgroundColor = const Color(0xFFF8F9FA);

  @override
 @override
void initState() {
  super.initState();
  loadUserData();
  // طلب جلب الإعلانات عند فتح الصفحة
  Future.microtask(() => 
    context.read<AdsProvider>().fetchAds()
  );
}

  // 3. دالة جلب البيانات من الذاكرة المحلية SharedPreferences
  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance(); //
    setState(() {
      userName = prefs.getString("name") ?? "Mauri User"; //
      userAvatar = prefs.getString("avatar"); //
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      // الجزء العلوي المحدث (Header)
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            // 4. عرض صورة المستخدم من السيرفر أو صورة افتراضية
            backgroundImage: (userAvatar != null && userAvatar!.isNotEmpty)
                ? NetworkImage("${ApiUrls.baseUrl}/uploads/profiles/$userAvatar") //
                : const AssetImage('assets/images/user_profile.png') as ImageProvider,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Welcome", style: TextStyle(color: Colors.grey, fontSize: 12)),
            // 5. عرض اسم المستخدم المحدث
            Text(userName ?? "User", 
                style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeContent(), 
          const Center(child: Text("صفحة البحث")),
          const MyAdsPage(),  
          const ProfilePage(),
          
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.pushNamed(context, "/add-ad"),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          // 6. تحديث البيانات تلقائياً عند العودة لتبويب الرئيسية
          if (index == 0) {
            loadUserData();
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.campaign), label: 'My Ads'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          

        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // شريط البحث
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: "Search here",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("Featured Ads", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),

          // جلب الإعلانات
         // بدلاً من FutureBuilder
Consumer<AdsProvider>(
  builder: (context, adsProvider, child) {
    if (adsProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (adsProvider.ads.isEmpty) {
      return const Center(child: Text("لا توجد إعلانات حالياً"));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: adsProvider.ads.length,
        itemBuilder: (context, index) {
          return _buildProductCard(context, adsProvider.ads[index]);
        },
      ),
    );
  },
),
          const SizedBox(height: 80), 
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, dynamic ad) {
    String imageUrl = "";
    if (ad["images"] != null && ad["images"].isNotEmpty) {
      imageUrl = "${ApiUrls.baseUrl}/uploads/ads/${ad["images"][0]}";
    }

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          "/ad-details",
          arguments: ad,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: imageUrl.isNotEmpty
                        ? Image.network(
                            imageUrl,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          )
                        : const Center(child: Icon(Icons.image, color: Colors.grey)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ad["title"] ?? "", style: const TextStyle(fontWeight: FontWeight.w600), maxLines: 1),
                  const SizedBox(height: 4),
                  Text("${ad["price"]} MRU", 
                      style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}