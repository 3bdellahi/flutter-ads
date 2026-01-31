import 'package:flutter/material.dart';
import '../../api/ad_api.dart';

class AdProvider with ChangeNotifier {
  List<dynamic> _myAds = [];
  bool _loading = false;

  List<dynamic> get myAds => _myAds;
  bool get loading => _loading;

 Future<void> loadMyAds(String userId) async {
  _loading = true;
  notifyListeners();

  try {
    _myAds = await AdApi.getMyAds(userId);
  } catch (e) {
    print("Error fetching ads: $e");
    _myAds = [];
  } finally {
    _loading = false; 
    notifyListeners();
  }
}
}
