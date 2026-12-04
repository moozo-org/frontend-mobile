# Textes et langues

Système officiel de Flutter (`gen-l10n`) : fichiers ARB, format ICU.

- `app_fr.arb` : référence (textes + descriptions pour les traducteurs)
- `app_en.arb` : anglais
- `generated/` : code généré, ignoré par Git, ne pas modifier

## Ajouter un texte

1. Ajouter la clé et sa `@clé` (description obligatoire) dans `app_fr.arb`, puis la traduction dans les autres fichiers.
2. `flutter gen-l10n` (aussi lancé par `flutter pub get` et `flutter run`).
3. Dans un widget : `context.l10n.loginTitle`.

Nom des clés : `<écran><Élément>` (`loginTitle`). Textes partagés : `common…`, `field…`, `error…`, `tab…`.

Ne jamais concaténer des morceaux de phrase, utiliser un paramètre. Pour les pluriels :

    "guestCount": "{count, plural, =0{Aucun invité} one{{count} invité} other{{count} invités}}"

Dates et montants : `AppFormatters.of(context)`. Erreurs : `failure.localized(context.l10n)`.

## Ajouter une langue

1. Créer `app_<code>.arb`.
2. Ajouter le code dans `l10n.yaml`, `ios/Runner/Info.plist` (`CFBundleLocalizations`) et `android/app/src/main/res/xml/locales_config.xml`.

`test/l10n_test.dart` échoue s'il manque une traduction ou une déclaration de langue.
