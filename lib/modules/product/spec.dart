import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/product.dart';
import 'package:sprinter/modules/product/error.dart';

/// Defines the contract for product-related business logic
abstract interface class ProductUseCase {
  /// Get a list of products with optional filtering and pagination
  Future<Result<List<Product>, ProductError>> getPaginatedProducts(int cursor);
}

/// Contract for product related actions
abstract interface class ProductRepository {
  /// Get a list of products from the data source
  Future<Result<List<Product>, ProductError>> listPaginatedProducts(int cursor);
}
