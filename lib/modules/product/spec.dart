import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/product.dart';
import 'package:sprinter/modules/product/error.dart';

/// Defines the contract for product-related business logic
abstract interface class ProductUseCase {
  /// Gets the product the user chose as their goal; null when there is none.
  Future<Result<ProductGoal?, ProductError>> getProductGoal();
}

/// Contract for product related actions
abstract interface class ProductRepository {
  /// Gets the product the user chose as their goal; null when there is none.
  Future<Result<ProductGoal?, ProductError>> getProductGoal();
}
