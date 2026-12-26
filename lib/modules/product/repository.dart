import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sprinter/build_flags.dart';
import 'package:sprinter/infrastructure/network/error_response.dart';
import 'package:sprinter/entities/product.dart';
import 'package:sprinter/modules/product/spec.dart';
import 'package:sprinter/infrastructure/storage/keys.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';

import 'package:sprinter/core/result.dart';
import 'package:sprinter/modules/product/error.dart';
import 'package:sprinter/logger.dart';

/// Creates the [ProductRepository] that calls the product API, authenticated with the token in [storage].
ProductRepository newProductRepository(AppStorage storage) {
  return _ProductRepository(storage);
}

class _ProductRepository implements ProductRepository {
  const _ProductRepository(this._storage);

  final AppStorage _storage;

  @override
  Future<Result<List<Product>, ProductError>> listPaginatedProducts(
    int cursor,
  ) async {
    final params = {"cursor": cursor.toString()};

    try {
      final url = Uri.parse(
        '${BuildFlags.baseURL}/api/product/list',
      ).replace(queryParameters: params);
      final token = await _storage.readString(StorageKeys.authToken);

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      final body = jsonDecode(response.body);

      if (response.statusCode != 200) {
        final errorResponse = ErrorResponse.fromJSON(body);

        return switch (errorResponse.code) {
          'INTERNAL_SERVER_ERROR' => Result.failure(.internalServerError),
          'BAD_REQUEST' => Result.failure(.badRequestError),
          _ => Result.failure(.internalServerError),
        };
      }

      final products = (body as List)
          .map((product) => Product.fromJSON(product as Map<String, dynamic>))
          .toList();

      return .success(products);
    } catch (e, stackTrace) {
      logger.e(
        "failed to list paginated products",
        error: e,
        stackTrace: stackTrace,
      );
      return .failure(.internalServerError);
    }
  }
}
