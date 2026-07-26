import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/l10n/app_localizations.dart';
import 'core/l10n/locale_provider.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'repositories/coach/mock_coach_notification_repository.dart';
import 'repositories/coach/mock_coach_profile_repository.dart';
import 'repositories/coach/mock_coach_team_repository.dart';
import 'repositories/mock_auth_repository.dart';
import 'repositories/mock_exercise_repository.dart';
import 'repositories/mock_onboarding_repository.dart';

class FootballPlayerApp extends StatelessWidget {
  const FootballPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => MockAuthRepository()),
        ChangeNotifierProvider(create: (_) => MockOnboardingRepository()),
        ChangeNotifierProvider(create: (_) => MockExerciseRepository()),
        ChangeNotifierProvider(create: (_) => MockCoachProfileRepository()),
        ChangeNotifierProvider(create: (_) => MockCoachTeamRepository()),
        ChangeNotifierProvider(
          create: (_) => MockCoachNotificationRepository(),
        ),
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, child) {
          return MaterialApp.router(
            title: 'PROJECT NAME',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.darkTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.dark,
            routerConfig: appRouter,
            locale: localeProvider.locale,
            supportedLocales: const [Locale('en'), Locale('ar'), Locale('tr')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            builder: (context, child) {
              return Directionality(
                textDirection: localeProvider.textDirection,
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
