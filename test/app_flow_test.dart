import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moozo/main.dart';

/// Walks the demo navigation between the account screens.
void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> tapText(WidgetTester tester, Pattern text) async {
    await tester.tap(find.textContaining(text).last);
    await tester.pumpAndSettle();
  }

  testWidgets('sign up leads to verification with a masked email', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('fr')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(const MoozoApp());
    await tester.pumpAndSettle();
    await tapText(tester, "S'inscrire");
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Jane');
    await tester.enterText(fields.at(1), 'Doe');
    await tester.enterText(fields.at(2), 'jane@x.com');
    await tester.enterText(fields.at(3), 'Password1');
    await tapText(tester, "J'accepte");
    await tester.ensureVisible(find.text('Créer mon compte'));
    await tapText(tester, 'Créer mon compte');
    expect(find.text('Vérifie ton compte'), findsOneWidget);
    expect(find.textContaining('j•••@x.com'), findsOneWidget);
    await tester.pump(const Duration(seconds: 61)); // let the resend timer end
  });
}
