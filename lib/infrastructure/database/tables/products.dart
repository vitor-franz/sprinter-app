/// Defines the products table: its name, columns and creation.
abstract final class ProductsTable {
  /// Name of the table.
  static const tableName = 'products';

  /// Unique identifier of the product.
  static const id = 'id';

  /// Name of the product.
  static const name = 'name';

  /// Description of the product.
  static const description = 'description';

  /// Image of the product; null when it has none.
  static const imageURL = 'image_url';

  /// Price of the product, in leaves.
  static const price = 'price';

  /// Stock of the product.
  static const stock = 'stock';

  /// Whether the product is the user's goal, as 0 or 1; only one is at a time.
  static const isGoal = 'is_goal';

  /// SQL that creates the table.
  static const createTable =
      '''
      CREATE TABLE $tableName (
        $id          TEXT    NOT NULL PRIMARY KEY,
        $name        TEXT    NOT NULL,
        $description TEXT    NOT NULL,
        $imageURL    TEXT,
        $price       INTEGER NOT NULL,
        $stock       INTEGER NOT NULL,
        $isGoal      INTEGER NOT NULL DEFAULT 0
      )
      ''';
}
