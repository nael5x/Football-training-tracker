import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/features/coach_dashboard/presentation/coach_dashboard_screen.dart';
import 'package:mobile_app/repositories/coach/mock_coach_notification_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_profile_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_team_repository.dart';
import 'package:provider/provider.dart';

Widget _createLocalizedApp(Locale locale) {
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
      home: const CoachDashboardScreen(),
    ),
  );
}

void main() {
  group('Coach Multi-Language & Arabic RTL Tests', () {
    testWidgets('Renders Coach Dashboard in English', (tester) async {
      await tester.pumpWidget(_createLocalizedApp(const Locale('en')));
      await tester.pumpAndSettle();

      expect(find.textContaining('Welcome Coach'), findsOneWidget);
      expect(find.text('Assigned Teams'), findsOneWidget);
    });

    testWidgets('Renders Coach Dashboard in Arabic with RTL Directionality', (
      tester,
    ) async {
      await tester.pumpWidget(_createLocalizedApp(const Locale('ar')));
      await tester.pumpAndSettle();

      expect(find.textContaining('أهلاً بك يا مدرب'), findsOneWidget);
      expect(find.text('الفرق المعينة'), findsOneWidget);

      final directionality = tester.widget<Directionality>(
        find.byType(Directionality).first,
      );
      expect(directionality.textDirection, equals(TextDirection.rtl));
    });

    testWidgets('Renders Coach Dashboard in Turkish', (tester) async {
      await tester.pumpWidget(_createLocalizedApp(const Locale('tr')));
      await tester.pumpAndSettle();

      expect(find.textContaining('Hoş Geldin Antrenör'), findsOneWidget);
      expect(find.text('Atanan Takımlar'), findsOneWidget);
    });
  });
}
