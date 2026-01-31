import 'package:flutter/material.dart';
import '../../api/admin_api.dart';

class AdminProvider with ChangeNotifier {
  List<dynamic> _pendingUsers = [];
  bool _isLoading = false;

  List<dynamic> get pendingUsers => _pendingUsers;
  bool get isLoading => _isLoading;

  // جلب المستخدمين المعلقين
  Future<void> fetchPendingUsers() async {
    _isLoading = true;
    notifyListeners();
    try {
      _pendingUsers = await AdminApi.getPendingUsers();
    } catch (e) {
      print("Error fetching users: $e");
    }
    _isLoading = false;
    notifyListeners();
  }


  Future<void> approveUser(String userId) async {
    try {
      await AdminApi.approveUser(userId);
      await fetchPendingUsers(); 
    } catch (e) {
      print("Error approving user: $e");
    }
  }


  Future<void> rejectUser(String userId) async {
    try {
      await AdminApi.rejectUser(userId);
      await fetchPendingUsers(); // تحديث القائمة تلقائياً
    } catch (e) {
      print("Error rejecting user: $e");
    }
  }
}