import 'package:flutter/foundation.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/activity.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';

/// A store product the user chose as their goal, with its price in leaves.
typedef HomeStoreGoal = ({String productName, int price});

/// State of the home screen.
class HomeState with ChangeNotifier {
  List<Activity>? _recentActivities;

  // TODO: The leaves balance, the week's CO₂ and goal, and the store goal are
  //  still fixed; load them from the local database.

  /// The user's leaves balance.
  int get leavesBalance => 0;

  /// CO₂ the user avoided this week, in kilograms.
  double get avoidedCo2Kg => 0;

  /// The weekly goal of avoided CO₂, in kilograms.
  double get weeklyCo2GoalKg => 6;

  /// The store product the user is saving leaves for; null when none was
  /// chosen.
  HomeStoreGoal? get storeGoal => null;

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
}
