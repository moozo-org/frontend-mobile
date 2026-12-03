import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moozo/core/widgets/moozo_button.dart';

import '../../helpers.dart';

void main() {
  InkWell ink(WidgetTester tester) => tester.widget(
    find.descendant(
      of: find.byType(MoozoButton),
      matching: find.byType(InkWell),
    ),
  );

  testWidgets('calls onPressed when tapped', (tester) async {
    var taps = 0;
    await pumpMoozo(
      tester,
      Scaffold(
        body: MoozoButton(label: 'Go', onPressed: () => taps++),
      ),
    );
    await tester.tap(find.text('Go'));
    expect(taps, 1);
  });

  testWidgets('shows a spinner and ignores taps while loading', (tester) async {
    // The spinner never settles, so pump once instead of pumpAndSettle.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MoozoButton(label: 'Go', loading: true, onPressed: () {}),
        ),
      ),
    );
    expect(find.text('Go'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(ink(tester).onTap, isNull);
  });

  testWidgets('is disabled without onPressed', (tester) async {
    await pumpMoozo(
      tester,
      const Scaffold(body: MoozoButton(label: 'Go', onPressed: null)),
    );
    expect(ink(tester).onTap, isNull);
  });
}
