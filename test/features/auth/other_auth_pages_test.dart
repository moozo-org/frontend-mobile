import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moozo/features/auth/presentation/pages/sign_up_page.dart';

import '../../helpers.dart';

Finder field(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(Column)).first,
  matching: find.byType(TextFormField),
);

void main() {
  group('sign up', () {
    testWidgets('requires every field and the terms', (tester) async {
      SignUpData? got;
      await pumpMoozo(tester, SignUpPage(onSubmit: (d) => got = d));
      await tester.tap(find.text('Créer mon compte'));
      await tester.pumpAndSettle();
      expect(find.text('Ce champ est obligatoire.'), findsNWidgets(4));
      expect(
        find.text('Tu dois accepter les CGU pour continuer.'),
        findsOneWidget,
      );
      expect(got, isNull);
    });

    testWidgets('submits valid data', (tester) async {
      SignUpData? got;
      await pumpMoozo(tester, SignUpPage(onSubmit: (d) => got = d));
      await tester.enterText(field('Prénom'), 'Jane ');
      await tester.enterText(field('Nom'), 'Doe');
      await tester.enterText(field('Courriel'), 'jane@x.com');
      await tester.enterText(field('Mot de passe'), 'Password1');
      await tester.tap(find.textContaining("J'accepte les"));
      await tester.tap(find.text('Créer mon compte'));
      await tester.pumpAndSettle();
      expect(got, (
        firstName: 'Jane',
        lastName: 'Doe',
        email: 'jane@x.com',
        password: 'Password1',
      ));
    });
  });
}
