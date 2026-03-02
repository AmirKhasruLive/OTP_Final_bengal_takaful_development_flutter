import 'package:flutter/material.dart';
import '../../data/auth_service.dart';
import 'otp_verify_page.dart';

class OtpMethodPage extends StatefulWidget {
  const OtpMethodPage({super.key});

  @override
  State<OtpMethodPage> createState() => _OtpMethodPageState();
}

class _OtpMethodPageState extends State<OtpMethodPage> {
  String selectedMethod = "PHONE";

  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();

  @override
  void dispose() {
    phoneCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  void _sendOtp() async {
    if (selectedMethod == "PHONE") {
      if (phoneCtrl.text.trim().length != 10) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Enter valid Bangladeshi number")),
        );
        return;
      }

      await AuthService.login("+880${phoneCtrl.text.trim()}");
    } else {
      if (!emailCtrl.text.contains("@")) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Enter valid Email")),
        );
        return;
      }

      await AuthService.login(emailCtrl.text.trim());
    }

    await AuthService.saveOtpMethod(selectedMethod);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OtpVerifyPage()),
    );
  }

  Widget _toggleButton(String title, String value) {
    final bool active = selectedMethod == value;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedMethod = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 45,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF0B4F2F) : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: active ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _phoneField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Text(
            "+880",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 8),
          const VerticalDivider(width: 1),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.number,
              maxLength: 10,
              decoration: const InputDecoration(
                counterText: "",
                hintText: "1XXXXXXXXX",
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emailField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: emailCtrl,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
          hintText: "example@email.com",
          border: InputBorder.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // ICON
                const Icon(
                  Icons.verified_user,
                  size: 70,
                  color: Color(0xFF0B4F2F),
                ),

                const SizedBox(height: 20),

                // TOGGLE
                Row(
                  children: [
                    _toggleButton("Phone", "PHONE"),
                    const SizedBox(width: 12),
                    _toggleButton("Email", "EMAIL"),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Enter Information",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: selectedMethod == "PHONE"
                      ? _phoneField()
                      : _emailField(),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _sendOtp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0B4F2F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    child: const Text(
                      "Send Code",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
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
}