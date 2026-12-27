import 'package:sprinter/core/logger.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/activity.dart';
import 'package:sprinter/infrastructure/database/database.dart';
import 'package:sprinter/infrastructure/database/tables/activities.dart';
import 'package:sprinter/modules/activity/error.dart';
import 'package:sprinter/modules/activity/spec.dart';

/// Creates the [ActivityRepository] that keeps the activities in [database].
ActivityRepository newActivityRepository(AppDatabase database) {
  return _ActivityRepository(database);
}

class _ActivityRepository implements ActivityRepository {
  const _ActivityRepository(this._database);

  final AppDatabase _database;

  @override
  Future<Result<List<Activity>, ActivityError>> listRecentActivities({
    required int limit,
  }) async {
    try {
      final db = await _database.db;

      final rows = await db.query(
        ActivitiesTable.tableName,
        where: '${ActivitiesTable.finishedAt} IS NOT NULL',
        orderBy: '${ActivitiesTable.finishedAt} DESC',
        limit: limit,
      );

      return .success(rows.map(Activity.fromJSON).toList());
    } catch (e, stackTrace) {
      logger.e(
        'failed to list recent activities',
        error: e,
        stackTrace: stackTrace,
      );
      return .failure(.unexpectedError);
    }
  }

  @override
  Future<Result<int, ActivityError>> getWeekDistance({
    required DateTime since,
  }) async {
    try {
      final db = await _database.db;

      final rows = await db.query(
        ActivitiesTable.tableName,
        columns: [
          'COALESCE(SUM(${ActivitiesTable.distanceMeters}), 0) AS distance',
        ],
        where:
            '${ActivitiesTable.finishedAt} IS NOT NULL '
            'AND ${ActivitiesTable.startedAt} >= ?',
        whereArgs: [since.toUtc().toIso8601String()],
      );

      return .success(rows.first['distance'] as int);
    } catch (e, stackTrace) {
      logger.e('failed to get week distance', error: e, stackTrace: stackTrace);
      return .failure(.unexpectedError);
    }
  }
}
