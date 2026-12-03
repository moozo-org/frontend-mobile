import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moozo/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:moozo/features/auth/presentation/pages/login_page.dart';
import 'package:moozo/features/auth/presentation/pages/sign_up_page.dart';
import 'package:moozo/features/auth/presentation/pages/verify_account_page.dart';
import 'package:moozo/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:moozo/features/profile/presentation/pages/profile_page.dart';

import '../helpers.dart';

/// Every account screen fits a small phone, with and without the keyboard.
void main() {
  final pages = <String, Widget>{
    'login': const LoginPage(),
    'sign up': const SignUpPage(),
    'verify': const VerifyAccountPage(destination: 'g•••@email.com'),
    'forgot password': const ForgotPasswordPage(),
    'profile': const ProfilePage(
      firstName: 'A',
      lastName: 'B',
      email: 'a@b.co',
    ),
    'edit profile': const EditProfilePage(
      initial: (firstName: 'A', lastName: 'B', email: 'a@b.co', phone: ''),
    ),
  };
  for (final MapEntry(key: name, value: page) in pages.entries) {
    for (final size in [const Size(320, 568), const Size(390, 844)]) {
      testWidgets('$name fits $size', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await pumpMoozo(tester, page);
        expect(tester.takeException(), isNull);
        tester.view.viewInsets = const FakeViewPadding(bottom: 300);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox()); // stop timers
      });
    }
  }
}
