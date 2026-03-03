import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_language.dart';
import '../../data/auth_service.dart';
import 'otp_verify_page.dart';

class OtpMethodPage extends StatefulWidget {
  const OtpMethodPage({super.key});

  @override
  State<OtpMethodPage> createState() => _OtpMethodPageState();
}

class _OtpMethodPageState extends State<OtpMethodPage> {
  String selectedMethod = "PHONE";

  // 👉 In real project these should come from API
  final String phoneNumber = "01712345778";
  final String email = "amir@gmail.com";

  String _maskPhone(String phone) {
    return "${phone.substring(0, 3)}*****${phone.substring(phone.length - 3)}";
  }

  String _maskEmail(String email) {
    final parts = email.split("@");
    final name = parts[0];
    final domain = parts[1];

    return "${name.substring(0, 4)}@******.${domain.split('.').last}";
  }

  void _sendOtp() async {
    await AuthService.saveOtpMethod(selectedMethod);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OtpVerifyPage()),
    );
  }

  Widget _optionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
  }) {
    final bool isSelected = selectedMethod == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMethod = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF0B4F2F)
                : Colors.grey.shade300,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: const Color(0xFF0B4F2F),
              size: 28,
            ),
            const SizedBox(width: 18),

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
                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            if (isSelected)
              const CircleAvatar(
                radius: 14,
                backgroundColor: Color(0xFF0B4F2F),
                child: Icon(
                  Icons.check,
                  size: 16,
                  color: Colors.white,
                ),
              )
            else
              const Icon(
                Icons.chevron_right,
                color: Colors.grey,
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppLanguage>().strings;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [

              const SizedBox(height: 30),

              /// ICON
              Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFF0B4F2F).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.message,
                  size: 45,
                  color: Color(0xFF0B4F2F),
                ),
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
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 35),

              /// PHONE OPTION
              _optionTile(
                icon: Icons.sms_outlined,
                title: "Send to my SMS",
                subtitle: _maskPhone(phoneNumber),
                value: "PHONE",
              ),

              /// EMAIL OPTION
              _optionTile(
                icon: Icons.email_outlined,
                title: "Send to my Email",
                subtitle: _maskEmail(email),
                value: "EMAIL",
              ),

              const Spacer(),

              /// SEND BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _sendOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0B4F2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Send OTP",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}