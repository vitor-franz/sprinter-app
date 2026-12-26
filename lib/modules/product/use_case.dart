import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/product.dart';
import 'package:sprinter/modules/product/error.dart';
import 'package:sprinter/modules/product/spec.dart';

/// Creates the [ProductUseCase] backed by [productRepository].
ProductUseCase newProductUseCase(ProductRepository productRepository) {
  return _ProductUseCase(productRepository);
}

class _ProductUseCase implements ProductUseCase {
  const _ProductUseCase(this._productRepository);

  final ProductRepository _productRepository;

  @override
  Future<Result<List<Product>, ProductError>> getPaginatedProducts(
    int cursor,
  ) async {
    return await _productRepository.listPaginatedProducts(cursor);
  }
}
