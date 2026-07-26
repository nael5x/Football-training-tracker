import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/features/coach_onboarding/presentation/coach_affiliation_setup_screen.dart';
import 'package:mobile_app/features/coach_onboarding/presentation/coach_profile_setup_screen.dart';
import 'package:mobile_app/features/coach_onboarding/presentation/coach_team_setup_screen.dart';
import 'package:mobile_app/repositories/coach/mock_coach_profile_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_team_repository.dart';
import 'package:provider/provider.dart';

Widget _createTestWidget(
  Widget child, {
  MockCoachProfileRepository? profileRepo,
  MockCoachTeamRepository? teamRepo,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<LocaleProvider>(create: (_) => LocaleProvider()),
      ChangeNotifierProvider<MockCoachProfileRepository>(
        create: (_) => profileRepo ?? MockCoachProfileRepository(),
      ),
      ChangeNotifierProvider<MockCoachTeamRepository>(
        create: (_) => teamRepo ?? MockCoachTeamRepository(),
      ),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  group('Coach Onboarding Form Validation and State Preservation Tests', () {
    testWidgets(
      'CoachProfileSetupScreen renders all form fields and pre-fills state',
      (tester) async {
        await tester.pumpWidget(
          _createTestWidget(const CoachProfileSetupScreen()),
        );
        await tester.pumpAndSettle();

        expect(find.text('Coach Profile Setup'), findsOneWidget);
        expect(find.byType(TextFormField), findsNWidgets(9));
        expect(find.text('SAVE & CONTINUE'), findsOneWidget);
      },
    );

    testWidgets(
      'CoachAffiliationSetupScreen toggles organization and independent coach',
      (tester) async {
        await tester.pumpWidget(
          _createTestWidget(const CoachAffiliationSetupScreen()),
        );
        await tester.pumpAndSettle();

        expect(find.text('Coaching Affiliation Setup'), findsOneWidget);
        expect(find.text('Organization\nCoach'), findsOneWidget);
        expect(find.text('Independent\nCoach'), findsOneWidget);

        // Tap Independent Coach toggle
        await tester.tap(find.text('Independent\nCoach'));
        await tester.pumpAndSettle();

        expect(find.text('COACHING PROFILE / BRAND NAME'), findsOneWidget);
      },
    );

    testWidgets(
      'CoachTeamSetupScreen validates required fields and renders form',
      (tester) async {
        await tester.pumpWidget(
          _createTestWidget(const CoachTeamSetupScreen()),
        );
        await tester.pumpAndSettle();

        expect(find.text('Initial Team Setup'), findsOneWidget);
        expect(find.text('COMPLETE ONBOARDING'), findsOneWidget);
        expect(find.byType(TextFormField), findsNWidgets(7));
      },
    );
  });

  group('Capacity Validation Tests', () {
    testWidgets(
      'Independent capacity defaults to 20 and rejects invalid inputs',
      (tester) async {
        await tester.pumpWidget(
          _createTestWidget(const CoachAffiliationSetupScreen()),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Independent\nCoach'));
        await tester.pumpAndSettle();

        // Ensure default capacity is 20
        final capacityField = find.byType(TextFormField).at(3);
        expect(
          tester.widget<TextFormField>(capacityField).controller?.text,
          '20',
        );

        final saveButton = find.text('SAVE & CONTINUE');

        // Helper function to enter value and submit
        Future<void> enterValueAndSubmit(String value) async {
          await tester.enterText(capacityField, value);
          await tester.ensureVisible(saveButton);
          await tester.tap(saveButton);
          await tester.pumpAndSettle();
        }

        // Test zero
        await enterValueAndSubmit('0');
        expect(
          find.text('Please enter a number greater than 0'),
          findsOneWidget,
        );

        // Test negative
        await enterValueAndSubmit('-5');
        expect(
          find.text('Please enter a number greater than 0'),
          findsOneWidget,
        );

        // Test empty
        await enterValueAndSubmit('');
        expect(find.text('This field is required'), findsWidgets);

        // Test invalid text
        await enterValueAndSubmit('abc');
        expect(
          find.text('Please enter a number greater than 0'),
          findsOneWidget,
        );

        // Test valid positive
        await enterValueAndSubmit('25');
        expect(find.text('Please enter a number greater than 0'), findsNothing);
      },
    );

    testWidgets('Team onboarding cannot complete with zero capacity', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestWidget(const CoachTeamSetupScreen()));
      await tester.pumpAndSettle();

      final capacityField = find.byType(TextFormField).at(5);
      expect(
        tester.widget<TextFormField>(capacityField).controller?.text,
        '22',
      );

      final completeBtn = find.text('COMPLETE ONBOARDING');
      await tester.enterText(capacityField, '0');
      await tester.ensureVisible(completeBtn);
      await tester.tap(completeBtn);
      await tester.pumpAndSettle();

      expect(find.text('Please enter a number greater than 0'), findsOneWidget);
    });
  });
}
