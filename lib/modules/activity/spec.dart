import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/activity.dart';
import 'package:sprinter/modules/activity/error.dart';

/// Defines the contract for activity related actions.
abstract interface class ActivityUseCase {
  /// Starts a new activity with the given type.
  Future<Result<void, ActivityError>> startActivity(ActivityType type);

  /// Ends the current activity.
  Future<Result<void, ActivityError>> endActivity(NewActivity activity);

  /// Checks if the user has an current activity when he logs in the application.
  Future<Result<NewActivity?, ActivityError>> checkIfHasCurrentActivity(
    int userID,
  );
}

/// Defines the contract for activity related actions.
abstract interface class ActivityRepository {
  /// Starts a new activity with the given type.
  Future<Result<void, ActivityError>> startActivity(ActivityType type);

  /// Ends the current activity.
  Future<Result<void, ActivityError>> endActivity(NewActivity activity);

  /// Checks if the user has an current activity when he logs in the application.
  Future<Result<NewActivity?, ActivityError>> checkIfHasCurrentActivity(
    int userID,
  );
}
