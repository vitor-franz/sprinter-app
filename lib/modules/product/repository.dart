import 'package:sprinter/core/logger.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/product.dart';
import 'package:sprinter/infrastructure/database/database.dart';
import 'package:sprinter/infrastructure/database/tables/products.dart';
import 'package:sprinter/modules/product/error.dart';
import 'package:sprinter/modules/product/spec.dart';

/// Creates the [ProductRepository] that keeps the products in [database].
ProductRepository newProductRepository(AppDatabase database) {
  return _ProductRepository(database);
}

class _ProductRepository implements ProductRepository {
  const _ProductRepository(this._database);

  final AppDatabase _database;

  @override
  Future<Result<ProductGoal?, ProductError>> getProductGoal() async {
    try {
      final db = await _database.db;

      final rows = await db.query(
        ProductsTable.tableName,
        columns: [ProductsTable.name, ProductsTable.price],
        where: '${ProductsTable.isGoal} = 1',
        limit: 1,
      );
      if (rows.isEmpty) {
        return .success(null);
      }

      return .success(ProductGoal.fromJSON(rows.first));
    } catch (e, stackTrace) {
      logger.e('failed to get product goal', error: e, stackTrace: stackTrace);
      return .failure(.unexpectedError);
    }
  }
}
