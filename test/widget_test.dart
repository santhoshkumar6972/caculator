import 'package:flutter_test/flutter_test.dart';

import 'package:calculator_app/main.dart';

void main() {
  testWidgets('Calculator smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CalculatorApp());

    // Verify that the calculator displays "0".
    expect(find.text('0'), findsOneWidget);

    // Tap the "1" button and verify that "1" appears.
    await tester.tap(find.text('1'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    // Tap "+" button
    await tester.tap(find.text('+'));
    await tester.pump();

    // Tap "2" button
    await tester.tap(find.text('2'));
    await tester.pump();

    // Tap "=" button
    await tester.tap(find.text('='));
    await tester.pump();

    // Verify that "3" appears (1 + 2 = 3)
    expect(find.text('3'), findsOneWidget);
  });
}
