String normalizePhone(String input) {
  String phone = input.trim();
  phone = phone.replaceAll(" ", "");

  // موريتانيا: 8 أرقام
  if (phone.length == 8) {
    return "222$phone";
  }

  // إذا كتب +222 أو 222
  if (phone.startsWith("222")) {
    return phone;
  }

  throw Exception("رقم هاتف غير صالح");
}
