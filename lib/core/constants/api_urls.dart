class ApiUrls {
  static const String baseUrl = "http://192.168.100.20:5000";
  
  static const String register = "$baseUrl/api/auth/register";
  static const String login = "$baseUrl/api/auth/login";

  static const String pendingUsers = "$baseUrl/api/admin/pending-users";
  static const String approveUser = "$baseUrl/api/admin/approve-user";
  static const String rejectUser = "$baseUrl/api/admin/reject-user";
  static const String pendingAds = "$baseUrl/api/admin/pending-ads";
  static const String approveAd = "$baseUrl/api/admin/approve-ad";
  static const String updateProfile = "$baseUrl/api/profile/update";
}