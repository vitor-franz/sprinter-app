import 'package:sprinter/domain/entities/errors/app_error.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Represents authentication-related errors that can occur during user authentication flows
enum AuthenticationError implements AppError {
  /// Any failure without a more specific error, on the server or in the app
  unexpectedError('UNEXPECTED'),

  /// The request was malformed or contained invalid parameters
  badRequestError('BAD_REQUEST'),

  /// The requested resource or user account could not be found
  notFoundError('NOT_FOUND'),

  /// The provided credentials do not match the account
  invalidCredentialsError('INVALID_CREDENTIALS'),

  /// The request couldn't reach the server (no network or timeout)
  noConnectionError('NO_CONNECTION'),

  /// The provided name is too short
  nameIsTooShortError('NAME_IS_TOO_SHORT'),

  /// The provided name is too long
  nameIsTooLongError('NAME_IS_TOO_LONG'),

  /// The provided biography is too long
  biographyIsTooLongError('BIOGRAPHY_IS_TOO_LONG'),

  /// The email address provided is not in a valid format
  invalidEmailError('INVALID_EMAIL'),

  /// The password does not meet minimum security requirements
  weakPasswordError('WEAK_PASSWORD'),

  /// An account with this email address already exists
  userAlreadyExistsError('USER_ALREADY_EXISTS'),

  /// The account was created, but the session couldn't be started; the user
  /// has to log in
  accountCreatedLoginRequiredError('ACCOUNT_CREATED_LOGIN_REQUIRED');

  /// Standard constructor.
  const AuthenticationError(this.code);

  @override
  final String code;

  @override
  String translate(AppLocalizations l10n) => switch (this) {
    .unexpectedError => l10n.internalServerError,
    .badRequestError => l10n.badRequestError,
    .notFoundError => l10n.notFoundError,
    .invalidCredentialsError => l10n.invalidCredentialsError,
    .noConnectionError => l10n.noConnectionError,
    .nameIsTooShortError => l10n.nameIsTooShortError,
    .nameIsTooLongError => l10n.nameIsTooLongError,
    .biographyIsTooLongError => l10n.biographyIsTooLongError,
    .invalidEmailError => l10n.invalidEmailError,
    .weakPasswordError => l10n.weakPasswordError,
    .userAlreadyExistsError => l10n.userAlreadyExistsError,
    .accountCreatedLoginRequiredError => l10n.accountCreatedLoginRequiredError,
  };
}
