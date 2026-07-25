import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/core/navigation/app_router.dart';
import 'package:mobile_app/repositories/mock_auth_repository.dart';
import 'package:mobile_app/repositories/mock_exercise_repository.dart';
import 'package:mobile_app/repositories/mock_onboarding_repository.dart';
import 'package:provider/provider.dart';

void main() {
  Widget createTestApp() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => MockAuthRepository()),
        ChangeNotifierProvider(create: (_) => MockOnboardingRepository()),
        ChangeNotifierProvider(create: (_) => MockExerciseRepository()),
      ],
      child: MaterialApp.router(
        routerConfig: createRouter(),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
      ),
    );
  }

  group('Navigation Tests', () {
    testWidgets('Navigates from Welcome screen to Language Selection', (
      tester,
    ) async {
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      expect(find.text('PROJECT NAME'), findsOneWidget);
      final signInBtn = find.text('SIGN IN');
      expect(signInBtn, findsOneWidget);

      await tester.tap(signInBtn);
      await tester.pumpAndSettle();

      expect(find.text('Select Language'), findsOneWidget);
    });

    testWidgets('Navigates from Welcome screen to Role Selection', (
      tester,
    ) async {
      await tester.pumpWidget(createTestApp());
      await tester.pumpAndSettle();

      final createAccountBtn = find.text('CREATE ACCOUNT');
      expect(createAccountBtn, findsOneWidget);

      await tester.tap(createAccountBtn);
      await tester.pumpAndSettle();

      expect(find.text('Choose Your Role'), findsOneWidget);
    });
  });
}
