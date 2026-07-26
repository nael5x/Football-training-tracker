import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/core/navigation/app_router.dart';
import 'package:mobile_app/core/navigation/routes.dart';
import 'package:mobile_app/repositories/coach/mock_coach_notification_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_profile_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_team_repository.dart';
import 'package:mobile_app/repositories/mock_auth_repository.dart';
import 'package:mobile_app/repositories/mock_exercise_repository.dart';
import 'package:mobile_app/repositories/mock_onboarding_repository.dart';
import 'package:provider/provider.dart';

Widget _createTestApp(String key) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ChangeNotifierProvider(create: (_) => MockAuthRepository()),
      ChangeNotifierProvider(create: (_) => MockOnboardingRepository()),
      ChangeNotifierProvider(create: (_) => MockExerciseRepository()),
      ChangeNotifierProvider(create: (_) => MockCoachProfileRepository()),
      ChangeNotifierProvider(create: (_) => MockCoachTeamRepository()),
      ChangeNotifierProvider(create: (_) => MockCoachNotificationRepository()),
    ],
    child: MaterialApp.router(
      key: Key(key),
      routerConfig: createRouter(
        initialLocation: AppRoutes.roleSelection,
        navigatorKey: GlobalKey<NavigatorState>(),
      ),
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

void main() {
  group('Role Navigation & Regression Tests', () {
    testWidgets('Coach selection navigates through coach onboarding flow', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestApp('coach_flow'));
      await tester.pumpAndSettle();

      expect(find.text('Choose Your Role'), findsOneWidget);

      // Select Coach role
      await tester.tap(find.text('Coach'));
      await tester.pumpAndSettle();

      // Tap CONTINUE button
      await tester.tap(find.text('CONTINUE'));
      await tester.pumpAndSettle();

      expect(find.text('Coach Specialization'), findsOneWidget);

      // Tap CONTINUE button to go to Coach Profile Setup
      await tester.tap(find.text('CONTINUE'));
      await tester.pumpAndSettle();

      expect(find.text('Coach Profile Setup'), findsOneWidget);
    });

    testWidgets(
      'Player selection regression test retains existing player onboarding route',
      (tester) async {
        await tester.pumpWidget(_createTestApp('player_flow'));
        await tester.pumpAndSettle();

        expect(find.text('Choose Your Role'), findsOneWidget);

        // Select Player role
        await tester.tap(find.text('Player'));
        await tester.pumpAndSettle();

        // Tap CONTINUE button
        await tester.tap(find.text('CONTINUE'));
        await tester.pumpAndSettle();

        expect(find.text('Personal Details'), findsOneWidget);
      },
    );
  });
}
