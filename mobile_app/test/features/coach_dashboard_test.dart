import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/features/coach_dashboard/presentation/coach_dashboard_screen.dart';
import 'package:mobile_app/repositories/coach/mock_coach_notification_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_profile_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_team_repository.dart';
import 'package:provider/provider.dart';

Widget _createTestDashboard() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<LocaleProvider>(create: (_) => LocaleProvider()),
      ChangeNotifierProvider(create: (_) => MockCoachProfileRepository()),
      ChangeNotifierProvider(create: (_) => MockCoachTeamRepository()),
      ChangeNotifierProvider(create: (_) => MockCoachNotificationRepository()),
    ],
    child: const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: CoachDashboardScreen(),
    ),
  );
}

void main() {
  group('Coach Dashboard Screen Tests', () {
    testWidgets('Renders coach greeting, metrics, and sections', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestDashboard());
      await tester.pumpAndSettle();

      expect(find.textContaining('Welcome Coach'), findsOneWidget);
      expect(find.text('Assigned Teams'), findsOneWidget);
      expect(find.text('Active Players'), findsOneWidget);
      expect(find.text('Today\'s Tasks'), findsOneWidget);
      expect(find.text('Quick Actions'), findsOneWidget);
    });

    testWidgets(
      'Tapping quick action tile displays feature placeholder dialog',
      (tester) async {
        await tester.pumpWidget(_createTestDashboard());
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Assign Exercise'));
        await tester.tap(find.text('Assign Exercise'));
        await tester.pumpAndSettle();

        expect(find.text('Feature Placeholder'), findsOneWidget);
        expect(find.text('Close'), findsOneWidget);

        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();
      },
    );
  });
}
