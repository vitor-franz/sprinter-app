import 'package:flutter/foundation.dart';
import 'package:sprinter/domain/entities/entity_activity.dart';

/// A store product the user chose as their goal, with its price in leaves.
typedef HomeStoreGoal = ({String productName, int price});

/// A finished activity, as listed in the home's recent activities.
typedef HomeRecentActivity = ({
  ActivityType type,
  DateTime date,
  double distanceKm,
  double avoidedCo2Kg,
  int leaves,
});

/// State of the home screen.
class HomeState with ChangeNotifier {
  // TODO: The backend doesn't send any of these yet (leaves balance, the
  //  week's CO₂ and goal, the store goal, recent activities); load them once
  //  it does.

  /// The user's leaves balance.
  int get leavesBalance => 0;

  /// CO₂ the user avoided this week, in kilograms.
  double get avoidedCo2Kg => 0;

  /// The weekly goal of avoided CO₂, in kilograms.
  double get weeklyCo2GoalKg => 6;

  /// The store product the user is saving leaves for; null when none was
  /// chosen.
  HomeStoreGoal? get storeGoal => null;

  /// The latest finished activities, newest first.
  List<HomeRecentActivity> get recentActivities => const [];
}
