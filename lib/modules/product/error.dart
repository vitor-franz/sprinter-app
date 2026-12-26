import 'package:sprinter/core/app_error.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Represents product-related errors that can occur during product operations
enum ProductError implements AppError {
  /// Any failure without a more specific error
  unexpectedError('UNEXPECTED'),

  /// The request was malformed or contained invalid parameters
  badRequestError('BAD_REQUEST'),

  /// The requested product could not be found
  notFoundError('NOT_FOUND'),

  /// The product is out of stock
  outOfStockError('OUT_OF_STOCK'),

  /// The user is not authorized to perform this action
  unauthorizedError('UNAUTHORIZED');

  /// Standard constructor.
  const ProductError(this.code);

  @override
  final String code;

  @override
  String translate(AppLocalizations l10n) => switch (this) {
    .unexpectedError => l10n.unexpectedError,
    .badRequestError => l10n.badRequestError,
    .notFoundError => l10n.notFoundError,
    .outOfStockError => l10n.outOfStockError,
    .unauthorizedError => l10n.unauthorizedError,
  };
}
