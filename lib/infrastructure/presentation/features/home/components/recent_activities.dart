import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprinter/entities/activity.dart';
import 'package:sprinter/infrastructure/presentation/features/home/components/section_header.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/shared/utils/co2.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// The home's latest activities, with a link to the full history; shows a
/// short invitation while there are none.
class HomeRecentActivities extends StatelessWidget {
  /// Standard constructor.
  const HomeRecentActivities({super.key, required this.activities});

  /// The latest finished activities, newest first; null until they load.
  final List<Activity>? activities;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final activities = this.activities;

    return Column(
      crossAxisAlignment: .start,
      children: [
        HomeSectionHeader(
          title: Text(l10n.recentTitle, style: textTheme.titleLarge),
          linkLabel: l10n.recentHistory,
          onLinkPressed: () => context.go(AppRoutes.activities),
        ),

        // Until they load, only the title shows: the invitation would be wrong
        // for a user who has activities.
        if (activities != null && activities.isEmpty)
          Padding(
            padding: const .symmetric(vertical: 12),
            child: Text(
              l10n.recentEmpty,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else if (activities != null)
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

  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final numberFormat = NumberFormat('#,##0.#', locale);
    final avoidedCo2Kg = distanceToAvoidedCo2Kg(activity.distanceMeters);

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
                  activity.name ?? _typeName(l10n, activity.type),
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  '${_date(l10n, locale, activity.startedAt.toLocal())} · '
                  '${numberFormat.format(activity.distanceMeters / 1000)} km',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Text(
            avoidedCo2Kg > 0 ? '−${numberFormat.format(avoidedCo2Kg)} kg' : '—',
            style: textTheme.labelLarge?.copyWith(
              color: avoidedCo2Kg > 0
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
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

  String _typeName(AppLocalizations l10n, ActivityType type) {
    return switch (type) {
      .walking => l10n.activityWalking,
      .running => l10n.activityRunning,
      .cycling => l10n.activityCycling,
    };
  }

  /// "Today", "Yesterday", or the day and month.
  String _date(AppLocalizations l10n, String locale, DateTime date) {
    final now = DateTime.now();
    // In UTC every day has 24 hours; local days can have 23 because of
    // daylight saving time, which would make yesterday count as today.
    final today = DateTime.utc(now.year, now.month, now.day);
    final day = DateTime.utc(date.year, date.month, date.day);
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
