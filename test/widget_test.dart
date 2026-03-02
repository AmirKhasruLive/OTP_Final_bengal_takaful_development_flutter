import 'package:bengal_takaful_development_flutter/core/utils/app_language.dart';
import 'package:bengal_takaful_development_flutter/features/auth/presentation/pages/identity_login_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:bengal_takaful_development_flutter/main.dart';

void main() {
  testWidgets('Shows IdentityLoginPage when logged out',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          ChangeNotifierProvider(
            create: (_) => AppLanguage(),
            child: const MyApp(isLoggedIn: false),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.byType(IdentityLoginPage), findsOneWidget);
      });
}