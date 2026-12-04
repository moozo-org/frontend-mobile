import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:moozo/core/errors/failures.dart';
import 'package:moozo/core/l10n/failure_l10n.dart';
import 'package:moozo/core/l10n/l10n.dart';
import 'package:moozo/core/utils/app_formatters.dart';
import 'package:moozo/main.dart';

Set<String> _keys(String code) {
  final arb = jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync());
  return (arb as Map<String, dynamic>).keys
      .where((k) => !k.startsWith('@'))
      .toSet();
}

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;

  final codes = AppLocalizations.supportedLocales.map((l) => l.languageCode);

  test('every language has exactly the reference keys', () {
    for (final code in codes) {
      expect(_keys(code), _keys('fr'), reason: 'app_$code.arb');
    }
  });

  test('every language is declared to iOS and Android', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    final android = File(
      'android/app/src/main/res/xml/locales_config.xml',
    ).readAsStringSync();
    for (final code in codes) {
      expect(plist, contains('<string>$code</string>'));
      expect(android, contains('android:name="$code"'));
    }
  });

  for (final (device, title) in [
    (const Locale('fr', 'FR'), "Réinvente l'organisation d'événements."),
    (const Locale('en', 'US'), 'Event planning, reinvented.'),
    (const Locale('de', 'DE'), "Réinvente l'organisation d'événements."),
  ]) {
    testWidgets('app follows device language $device', (tester) async {
      tester.platformDispatcher.localesTestValue = [device];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await tester.pumpWidget(const MoozoApp());
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
    });
  }

  test('failures are translated', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final fr = lookupAppLocalizations(const Locale('fr'));
    expect(const NetworkFailure().localized(en), 'No internet connection.');
    expect(const NetworkFailure().localized(fr), 'Pas de connexion internet.');
  });

  test('dates follow the language', () async {
    await initializeDateFormatting();
    final date = DateTime(2025, 6, 14);
    expect(const AppFormatters('fr').fullDate(date), '14 juin 2025');
    expect(const AppFormatters('fr').shortDate(date), '14/06/2025');
    expect(const AppFormatters('en').fullDate(date), 'June 14, 2025');
  });
}
