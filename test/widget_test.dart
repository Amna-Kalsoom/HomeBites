import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:question2/main.dart';

void main() {
  testWidgets('HomeBites app displays splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byIcon(Icons.fastfood), findsOneWidget);

    // Advance through each delayed splash transition.
    for (var splash = 0; splash < 4; splash++) {
      await tester.pump(const Duration(seconds: 2));
    }
    await tester.pumpAndSettle();

    expect(find.text('WELCOME'), findsOneWidget);
  });
}
