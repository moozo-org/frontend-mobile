import '../errors/failures.dart';
import 'l10n.dart';

/// Turns a domain [Failure] into a text for the user. The domain layer stays
/// free of UI copy: [Failure.message] is for logs only.
extension FailureL10n on Failure {
  String localized(AppLocalizations l10n) => switch (this) {
    ServerFailure() => l10n.errorServer,
    NetworkFailure() => l10n.errorNetwork,
    CacheFailure() => l10n.errorCache,
    ValidationFailure() => l10n.errorValidation,
    _ => l10n.errorUnexpected,
  };
}
