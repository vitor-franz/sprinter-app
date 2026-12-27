import 'package:sprinter/core/app_error.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Represents activity-related errors that can occur during user activity flows
enum ActivityError implements AppError {
  /// Any failure without a more specific error
  unexpectedError('UNEXPECTED');

  /// Standard constructor.
  const ActivityError(this.code);

  @override
  final String code;

  @override
  String translate(AppLocalizations l10n) => switch (this) {
    .unexpectedError => l10n.unexpectedError,
  };
}
