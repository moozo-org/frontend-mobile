import 'package:equatable/equatable.dart';

/// Base class for all domain-level failures returned by use cases
/// (via `Either<Failure, T>` from `dartz`), so the presentation layer
/// never has to catch raw exceptions.
///
/// [message] is technical detail for logs. User-facing text comes from
/// `failure.localized(context.l10n)` (see `core/l10n/failure_l10n.dart`).
abstract class Failure extends Equatable {
  final String? message;

  const Failure([this.message]);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message]);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message]);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message]);
}

class ValidationFailure extends Failure {
  const ValidationFailure([super.message]);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message]);
}
