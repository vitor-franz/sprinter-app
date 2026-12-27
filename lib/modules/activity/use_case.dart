import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/activity.dart';
import 'package:sprinter/modules/activity/error.dart';
import 'package:sprinter/modules/activity/spec.dart';

/// Creates the [ActivityUseCase] backed by [repository].
ActivityUseCase newActivityUseCase(ActivityRepository repository) {
  return _ActivityUseCase(repository);
}

class _ActivityUseCase implements ActivityUseCase {
  const _ActivityUseCase(this._activityRepository);

  final ActivityRepository _activityRepository;

  @override
  Future<Result<List<Activity>, ActivityError>> listRecentActivities({
    required int limit,
  }) async {
    return await _activityRepository.listRecentActivities(limit: limit);
  }

  @override
  Future<Result<int, ActivityError>> getWeekDistance() async {
    final now = DateTime.now();
    final lastSunday = DateTime(now.year, now.month, now.day - now.weekday % 7);

    return await _activityRepository.getWeekDistance(since: lastSunday);
  }
}
