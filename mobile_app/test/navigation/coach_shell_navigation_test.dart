import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/widgets/coach/coach_shell.dart';
import 'package:mobile_app/repositories/coach/mock_coach_notification_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_profile_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_team_repository.dart';
import 'package:provider/provider.dart';

Widget _createTestShell([Locale locale = const Locale('en')]) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => MockCoachProfileRepository()),
      ChangeNotifierProvider(create: (_) => MockCoachTeamRepository()),
      ChangeNotifierProvider(create: (_) => MockCoachNotificationRepository()),
    ],
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const CoachShell(),
    ),
  );
}

void main() {
  group('Coach Shell Navigation & Placeholder Dialog Tests', () {
    testWidgets(
      'Renders exact 5 tabs and does not contain Players or Exercises',
      (tester) async {
        await tester.pumpWidget(_createTestShell());
        await tester.pumpAndSettle();

        expect(find.text('Dashboard'), findsWidgets);
        expect(find.text('Teams'), findsWidgets);
        expect(find.text('Programs'), findsWidgets);
        expect(find.text('Reviews'), findsWidgets);
        expect(find.text('Profile'), findsWidgets);

        expect(find.text('Players'), findsNothing);
        expect(find.text('Exercises'), findsNothing);
      },
    );

    testWidgets('Tapping Teams tab shows Coming in Phase 2B dialog', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestShell());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Teams').last);
      await tester.pumpAndSettle();

      expect(find.text('Coming in Phase 2B'), findsOneWidget);
      expect(
        find.text('The Teams feature will be available in Phase 2B.'),
        findsOneWidget,
      );
      expect(find.text('Close'), findsOneWidget);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
    });

    testWidgets('Tapping Programs tab shows Coming in a later phase dialog', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestShell());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Programs').last);
      await tester.pumpAndSettle();

      expect(find.text('Coming in a Later Phase'), findsOneWidget);
      expect(
        find.text('The Programs feature will be available in a later phase.'),
        findsOneWidget,
      );
      expect(find.text('Close'), findsOneWidget);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
    });

    testWidgets('Tapping Reviews tab shows Coming in a later phase dialog', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestShell());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Reviews').last);
      await tester.pumpAndSettle();

      expect(find.text('Coming in a Later Phase'), findsOneWidget);
      expect(
        find.text('The Reviews feature will be available in a later phase.'),
        findsOneWidget,
      );
      expect(find.text('Close'), findsOneWidget);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
    });

    testWidgets(
      'Tapping Profile tab shows Profile Settings Unavailable dialog',
      (tester) async {
        await tester.pumpWidget(_createTestShell());
        await tester.pumpAndSettle();

        await tester.tap(find.text('Profile').last);
        await tester.pumpAndSettle();

        expect(find.text('Profile Settings Unavailable'), findsOneWidget);
        expect(
          find.text(
            'Coach profile management is scheduled for the upcoming release.',
          ),
          findsOneWidget,
        );
        expect(find.text('Close'), findsOneWidget);

        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets('Renders Coach Shell Bottom Navigation in Arabic', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestShell(const Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.text('الرئيسية'), findsWidgets);
      expect(find.text('الفرق'), findsWidgets);
      expect(find.text('البرامج'), findsWidgets);
      expect(find.text('المراجعات'), findsWidgets);
      expect(find.text('الملف الشخصي'), findsWidgets);
    });

    testWidgets('Renders Coach Shell Bottom Navigation in Turkish', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestShell(const Locale('tr')));
      await tester.pumpAndSettle();

      expect(find.text('Ana Sayfa'), findsWidgets);
      expect(find.text('Takımlar'), findsWidgets);
      expect(find.text('Programlar'), findsWidgets);
      expect(find.text('İncelemeler'), findsWidgets);
      expect(find.text('Profil'), findsWidgets);
    });
  });
}
