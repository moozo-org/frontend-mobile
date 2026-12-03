import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moozo/core/l10n/l10n.dart';
import 'package:moozo/core/utils/validators.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('fr'));

  test('email', () {
    expect(Validators.email(l10n, ''), l10n.validationRequired);
    expect(Validators.email(l10n, 'jane'), l10n.validationEmail);
    expect(Validators.email(l10n, 'jane@x'), l10n.validationEmail);
    expect(Validators.email(l10n, ' jane@x.com '), isNull);
  });

  test('new password follows the design rule and the API byte limit', () {
    expect(Validators.newPassword(l10n, ''), l10n.validationRequired);
    for (final bad in [
      'Short1',
      'nouppercase1',
      'NoDigitHere',
      'A1${'é' * 36}',
    ]) {
      expect(
        Validators.newPassword(l10n, bad),
        l10n.validationPassword,
        reason: bad,
      );
    }
    expect(Validators.newPassword(l10n, 'Password1'), isNull);
    expect(Validators.newPassword(l10n, 'A1${'a' * 70}'), isNull);
  });
}
