import 'package:flutter/foundation.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/activity.dart';
import 'package:sprinter/entities/product.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';
import 'package:sprinter/infrastructure/presentation/shared/utils/co2.dart';

/// State of the home screen.
class HomeState with ChangeNotifier {
  List<Activity>? _recentActivities;
  ProductGoal? _storeGoal;
  int _weekDistance = 0;

  // TODO: The leaves balance and the weekly CO₂ goal are still fixed; load them
  //  from the local database.

  /// The user's leaves balance.
  int get leavesBalance => 0;

  /// CO₂ the user avoided this week, in kilograms.
  double get avoidedCo2Kg => distanceToAvoidedCo2Kg(_weekDistance);

  /// The weekly goal of avoided CO₂, in kilograms.
  double get weeklyCo2GoalKg => 6;

  /// The store product the user is saving leaves for; null when none was
  /// chosen.
  ProductGoal? get storeGoal => _storeGoal;

  /// The latest finished activities, newest first; null until they load.
  List<Activity>? get recentActivities => _recentActivities;

  /// Loads the latest activities; a failure leaves the list as is.
  Future<void> loadRecentActivities() async {
    final result = await activityUseCase.listRecentActivities(limit: 3);

    if (result case Success(:final value)) {
      _recentActivities = value;
      notifyListeners();
    }
  }

  /// Loads the week's distance; a failure leaves it as is.
  Future<void> loadWeekDistance() async {
    final result = await activityUseCase.getWeekDistance();

    if (result case Success(:final value)) {
      _weekDistance = value;
      notifyListeners();
    }
  }

  /// Loads the store goal; a failure leaves it as is.
  Future<void> loadStoreGoal() async {
    final result = await productUseCase.getProductGoal();

    if (result case Success(:final value)) {
      _storeGoal = value;
      notifyListeners();
    }
  }
}
