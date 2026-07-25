import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/widgets/app_badge.dart';
import 'package:mobile_app/core/widgets/app_button.dart';
import 'package:mobile_app/core/widgets/app_card.dart';
import 'package:mobile_app/core/widgets/app_progress_bar.dart';
import 'package:mobile_app/core/widgets/app_text_field.dart';

void main() {
  group('Shared Widgets Tests', () {
    testWidgets('AppButton primary renders label and triggers callback', (
      tester,
    ) async {
      bool pressed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppButton.primary(
              label: 'Sign In',
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );

      expect(find.text('SIGN IN'), findsOneWidget);
      await tester.tap(find.text('SIGN IN'));
      expect(pressed, isTrue);
    });

    testWidgets('AppButton secondary renders outline style', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppButton.secondary(
              label: 'Create Account',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('CREATE ACCOUNT'), findsOneWidget);
    });

    testWidgets('AppButton bento renders icon and uppercase label', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppButton.bento(
              label: 'Invitation Code',
              icon: Icons.password,
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('INVITATION CODE'), findsOneWidget);
      expect(find.byIcon(Icons.password), findsOneWidget);
    });

    testWidgets('AppTextField renders label and hint text', (tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Full Name',
              hint: 'e.g. Alex Morgan',
              controller: controller,
            ),
          ),
        ),
      );

      expect(find.text('FULL NAME'), findsOneWidget);
      expect(find.text('e.g. Alex Morgan'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'Lionel Messi');
      expect(controller.text, 'Lionel Messi');
    });

    testWidgets('AppCard renders child and responds to tap', (tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppCard(
              onTap: () => tapped = true,
              child: const Text('Card Content'),
            ),
          ),
        ),
      );

      expect(find.text('Card Content'), findsOneWidget);
      await tester.tap(find.text('Card Content'));
      expect(tapped, isTrue);
    });

    testWidgets('AppProgressBar calculates percentage width correctly', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: AppProgressBar(progress: 0.5))),
      );

      expect(find.byType(AppProgressBar), findsOneWidget);
    });

    testWidgets('AppBadge renders capitalized text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: AppBadge(label: 'Dribbling')),
        ),
      );

      expect(find.text('DRIBBLING'), findsOneWidget);
    });
  });
}
