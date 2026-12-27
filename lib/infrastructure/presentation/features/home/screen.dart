import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/co2_card.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/header.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/recent_activities.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/start_activity_button.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/store_goal_card.dart';

import 'state.dart';

/// The home screen, shown after the user is authenticated.
class HomeScreen extends StatelessWidget {
  /// Standard constructor.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeState()
        ..loadWeekDistance()
        ..loadRecentActivities()
        ..loadStoreGoal(),
      child: const _HomeScreen(),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeState>();

    // The bottom navigation already keeps clear of the system bar.
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const .fromLTRB(20, 16, 20, 24),
        children: [
          const HomeHeader(),

          const SizedBox(height: 16),

          HomeCo2Card(
            avoidedKg: state.avoidedCo2Kg,
            goalKg: state.weeklyCo2GoalKg,
          ),

          const SizedBox(height: 16),

          const HomeStartActivityButton(),

          const SizedBox(height: 16),

          HomeStoreGoalCard(
            goal: state.storeGoal,
            leavesBalance: state.leavesBalance,
          ),

          const SizedBox(height: 16),

          HomeRecentActivities(activities: state.recentActivities),
        ],
      ),
    );
  }
}
