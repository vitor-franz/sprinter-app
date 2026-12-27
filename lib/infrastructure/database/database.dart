import 'package:sprinter/infrastructure/database/tables/activities.dart';
import 'package:sprinter/infrastructure/database/tables/products.dart';
import 'package:sqflite/sqflite.dart';

/// The app's local database, passed to the repositories that need it.
final class AppDatabase {
  /// The open database; null until the first use.
  Database? _db;

  /// The open database; opens it on the first use.
  Future<Database> get db async {
    return _db ??= await _init();
  }

  /// Opens the database file, creating its tables on the first launch.
  Future<Database> _init() async {
    return await openDatabase(
      'sprinter.db',
      version: 1,
      onCreate: (db, _) async {
        await db.execute(ActivitiesTable.createTable);
        await db.execute(ProductsTable.createTable);
      },
    );
  }
}
