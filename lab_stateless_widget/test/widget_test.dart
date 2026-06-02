import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab_stateless_widget/main.dart';
import 'package:lab_stateless_widget/screens/counter_lab.dart';

void main() {
  testWidgets('Dashboard renders and lists labs', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the dashboard header is present.
    expect(find.text('Flutter UI Labs'), findsOneWidget);
    expect(find.text('StatelessWidget Labs'), findsOneWidget);
    expect(find.text('StatefulWidget Labs'), findsOneWidget);

    // Verify that lab titles are present.
    expect(find.text('1. Personal Profile Card'), findsOneWidget);
    expect(find.text('1. Enhanced Counter App'), findsOneWidget);
  });

  testWidgets('Counter Lab functionality works', (WidgetTester tester) async {
    // Build the CounterLab widget directly for focused testing
    await tester.pumpWidget(
      const MaterialApp(
        home: CounterLab(),
      ),
    );

    // Verify that the counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('EVEN NUMBER'), findsOneWidget);

    // Tap the '+' icon button (which is the increment button)
    // In counter_lab.dart, the increment button has the tooltip 'Increment' and icon Icons.add_rounded
    final incrementFinder = find.byTooltip('Increment');
    expect(incrementFinder, findsOneWidget);
    
    await tester.tap(incrementFinder);
    await tester.pump();

    // Verify that counter has incremented to 1
    expect(find.text('1'), findsOneWidget);
    expect(find.text('0'), findsNothing);
    expect(find.text('ODD NUMBER'), findsOneWidget);

    // Tap '-' (decrement) button
    final decrementFinder = find.byTooltip('Decrement');
    expect(decrementFinder, findsOneWidget);

    await tester.tap(decrementFinder);
    await tester.pump();

    // Verify that counter decremented back to 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);
    expect(find.text('EVEN NUMBER'), findsOneWidget);
  });
}
