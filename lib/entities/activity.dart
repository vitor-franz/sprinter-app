/// Represents the possible types of activity.
enum ActivityType {
  /// Represents an "walking" activity.
  walking,

  /// Represents an "running" activity.
  running,

  /// Represents an "cycling" activity.
  cycling,
}

/// Represents an outdoor activity made by the user.
final class Activity {
  /// Standard constructor.
  const Activity({
    required this.id,
    required this.type,
    required this.name,
    required this.distanceMeters,
    required this.startedAt,
    required this.finishedAt,
  });

  /// Unique identifier for the activity.
  final String id;

  /// Type of the activity.
  final ActivityType type;

  /// Name given by the user, null when they didn't set one.
  final String? name;

  /// Distance covered, in meters.
  final int distanceMeters;

  /// When the activity started, in UTC.
  final DateTime startedAt;

  /// When the activity finished, in UTC; null while it's in progress.
  final DateTime? finishedAt;

  /// Returns an [Activity] from the given JSON.
  factory Activity.fromJSON(Map<String, dynamic> json) {
    final finishedAt = json['finished_at'] as String?;

    return Activity(
      id: json['id'],
      type: ActivityType.values.byName(json['type']),
      name: json['name'],
      distanceMeters: json['distance_meters'],
      startedAt: DateTime.parse(json['started_at']),
      finishedAt: finishedAt == null ? null : DateTime.parse(finishedAt),
    );
  }
}
