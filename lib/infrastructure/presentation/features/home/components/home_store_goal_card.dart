import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/home_section_header.dart';
import 'package:sprinter/infrastructure/presentation/features/home/home_state.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Card with the store product the user is saving leaves for and how many are
/// left; without a goal, invites the user to pick one in the store.
class HomeStoreGoalCard extends StatelessWidget {
  /// Standard constructor.
  const HomeStoreGoalCard({
    super.key,
    required this.goal,
    required this.leavesBalance,
  });

  /// The chosen product; null when the user has no goal yet.
  final HomeStoreGoal? goal;

  /// The user's leaves balance.
  final int leavesBalance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final goal = this.goal;

    return Container(
      padding: const .fromLTRB(16, 6, 8, 16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: .circular(20),
        border: .all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          HomeSectionHeader(
            title: Text(
              l10n.storeGoalLabel.toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: .w600,
                letterSpacing: 1.4,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            linkLabel: l10n.storeGoalSeeStore,
            onLinkPressed: () => context.go(AppRoutes.products),
          ),

          Padding(
            padding: const .only(right: 8),
            child: goal == null
                ? _EmptyGoal(l10n: l10n)
                : _GoalProgress(goal: goal, leavesBalance: leavesBalance),
          ),
        ],
      ),
    );
  }
}

class _EmptyGoal extends StatelessWidget {
  const _EmptyGoal({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          l10n.storeGoalEmptyTitle,
          style: TextStyle(
            fontFamily: headingFontFamily,
            fontSize: 19,
            fontWeight: .w600,
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.storeGoalEmptyBody,
          style: TextStyle(
            fontSize: 13,
            height: 1.45,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _GoalProgress extends StatelessWidget {
  const _GoalProgress({required this.goal, required this.leavesBalance});

  final HomeStoreGoal goal;
  final int leavesBalance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final remaining = goal.price - leavesBalance;
    final progress = goal.price <= 0 ? 1.0 : leavesBalance / goal.price;

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          goal.productName,
          maxLines: 1,
          overflow: .ellipsis,
          style: TextStyle(
            fontFamily: headingFontFamily,
            fontSize: 19,
            fontWeight: .w600,
            color: colorScheme.onSurface,
          ),
        ),

        const SizedBox(height: 12),

        ClipRRect(
          borderRadius: .circular(4),
          child: LinearProgressIndicator(
            value: progress.clamp(0, 1),
            minHeight: 8,
            color: colorScheme.tertiary,
            backgroundColor: colorScheme.outlineVariant,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          remaining <= 0
              ? l10n.storeGoalReached
              : l10n.storeGoalRemaining(
                  l10n.leavesBalance(remaining),
                  NumberFormat.decimalPattern(locale).format(goal.price),
                ),
          style: TextStyle(fontSize: 13, color: colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
