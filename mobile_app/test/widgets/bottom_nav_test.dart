import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/core/widgets/app_bottom_navigation_bar.dart';
import 'package:mobile_app/repositories/mock_auth_repository.dart';
import 'package:mobile_app/repositories/mock_exercise_repository.dart';
import 'package:mobile_app/repositories/mock_onboarding_repository.dart';
import 'package:provider/provider.dart';

void main() {
  Widget createTestWidget({Locale locale = const Locale('en')}) {
    final localeProvider = LocaleProvider()
      ..setLanguageCode(locale.languageCode);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: localeProvider),
        ChangeNotifierProvider(create: (_) => MockAuthRepository()),
        ChangeNotifierProvider(create: (_) => MockOnboardingRepository()),
        ChangeNotifierProvider(create: (_) => MockExerciseRepository()),
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, provider, _) {
          return MaterialApp(
            locale: provider.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en'), Locale('ar'), Locale('tr')],
            home: Directionality(
              textDirection: provider.textDirection,
              child: const Scaffold(
                bottomNavigationBar: AppBottomNavigationBar(currentIndex: 0),
              ),
            ),
          );
        },
      ),
    );
  }

  group('AppBottomNavigationBar Tests', () {
    testWidgets('Renders all 5 navigation items in English', (tester) async {
      await tester.pumpWidget(createTestWidget(locale: const Locale('en')));
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Exercises'), findsOneWidget);
      expect(find.text('AI Assistant'), findsOneWidget);
      expect(find.text('Progress'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('Renders all 5 navigation items in Arabic (RTL)', (
      tester,
    ) async {
      await tester.pumpWidget(createTestWidget(locale: const Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('الرئيسية'), findsOneWidget);
      expect(find.text('التمارين'), findsOneWidget);
      expect(find.text('المساعد الذكي'), findsOneWidget);
      expect(find.text('التقدم'), findsOneWidget);
      expect(find.text('الملف الشخصي'), findsOneWidget);
    });

    testWidgets('Renders all 5 navigation items in Turkish', (tester) async {
      await tester.pumpWidget(createTestWidget(locale: const Locale('tr')));
      await tester.pumpAndSettle();

      expect(find.text('Ana Sayfa'), findsOneWidget);
      expect(find.text('Egzersizler'), findsOneWidget);
      expect(find.text('AI Asistanı'), findsOneWidget);
      expect(find.text('İlerleme'), findsOneWidget);
      expect(find.text('Profil'), findsOneWidget);
    });
  });
}
