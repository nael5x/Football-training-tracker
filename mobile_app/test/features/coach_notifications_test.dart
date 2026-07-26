import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:mobile_app/features/coach_dashboard/presentation/coach_notifications_screen.dart';
import 'package:mobile_app/repositories/coach/mock_coach_notification_repository.dart';
import 'package:provider/provider.dart';

Widget _createTestNotifications() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<LocaleProvider>(create: (_) => LocaleProvider()),
      ChangeNotifierProvider(create: (_) => MockCoachNotificationRepository()),
    ],
    child: const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: CoachNotificationsScreen(),
    ),
  );
}

void main() {
  group('Coach Notifications Screen & Filter Tests', () {
    testWidgets('Renders notifications feed and category filter chips', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestNotifications());
      await tester.pumpAndSettle();

      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Unread'), findsOneWidget);
      expect(find.text('Urgent'), findsOneWidget);
      expect(find.text('Submissions'), findsOneWidget);
      expect(find.text('AI Reviews'), findsOneWidget);
    });

    testWidgets('Filtering by Unread updates notification list items', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestNotifications());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();

      expect(find.text('Player Pain Alert'), findsOneWidget);
      expect(find.text('AI Analysis Complete'), findsOneWidget);
      expect(find.text('Exercise Submitted'), findsOneWidget);
    });

    testWidgets('Mark All Read updates notification badge count', (
      tester,
    ) async {
      await tester.pumpWidget(_createTestNotifications());
      await tester.pumpAndSettle();

      expect(find.text('3 unread'), findsOneWidget);

      await tester.tap(find.text('Mark All Read'));
      await tester.pumpAndSettle();

      expect(find.text('0 unread'), findsOneWidget);
    });
  });
}
