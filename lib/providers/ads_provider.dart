import 'package:flutter/material.dart';
import '../../api/ad_api.dart';
import '../../models/ad_model.dart'; 

class AdsProvider with ChangeNotifier {
 
  List<dynamic> _ads = [];          
  List<Ad> _pendingAds = [];        
  bool _isLoading = false;

  
  List<dynamic> get ads => _ads;
  List<Ad> get pendingAds => _pendingAds;
  bool get isLoading => _isLoading;

  
  Future<void> fetchAds() async {
    _isLoading = true;
    notifyListeners();
    try {
      _ads = await AdApi.getApprovedAds();
    } catch (e) {
      print("Error fetching ads: $e");
    }
    _isLoading = false;
    notifyListeners();
  }

  
  Future<void> fetchPendingAds() async {
    _isLoading = true;
    notifyListeners();
    try {
      final data = await AdApi.getPendingAds();
      _pendingAds = data.map<Ad>((e) => Ad.fromJson(e)).toList();
    } catch (e) {
      print("Error fetching pending ads: $e");
    }
    _isLoading = false;
    notifyListeners();
  }

  
  Future<void> approveAd(String id) async {
    try {
      await AdApi.approveAd(id);
      await fetchPendingAds(); 
    } catch (e) {
      print("Error approving ad: $e");
    }
  }

  
  Future<void> rejectAd(String id) async {
    try {
      await AdApi.rejectAd(id);
      await fetchPendingAds(); 
    } catch (e) {
      print("Error rejecting ad: $e");
    }
  }
}