import '../l10n/l10n.dart';

/// Form validators returning a translated error, or null when valid.
abstract final class Validators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? required(AppLocalizations l10n, String? v) =>
      (v == null || v.trim().isEmpty) ? l10n.validationRequired : null;

  static String? email(AppLocalizations l10n, String? v) {
    if (required(l10n, v) case final e?) return e;
    return _email.hasMatch(v!.trim()) ? null : l10n.validationEmail;
  }

  /// Design rule: 8+ characters, 1 uppercase, 1 digit. Max 72 bytes (bcrypt
  /// limit on the API).
  static String? newPassword(AppLocalizations l10n, String? v) {
    if (v == null || v.isEmpty) return l10n.validationRequired;
    final ok =
        v.length >= 8 &&
        RegExp(r'[A-Z]').hasMatch(v) &&
        RegExp(r'\d').hasMatch(v) &&
        _utf8Length(v) <= 72;
    return ok ? null : l10n.validationPassword;
  }

  static int _utf8Length(String s) => s.runes.fold(
    0,
    (n, r) =>
        n +
        (r < 0x80
            ? 1
            : r < 0x800
            ? 2
            : r < 0x10000
            ? 3
            : 4),
  );

  const Validators._();
}
