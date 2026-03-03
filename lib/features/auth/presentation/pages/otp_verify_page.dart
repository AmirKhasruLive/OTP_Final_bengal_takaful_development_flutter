import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../home/presentation/pages/main_shell.dart';
import '../../data/auth_service.dart';

class OtpVerifyPage extends StatefulWidget {
  const OtpVerifyPage({super.key});

  @override
  State<OtpVerifyPage> createState() => _OtpVerifyPageState();
}

class _OtpVerifyPageState extends State<OtpVerifyPage>
    with SingleTickerProviderStateMixin {
  final int otpLength = 6;

  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  String method = "";

  Timer? _timer;
  int _secondsRemaining = 180;

  // GLOW ANIMATION
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    controllers =
        List.generate(otpLength, (_) => TextEditingController());
    focusNodes =
        List.generate(otpLength, (_) => FocusNode());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNodes[0].requestFocus();
    });

    AuthService.getOtpMethod().then((m) {
      if (mounted) {
        setState(() => method = m ?? "PHONE");
      }
    });

    _startTimer();
    _initGlowAnimation();
  }

  void _initGlowAnimation() {
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 4, end: 18).animate(
      CurvedAnimation(
        parent: _glowController,
        curve: Curves.easeInOut,
      ),
    );
  }

  void _startTimer() {
    _secondsRemaining = 180;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    for (final c in controllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    _timer?.cancel();
    _glowController.dispose();
    super.dispose();
  }

  void _handleInput(String value, int index) {
    if (value.isNotEmpty) {
      controllers[index].text = value.substring(value.length - 1);

      if (index < otpLength - 1) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }
  }

  void _handleBackspace(int index) {
    if (controllers[index].text.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
      controllers[index - 1].clear();
    }
  }

  String get _enteredOtp =>
      controllers.map((e) => e.text).join();

  void _verifyOtp() {
    if (_enteredOtp.length != otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter complete OTP")),
      );
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
          (_) => false,
    );
  }

  String get _formattedTime {
    final minutes = _secondsRemaining ~/ 60;
    final seconds = _secondsRemaining % 60;

    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  Widget _otpBox(int index) {
    return SizedBox(
      width: 48,
      height: 58,
      child: RawKeyboardListener(
        focusNode: FocusNode(),
        onKey: (event) {
          if (event is RawKeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.backspace) {
            _handleBackspace(index);
          }
        },
        child: TextField(
          controller: controllers[index],
          focusNode: focusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: InputDecoration(
            counterText: "",
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
              BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius:
              BorderRadius.all(Radius.circular(14)),
              borderSide: BorderSide(
                color: Color(0xFF0B4F2F),
                width: 2,
              ),
            ),
          ),
          onChanged: (value) => _handleInput(value, index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Verify OTP"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 40),

            Text(
              method == "PHONE"
                  ? "OTP sent to your mobile number"
                  : "OTP sent to your email",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 35),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children:
              List.generate(otpLength, (i) => _otpBox(i)),
            ),

            const SizedBox(height: 20),

            Center(
              child: _secondsRemaining > 0
                  ? Text(
                "Resend available in $_formattedTime",
                style: const TextStyle(
                  color: Colors.grey,
                ),
              )
                  : GestureDetector(
                onTap: () {
                  _startTimer();
                },
                child: const Text(
                  "Resend OTP",
                  style: TextStyle(
                    color: Color(0xFF0B4F2F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _verifyOtp,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(0xFF0B4F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Verify",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // GLOWING ANIMATED OTP ICON
            AnimatedBuilder(
              animation: _glowAnimation,
              builder: (context, child) {
                return Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0B4F2F)
                            .withOpacity(0.6),
                        blurRadius: _glowAnimation.value,
                        spreadRadius:
                        _glowAnimation.value / 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.lock_outline_rounded,
                    size: 40,
                    color: Color(0xFF0B4F2F),
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            const Text(
              "Secure One-Time Password Verification",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}