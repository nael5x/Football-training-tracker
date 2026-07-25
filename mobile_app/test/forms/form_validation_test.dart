import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/features/player_onboarding/presentation/onboarding_personal_screen.dart';
import 'package:mobile_app/repositories/mock_onboarding_repository.dart';
import 'package:provider/provider.dart';

void main() {
  Widget createWidgetUnderTest() {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const OnboardingPersonalScreen(),
        ),
        GoRoute(
          path: '/onboarding/football',
          builder: (context, state) =>
              const Scaffold(body: Text('Football Screen')),
        ),
      ],
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => MockOnboardingRepository()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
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

  group('Form Validation Tests', () {
    testWidgets('Triggers validation error when fields are empty', (
      tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      final continueBtn = find.text('CONTINUE');
      expect(continueBtn, findsOneWidget);

      await tester.tap(continueBtn);
      await tester.pumpAndSettle();

      expect(find.text('This field is required'), findsNWidgets(3));
    });

    testWidgets('Validates successfully when fields are filled', (
      tester,
    ) async {
      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      final textFields = find.byType(TextFormField);
      expect(textFields, findsNWidgets(3));

      await tester.enterText(textFields.at(0), 'Alex Morgan');
      await tester.enterText(textFields.at(1), '1995-07-02');
      await tester.enterText(textFields.at(2), 'USA');

      await tester.tap(find.text('CONTINUE'));
      await tester.pumpAndSettle();

      expect(find.text('This field is required'), findsNothing);
      expect(find.text('Football Screen'), findsOneWidget);
    });
  });
}
