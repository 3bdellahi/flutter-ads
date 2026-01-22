import 'package:flutter/material.dart';
import '../../../controllers/auth_controller.dart';
import '../../../helpers/storage_helper.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // ألوان التصميم الاحترافي
  final Color backgroundColor = const Color(0xFF121214);
  final Color inputBgColor = const Color(0xFF1C1C1E);
  final Color primaryColor = const Color(0xFF3B7C75); 
  final Color accentColor = const Color(0xFFE67E22);

  bool isLoading = false;
  final AuthController authController = AuthController();

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isLoading = true);

    try {
      final result = await authController.login(
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      if (result == "success") {
        final role = await StorageHelper.getRole();
        final status = await StorageHelper.getStatus();

        if (role == "admin") {
          Navigator.pushReplacementNamed(context, "/admin");
        } else {
          // فحص حالة الحساب قبل الدخول (المنطق الخاص بمشروعك)
          if (status != "approved") {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.orange,
                content: Text("حسابك في انتظار موافقة الإدارة"),
              ),
            );
          } else {
            Navigator.pushReplacementNamed(context, "/home");
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erreur: $e")));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 80),
                
                // الشعار (Logo)
                Image.asset('assets/images/logo.png', height: 110),
                const SizedBox(height: 15),
                const Text(
                  "Mauri Ads",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),

                // حقل الهاتف بتصميم عصري
                _buildTextField(
                  controller: phoneController,
                  hint: "رقم الهاتف",
                  icon: Icons.phone_android,
                  keyboardType: TextInputType.phone,
                ),

                const SizedBox(height: 15),

                // حقل كلمة المرور بتصميم عصري
                _buildTextField(
                  controller: passwordController,
                  hint: "كلمة المرور",
                  icon: Icons.lock_outline,
                  isPassword: true,
                ),

                const SizedBox(height: 30),

                // زر تسجيل الدخول
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: isLoading ? null : login,
                    child: isLoading 
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("تسجيل الدخول", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),

                const SizedBox(height: 20),

                // الانتقال لإنشاء حساب
                TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, "/register"),
                  child: RichText(
                    text: TextSpan(
                      text: "ليس لديك حساب؟ ",
                      style: const TextStyle(color: Colors.white60),
                      children: [
                        TextSpan(
                          text: "سجل الآن",
                          style: TextStyle(color: accentColor, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ودجت الحقول المخصصة لتشبه الصورة التي أرسلتها
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: inputBgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        validator: (v) => v == null || v.isEmpty ? "هذا الحقل مطلوب" : null,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white30),
          prefixIcon: Icon(icon, color: Colors.white54),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}