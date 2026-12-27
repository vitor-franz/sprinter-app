import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/activity.dart';
import 'package:sprinter/modules/activity/error.dart';

/// Defines the contract for activity-related business logic.
abstract interface class ActivityUseCase {
  /// Lists the latest finished activities, newest first, up to [limit].
  Future<Result<List<Activity>, ActivityError>> listRecentActivities({
    required int limit,
  });

  /// Gets the distance covered since the last Sunday (today, on a Sunday), in
  /// meters.
  Future<Result<int, ActivityError>> getWeekDistance();
}

/// Defines the contract for activity data operations.
abstract interface class ActivityRepository {
  /// Lists the latest finished activities, newest first, up to [limit].
  Future<Result<List<Activity>, ActivityError>> listRecentActivities({
    required int limit,
  });

  /// Gets the distance covered in the finished activities started from [since]
  /// on, in meters.
  Future<Result<int, ActivityError>> getWeekDistance({required DateTime since});
}
