import 'package:sprinter/core/app_error.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Represents user-related errors that can occur during user flows
enum UserError implements AppError {
  /// Any failure without a more specific error
  unexpectedError('UNEXPECTED'),

  /// The requested resource or user information could not be found
  notFoundError('NOT_FOUND');

  /// Standard constructor.
  const UserError(this.code);

  @override
  final String code;

  @override
  String translate(AppLocalizations l10n) => switch (this) {
    .unexpectedError => l10n.unexpectedError,
    .notFoundError => l10n.notFoundError,
  };
}
