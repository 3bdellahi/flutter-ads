import 'package:flutter/material.dart';
import 'views/user/auth/login_page.dart';
import 'views/user/auth/register_page.dart';
import 'views/user/home_page.dart';
import 'views/admin/admin_dashboard.dart';
import 'views/user/waiting_page.dart';
// import 'views/common/auth_gate_page.dart';
import 'views/user/add_ad_page.dart';
// import 'views/user/user_ads_page.dart';
import 'views/user/ad_details_page.dart';
import 'views/user/profile/profile_page.dart';
// import 'views/user/profile/edit_profile_page.dart';
import 'package:provider/provider.dart';
import 'providers/ads_provider.dart'; 
import 'providers/admin_provider.dart';
import 'providers/user_provider.dart';
import 'providers/ad_provider.dart';

void main() {
  runApp(
   
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdsProvider()),
        ChangeNotifierProvider(create: (_) => AdminProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()..loadUserData()),
         ChangeNotifierProvider(create: (_) => AdProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ads App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: "/login",
      routes: {
        
        "/login": (context) => const LoginPage(),
        "/register": (context) => const RegisterPage(),
        "/home": (context) => const HomePage(),
        "/admin": (context) => const AdminDashboard(),
        "/waiting": (context) => const WaitingPage(),
        "/add-ad": (context) => const AddAdPage(),
        // "/user-ads": (context) => const UserAdsPage(),
        "/ad-details": (context) => const AdDetailsPage(),
        "/profile": (context) => const ProfilePage(),
        // "/edit-profile": (context) => const EditProfilePage(),
      },
    );
  }
}
