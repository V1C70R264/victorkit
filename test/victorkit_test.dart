import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:victorkit/components.dart';

void main() {
  testWidgets('VictorAdaptiveButton renders label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: VictorAdaptiveButton(label: 'Go', onPressed: null),
        ),
      ),
    );
    expect(find.text('Go'), findsOneWidget);
  });
}
