import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/utils/app_language.dart';
import 'features/auth/data/auth_service.dart';
import 'features/home/presentation/pages/main_shell.dart';
import 'features/settings/data/language_service.dart';
import 'features/plans/presentation/provider/plan_provider.dart';
import 'features/auth/presentation/pages/identity_login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool loggedIN = await AuthService.isLoggedIn();
  bool isEnglish = await LanguageService.loadLang();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppLanguage()..isEnglish = isEnglish,
        ),
        ChangeNotifierProvider(
          create: (_) => PlanProvider(),
        ),
      ],
      child: MyApp(isLoggedIn: loggedIN),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguage>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: lang.strings["appName"]!,
      home: isLoggedIn
          ? const MainShell()
          : const IdentityLoginPage(),
    );
  }
}