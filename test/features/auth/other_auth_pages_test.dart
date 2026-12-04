import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moozo/core/router/app_router.dart';
import 'package:moozo/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:moozo/features/auth/presentation/pages/sign_up_page.dart';
import 'package:moozo/features/auth/presentation/pages/verify_account_page.dart';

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

  group('verify', () {
    testWidgets('button unlocks at 6 digits, then submits the code', (
      tester,
    ) async {
      String? got;
      await pumpMoozo(
        tester,
        VerifyAccountPage(destination: 'j•••@x.com', onSubmit: (c) => got = c),
      );
      expect(find.textContaining('j•••@x.com'), findsOneWidget);
      await tester.enterText(find.byType(TextField), '12a3');
      await tester.pump();
      expect(find.text('3'), findsOneWidget); // letters are dropped
      await tester.enterText(find.byType(TextField), '123456');
      await tester.pump();
      expect(got, '123456'); // auto-submit when complete
      got = null;
      await tester.tap(find.text('Vérifier le compte'));
      expect(got, '123456');
    });

    testWidgets('resend unlocks after the delay and restarts it', (
      tester,
    ) async {
      var resent = 0;
      await pumpMoozo(
        tester,
        VerifyAccountPage(
          destination: 'x',
          resendDelay: const Duration(seconds: 2),
          onResend: () => resent++,
        ),
      );
      expect(find.textContaining('Renvoyer dans 0:02'), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      await tester.tap(find.text('Renvoyer'));
      await tester.pump();
      expect(resent, 1);
      expect(find.textContaining('Renvoyer dans 0:02'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
    });
  });

  testWidgets('forgot password requires the identifier', (tester) async {
    String? got;
    await pumpMoozo(tester, ForgotPasswordPage(onSubmit: (v) => got = v));
    await tester.tap(find.text('Envoyer le lien'));
    await tester.pumpAndSettle();
    expect(find.text('Ce champ est obligatoire.'), findsOneWidget);
    await tester.enterText(field('Courriel ou téléphone'), ' jane@x.com');
    await tester.tap(find.text('Envoyer le lien'));
    expect(got, 'jane@x.com');
  });

  test('maskEmail', () {
    expect(maskEmail('gregoire@email.com'), 'g•••@email.com');
    expect(maskEmail('nope'), 'nope');
  });
}
