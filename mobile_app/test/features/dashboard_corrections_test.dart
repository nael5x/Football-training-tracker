import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/features/player_dashboard/presentation/player_dashboard_screen.dart';
import 'package:mobile_app/repositories/mock_auth_repository.dart';
import 'package:mobile_app/repositories/mock_exercise_repository.dart';
import 'package:mobile_app/repositories/mock_onboarding_repository.dart';
import 'package:provider/provider.dart';

void main() {
  Widget createDashboardApp({Locale locale = const Locale('en')}) {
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
              child: const PlayerDashboardScreen(),
            ),
          );
        },
      ),
    );
  }

  group('Player Dashboard Phase 1 UI Correction Tests', () {
    testWidgets('Displays English Daily Streak and Completed Goal', (
      tester,
    ) async {
      await tester.pumpWidget(createDashboardApp(locale: const Locale('en')));
      await tester.pumpAndSettle();

      expect(find.text('DAILY STREAK'), findsOneWidget);
      expect(find.text('14 Days'), findsOneWidget);
      expect(find.text('3 OF 4 COMPLETED'), findsOneWidget);
    });

    testWidgets('Displays Arabic Daily Streak and Completed Goal', (
      tester,
    ) async {
      await tester.pumpWidget(createDashboardApp(locale: const Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('سلسلة الالتزام اليومية'), findsOneWidget);
      expect(find.text('14 يومًا'), findsOneWidget);
      expect(find.text('تم إكمال 3 من 4'), findsOneWidget);
    });

    testWidgets('Displays Turkish Daily Streak and Completed Goal', (
      tester,
    ) async {
      await tester.pumpWidget(createDashboardApp(locale: const Locale('tr')));
      await tester.pumpAndSettle();

      expect(find.text('GÜNLÜK SERİ'), findsOneWidget);
      expect(find.text('14 Gün'), findsOneWidget);
      expect(
        find.text('4 egzersizin 3’ü tamamlandı'.toUpperCase()),
        findsOneWidget,
      );
    });
  });
}
