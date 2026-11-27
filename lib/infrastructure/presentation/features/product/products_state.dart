import 'package:flutter/foundation.dart';
import 'package:sprinter/domain/entities/entity_product.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';

import '../../../../domain/entities/errors/product_error.dart';

/// Represents the state for Products Screen
class ProductsState with ChangeNotifier {
  /// Standard constructor
  ProductsState();

  /// Defines the loading state of Products Screen
  var loading = false;

  /// Defines if the request returned an error
  ProductError? error;

  /// List of products
  List<Product> products = [];

  /// Get products with the current filter
  Future<void> getPaginatedProducts() async {
    loading = true;
    error = null;
    notifyListeners();

    final response = await productUseCase.getPaginatedProducts(products.length);
    switch (response) {
      case Success(:final value):
        // Each call fetches the next page, so it's appended to what's loaded.
        products = [...products, ...value];
      case Failure(error: final failure):
        error = failure;
    }

    loading = false;
    notifyListeners();
  }
}
