import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/l10n/app_localizations.dart';
import 'package:mobile_app/core/l10n/locale_provider.dart';
import 'package:provider/provider.dart';

void main() {
  group('Localization Tests', () {
    testWidgets('Loads English localizations correctly', (tester) async {
      late AppLocalizations l10n;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('ar'), Locale('tr')],
          home: Builder(
            builder: (context) {
              l10n = AppLocalizations.of(context)!;
              return Text(l10n.welcomeHeadline);
            },
          ),
        ),
      );

      expect(l10n.welcomeHeadline, 'Elevate Your Game');
      expect(find.text('Elevate Your Game'), findsOneWidget);
    });

    testWidgets('Loads Arabic localizations and handles RTL text direction', (
      tester,
    ) async {
      final localeProvider = LocaleProvider()..setLanguageCode('ar');
      late AppLocalizations l10n;

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: localeProvider,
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
                supportedLocales: const [
                  Locale('en'),
                  Locale('ar'),
                  Locale('tr'),
                ],
                home: Builder(
                  builder: (context) {
                    l10n = AppLocalizations.of(context)!;
                    return Directionality(
                      textDirection: provider.textDirection,
                      child: Text(l10n.welcomeHeadline),
                    );
                  },
                ),
              );
            },
          ),
        ),
      );

      expect(localeProvider.textDirection, TextDirection.rtl);
      expect(l10n.welcomeHeadline, 'ارتقِ بمستواك');
      expect(find.text('ارتقِ بمستواك'), findsOneWidget);
    });

    testWidgets('Loads Turkish localizations correctly', (tester) async {
      late AppLocalizations l10n;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('tr'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('ar'), Locale('tr')],
          home: Builder(
            builder: (context) {
              l10n = AppLocalizations.of(context)!;
              return Text(l10n.welcomeHeadline);
            },
          ),
        ),
      );

      expect(l10n.welcomeHeadline, 'Performansını Yükselt');
      expect(find.text('Performansını Yükselt'), findsOneWidget);
    });
  });
}
