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

  testWidgets('login ↔ sign up ↔ forgot password ↔ profile', (tester) async {
    tester.platformDispatcher.localesTestValue = [const Locale('fr')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(const MoozoApp());
    await tester.pumpAndSettle();
    expect(find.text('Bon retour'), findsOneWidget);

    await tapText(tester, "S'inscrire");
    expect(find.text('Créer un compte'), findsOneWidget);
    await tester.tap(find.byTooltip('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Bon retour'), findsOneWidget);

    await tapText(tester, 'Mot de passe oublié ?');
    expect(find.text('Envoyer le lien'), findsOneWidget);
    await tapText(tester, 'connexion');
    expect(find.text('Bon retour'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'a@b.co');
    await tester.enterText(find.byType(TextFormField).at(1), 'x');
    await tapText(tester, 'Se connecter');
    expect(find.text('Profil'), findsOneWidget);

    await tapText(tester, 'Modifier le profil');
    expect(find.text('Enregistrer'), findsOneWidget);
    await tapText(tester, 'Annuler');
    await tapText(tester, 'Se déconnecter');
    expect(find.text('Bon retour'), findsOneWidget);
  });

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
