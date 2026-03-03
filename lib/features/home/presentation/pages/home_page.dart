import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../ profile/data/profile_service.dart';
import '../../../../core/utils/app_language.dart';
import '../../../../shared/widgets/app_drawer.dart';
import '../../../settings/presentation/pages/settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? userImage;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    final img = await ProfileService.loadImage();
    if (!mounted) return;
    setState(() {
      userImage = img;
    });
  }

  // This reloads image when coming back from Settings
  Future<void> _openSettings() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SettingsPage(),
      ),
    );

    // Reload image after returning
    _loadImage();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.watch<AppLanguage>().strings;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      endDrawer: const AppDrawer(),
      body: SafeArea(
        child: Column(
          children: [

            // HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [

                  //PROFILE IMAGE (Dynamic)
                  GestureDetector(
                    onTap: _openSettings,
                    child: CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.grey.shade300,
                      backgroundImage:
                      userImage != null ? FileImage(userImage!) : null,
                      child: userImage == null
                          ? const Icon(Icons.person, color: Colors.white)
                          : null,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      strings["homeWelcome"]!,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () =>
                          Scaffold.of(context).openEndDrawer(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            //LOGO
            Center(
              child: Image.asset(
                "assets/images/logo.png",
                width: width * 0.55,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                strings["homeCenterText"]!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}