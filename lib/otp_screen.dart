import 'package:flutter/material.dart';

class OTPScreen extends StatelessWidget {
  const OTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B89A7),
      // زرار الرجوع عشان لو المستخدم كتب رقم غلط
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.mark_email_read_outlined,
                size: 100, color: Colors.white),
            const SizedBox(height: 30),
            const Text(
              "تحقق من رقم الهاتف",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "أدخل الكود المكون من 4 أرقام المرسل إلى هاتفك",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
            const SizedBox(height: 40),

            // صف مربعات الكود
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildOTPBox(context, first: true, last: false),
                buildOTPBox(context, first: false, last: false),
                buildOTPBox(context, first: false, last: false),
                buildOTPBox(context, first: false, last: true),
              ],
            ),

            const SizedBox(height: 40),

            // زرار التأكيد
            SizedBox(
              width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1B89A7),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  // هنا المفروض يروح للصفحة الرئيسية للتطبيق بعد النجاح
                  print("تم التحقق بنجاح");
                },
                child: const Text("تأكيد",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),

            TextButton(
              onPressed: () {},
              child: const Text("إعادة إرسال الكود؟",
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  // ويدجت مربع الرقم الواحد
  Widget buildOTPBox(BuildContext context, {required bool first, last}) {
    return SizedBox(
      height: 70,
      width: 60,
      child: TextFormField(
        autofocus: true,
        onChanged: (value) {
          if (value.length == 1 && last == false) {
            FocusScope.of(context).nextFocus(); // ينقل للمربع اللي بعده تلقائي
          }
          if (value.isEmpty && first == false) {
            FocusScope.of(context)
                .previousFocus(); // يرجع للمربع اللي قبله لو مسح
          }
        },
        textAlign: TextAlign.center,
        style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B89A7)),
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: "", // يخفي عداد الأرقام
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none),
        ),
      ),
    );
  }
}
