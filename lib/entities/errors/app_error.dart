import 'package:sprinter/l10n/app_localizations.dart';

/// An error of the app, identified by a code. Each module has its own enum
/// implementing it.
abstract interface class AppError {
  /// Identifies the error, whether it came from the backend or from the app.
  String get code;

  /// Translates this error into the user-facing message for the current locale.
  String translate(AppLocalizations l10n);
}

/// Finds errors by their code.
extension AppErrorByCode<T extends AppError> on List<T> {
  /// Returns the error with the given [code], or null when there is none.
  T? byCode(String code) {
    for (final error in this) {
      if (error.code == code) {
        return error;
      }
    }

    return null;
  }
}
