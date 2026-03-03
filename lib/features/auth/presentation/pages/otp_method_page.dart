import 'package:flutter/material.dart';
import '../../data/auth_service.dart';
import 'otp_verify_page.dart';

class OtpMethodPage extends StatefulWidget {
  const OtpMethodPage({Key? key}) : super(key: key);

  @override
  State<OtpMethodPage> createState() => _OtpMethodPageState();
}

class _OtpMethodPageState extends State<OtpMethodPage> {
  int selectedIndex = 0; // 0 = PHONE, 1 = EMAIL

  Future<void> _sendOtp() async {
    String method = selectedIndex == 0 ? "PHONE" : "EMAIL";

    // ✅ SAVE SELECTED METHOD
    await AuthService.saveOtpMethod(method);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const OtpVerifyPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [

              const SizedBox(height: 20),

              Image.asset(
                "assets/images/OTP.png",
                height: 180,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 30),

              const Text(
                "Select Method",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Please choose where you'd like to receive your One-Time Password",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 30),

              _buildOptionCard(
                index: 0,
                icon: Icons.sms_outlined,
                title: "Send to my Mobile",
                subtitle: "017*****778",
              ),

              const SizedBox(height: 16),

              _buildOptionCard(
                index: 1,
                icon: Icons.email_outlined,
                title: "Send to my Email",
                subtitle: "amir@******.com",
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F5A36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: _sendOtp,
                  child: const Text(
                    "Send OTP",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required int index,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF0F5A36)
                : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: const Color(0xFF0F5A36),
              size: 28,
            ),
            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF0F5A36),
              ),
          ],
        ),
      ),
    );
  }
}