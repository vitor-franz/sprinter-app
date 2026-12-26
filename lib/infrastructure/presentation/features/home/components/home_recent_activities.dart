import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprinter/domain/entities/entity_activity.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/home_section_header.dart';
import 'package:sprinter/infrastructure/presentation/features/home/home_state.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// The home's latest activities, with a link to the full history; shows a
/// short invitation while there are none.
class HomeRecentActivities extends StatelessWidget {
  /// Standard constructor.
  const HomeRecentActivities({super.key, required this.activities});

  /// The latest finished activities, newest first.
  final List<HomeRecentActivity> activities;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: .start,
      children: [
        HomeSectionHeader(
          title: Text(
            l10n.recentTitle,
            style: TextStyle(
              fontFamily: headingFontFamily,
              fontSize: 20,
              fontWeight: .w600,
              color: colorScheme.onSurface,
            ),
          ),
          linkLabel: l10n.recentHistory,
          onLinkPressed: () => context.go(AppRoutes.activities),
        ),

        if (activities.isEmpty)
          Padding(
            padding: const .symmetric(vertical: 12),
            child: Text(
              l10n.recentEmpty,
              style: TextStyle(
                fontSize: 14,
                height: 1.45,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          for (final (index, activity) in activities.indexed) ...[
            if (index > 0)
              Divider(height: 1, color: colorScheme.outlineVariant),
            _RecentActivityTile(activity: activity),
          ],
      ],
    );
  }
}

class _RecentActivityTile extends StatelessWidget {
  const _RecentActivityTile({required this.activity});

  final HomeRecentActivity activity;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final numberFormat = NumberFormat('#,##0.#', locale);

    return Padding(
      padding: const .symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: colorScheme.secondary,
              borderRadius: .circular(14),
            ),
            child: Icon(
              _icon(activity.type),
              size: 22,
              color: colorScheme.onSecondary,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  _name(l10n, activity.type),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: .w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${_date(l10n, locale, activity.date)} · '
                  '${numberFormat.format(activity.distanceKm)} km',
                  style: TextStyle(
                    fontSize: 13,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Column(
            crossAxisAlignment: .end,
            children: [
              Text(
                activity.avoidedCo2Kg > 0
                    ? '−${numberFormat.format(activity.avoidedCo2Kg)} kg'
                    : '—',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: .w600,
                  color: activity.avoidedCo2Kg > 0
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '+${l10n.leavesBalance(activity.leaves)}',
                style: TextStyle(
                  fontSize: 12,
                  color: colorScheme.onTertiaryContainer,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _icon(ActivityType type) {
    return switch (type) {
      .walking => Icons.directions_walk_rounded,
      .running => Icons.directions_run_rounded,
      .cycling => Icons.directions_bike_rounded,
    };
  }

  String _name(AppLocalizations l10n, ActivityType type) {
    return switch (type) {
      .walking => l10n.activityWalking,
      .running => l10n.activityRunning,
      .cycling => l10n.activityCycling,
    };
  }

  /// "Today", "Yesterday", or the day and month.
  String _date(AppLocalizations l10n, String locale, DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(date.year, date.month, date.day);
    final daysAgo = today.difference(day).inDays;

    if (daysAgo == 0) {
      return l10n.today;
    }
    if (daysAgo == 1) {
      return l10n.yesterday;
    }
    return DateFormat.MMMd(locale).format(date);
  }
}
