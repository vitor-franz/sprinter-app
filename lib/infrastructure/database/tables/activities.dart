/// Defines the activities table: its name, columns and creation.
abstract final class ActivitiesTable {
  /// Name of the table.
  static const tableName = 'activities';

  /// UUID of the activity, created on the device.
  static const id = 'id';

  /// Type of the activity, as the name of its `ActivityType`.
  static const type = 'type';

  /// Name given by the user; null when they didn't set one.
  static const name = 'name';

  /// Distance covered, in meters.
  static const distanceMeters = 'distance_meters';

  /// When the activity started, in UTC and ISO 8601, so sorting the text sorts
  /// by date.
  static const startedAt = 'started_at';

  /// When the activity finished, in the same format as [startedAt]; null while
  /// it's in progress.
  static const finishedAt = 'finished_at';

  /// SQL that creates the table.
  static const createTable =
      '''
      CREATE TABLE $tableName (
        $id             TEXT    NOT NULL PRIMARY KEY,
        $type           TEXT    NOT NULL,
        $name           TEXT,
        $distanceMeters INTEGER NOT NULL,
        $startedAt      TEXT    NOT NULL,
        $finishedAt     TEXT
      )
      ''';
}
