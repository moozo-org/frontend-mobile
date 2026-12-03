import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moozo/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:moozo/features/profile/presentation/pages/profile_page.dart';

import '../../helpers.dart';

void main() {
  testWidgets('profile shows the user and its actions', (tester) async {
    var logOut = 0, edit = 0;
    await pumpMoozo(
      tester,
      ProfilePage(
        firstName: 'Jane',
        lastName: 'Doe',
        email: 'jane@x.com',
        onLogOut: () => logOut++,
        onEditProfile: () => edit++,
      ),
    );
    expect(find.text('JD'), findsOneWidget);
    expect(find.text('Jane Doe'), findsOneWidget);
    expect(find.text('jane@x.com'), findsOneWidget);
    expect(find.text('Supprimer mon compte'), findsOneWidget);
    await tester.tap(find.text('Se déconnecter'));
    await tester.tap(find.text('Modifier le profil'));
    expect((logOut, edit), (1, 1));
  });

  testWidgets('edit profile saves the changes, initials follow', (
    tester,
  ) async {
    ProfileData? saved;
    await pumpMoozo(
      tester,
      EditProfilePage(
        initial: (
          firstName: 'Jane',
          lastName: 'Doe',
          email: 'jane@x.com',
          phone: '',
        ),
        onSave: (d) => saved = d,
      ),
    );
    await tester.enterText(find.widgetWithText(TextFormField, 'Jane'), 'Mary');
    await tester.pump();
    expect(find.text('MD'), findsOneWidget);
    await tester.tap(find.text('Enregistrer'));
    await tester.pumpAndSettle();
    expect(saved, (
      firstName: 'Mary',
      lastName: 'Doe',
      email: 'jane@x.com',
      phone: '',
    ));
  });
}
