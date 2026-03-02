import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_language.dart';
import '../../data/auth_service.dart';
import 'otp_method_page.dart';

class IdentityLoginPage extends StatefulWidget {
  const IdentityLoginPage({super.key});

  @override
  State<IdentityLoginPage> createState() => _IdentityLoginPageState();
}

class _IdentityLoginPageState extends State<IdentityLoginPage> {
  final TextEditingController identityCtrl = TextEditingController();

  Future<void> _proceed() async {
    final identity = identityCtrl.text.trim();

    if (identity.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter Identity Number")),
      );
      return;
    }

    await AuthService.login(identity);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OtpMethodPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppLanguage>().strings;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Sign in with your Identity Number to continue",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  height: 60,
                  child: TextField(
                    controller: identityCtrl,
                    decoration: InputDecoration(
                      labelText: "Identity Number",
                      hintText: "Enter your unique ID here",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "You can use your Policy Number, Agent Code or Employee ID to log in",
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 28),

                SizedBox(
                  width: 160,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: _proceed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0B4F2F),
                    ),
                    child: const Text("Login",
                        style: TextStyle(color: Colors.white)),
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