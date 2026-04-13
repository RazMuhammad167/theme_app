// Simple smoke test for the new Pulse experience.

import 'package:flutter_test/flutter_test.dart';

import 'package:theme_app/main.dart';

void main() {
  testWidgets('PulseApp renders splash branding', (WidgetTester tester) async {
    await tester.pumpWidget(const PulseApp());
    await tester.pumpAndSettle();

    expect(find.text('Pulse'), findsOneWidget);
    expect(find.text('A mindful workspace that keeps focus light'), findsOneWidget);
  });
}
