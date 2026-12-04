import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moozo/features/auth/presentation/pages/login_page.dart';

import '../../helpers.dart';

void main() {
  Finder field(String label) => find.descendant(
    of: find
        .ancestor(of: find.text(label), matching: find.byType(Column))
        .first,
    matching: find.byType(TextFormField),
  );

  testWidgets('shows the design texts', (tester) async {
    await pumpMoozo(tester, const LoginPage());
    for (final text in [
      'Bon retour',
      'Connecte-toi à ton espace.',
      'Courriel ou téléphone',
      'Mot de passe',
      'Se connecter',
      'ou',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  testWidgets('empty form shows errors and does not submit', (tester) async {
    var submitted = false;
    await pumpMoozo(tester, LoginPage(onSubmit: (_, _) => submitted = true));
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();
    expect(find.text('Ce champ est obligatoire.'), findsNWidgets(2));
    expect(submitted, isFalse);
  });

  testWidgets('submits trimmed identifier and raw password', (tester) async {
    (String, String)? got;
    await pumpMoozo(tester, LoginPage(onSubmit: (i, p) => got = (i, p)));
    await tester.enterText(field('Courriel ou téléphone'), ' jane@x.com ');
    await tester.enterText(field('Mot de passe'), ' secret ');
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();
    expect(got, ('jane@x.com', ' secret '));
  });

  testWidgets('eye button shows and hides the password', (tester) async {
    await pumpMoozo(tester, const LoginPage());
    bool obscured() => tester
        .widget<EditableText>(
          find.descendant(
            of: field('Mot de passe'),
            matching: find.byType(EditableText),
          ),
        )
        .obscureText;
    expect(obscured(), isTrue);
    await tester.tap(find.byTooltip('Afficher le mot de passe'));
    await tester.pump();
    expect(obscured(), isFalse);
    await tester.tap(find.byTooltip('Masquer le mot de passe'));
    await tester.pump();
    expect(obscured(), isTrue);
  });

  testWidgets('links call their callbacks', (tester) async {
    var forgot = 0, signUp = 0;
    await pumpMoozo(
      tester,
      LoginPage(onForgotPassword: () => forgot++, onSignUp: () => signUp++),
    );
    await tester.tap(find.textContaining('Mot de passe oublié'));
    await tester.tap(find.textContaining("S'inscrire"));
    expect((forgot, signUp), (1, 1));
  });
}
