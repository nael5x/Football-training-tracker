import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/app.dart';

void main() {
  testWidgets('App renders FootballPlayerApp successfully', (tester) async {
    await tester.pumpWidget(const FootballPlayerApp());
    await tester.pumpAndSettle();
    expect(find.text('PROJECT NAME'), findsOneWidget);
  });
}
