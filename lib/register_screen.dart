import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B89A7), // نفس اللون الأزرق الموحد
      body: SingleChildScrollView(
        child: Column(
          children: [
            // الجزء العلوي (اللوجو) مع خلفية بيضاء
            Container(
              width: double.infinity,
              height: 200, // قللنا الارتفاع شوية عشان حقول البيانات كتير
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Center(
                child: Image.asset("lib/image/f1.png", width: 150),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "إنشاء حساب جديد",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // حقل الاسم بالكامل
            buildTextField("الاسم بالكامل", Icons.person_outline),
            const SizedBox(height: 15),

            // حقل رقم الهاتف
            buildTextField("رقم الهاتف", Icons.phone_android),
            const SizedBox(height: 15),

            // حقل البريد الإلكتروني (اختياري)
            buildTextField("البريد الإلكتروني", Icons.email_outlined),
            const SizedBox(height: 15),

            // حقل كلمة المرور
            buildTextField("كلمة المرور", Icons.lock_outline, isPassword: true),
            const SizedBox(height: 15),

            // حقل تأكيد كلمة المرور
            buildTextField("تأكيد كلمة المرور", Icons.lock_reset,
                isPassword: true),

            const SizedBox(height: 30),

            // زر إنشاء الحساب
            SizedBox(
              width: 250,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1B89A7),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  // هنا ممكن نرجعه لصفحة اللوجين بعد ما يسجل
                  Navigator.pop(context);
                },
                child: const Text(
                  "إنشاء الحساب",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ويدجت مساعدة لإنشاء الحقول بسرعة
  Widget buildTextField(String hint, IconData icon, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: TextFormField(
        obscureText: isPassword,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hint,
          prefixIcon: Icon(icon, color: const Color(0xFF1B89A7)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
