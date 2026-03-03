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
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              //Mosque Image (Top Center)
              const SizedBox(height: 30),

              Center(
                child: Image.asset(
                  "assets/images/mosque.png",
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 30),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  "Sign in with your Identity Number to continue",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 25),

              // Identity Field (75% width)
              Center(
                child: SizedBox(
                  width: width * 0.75,
                  height: 60,
                  child: TextField(
                    controller: identityCtrl,
                    decoration: InputDecoration(
                      labelText: "Identity Number",
                      hintText: "Enter your unique ID here",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 18),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              //Sub Text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  "You can use your Policy Number, Agent Code or Employee ID to log in",
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 30),

              //Premium Login Button
              SizedBox(
                width: width * 0.45,
                height: 48,
                child: ElevatedButton(
                  onPressed: _proceed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0B4F2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 6,
                  ),
                  child: const Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}