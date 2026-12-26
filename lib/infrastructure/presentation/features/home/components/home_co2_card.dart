import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_contour_lines.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Average CO₂ a gasoline passenger car emits per kilometer, used to show the
/// avoided CO₂ as car kilometers.
const _carCo2KgPerKm = 0.12;

/// Card with the CO₂ the user avoided this week, what it means in car
/// kilometers, and a ring with the progress towards the weekly goal.
class HomeCo2Card extends StatelessWidget {
  /// Standard constructor.
  const HomeCo2Card({super.key, required this.avoidedKg, required this.goalKg});

  /// CO₂ avoided this week, in kilograms.
  final double avoidedKg;

  /// The weekly goal of avoided CO₂, in kilograms.
  final double goalKg;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final kgFormat = NumberFormat('#,##0.#', locale);
    final kmFormat = NumberFormat('#,##0', locale);
    final textColor = colorScheme.onPrimary;

    return Container(
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: .circular(24),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -60,
            right: -150,
            child: DefaultContourLines(
              lineColor: textColor,
              intensity: 0.6,
              size: const Size(360, 282),
            ),
          ),
          Padding(
            padding: const .all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        l10n.co2CardTitle.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: .w600,
                          letterSpacing: 1.4,
                          color: textColor.withValues(alpha: 0.75),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text.rich(
                        TextSpan(
                          text: kgFormat.format(avoidedKg),
                          children: const [
                            TextSpan(
                              text: ' kg',
                              style: TextStyle(fontSize: 22),
                            ),
                          ],
                        ),
                        style: TextStyle(
                          fontFamily: headingFontFamily,
                          fontSize: 48,
                          height: 1,
                          color: textColor,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        l10n.co2CarDistance(
                          kmFormat.format(avoidedKg / _carCo2KgPerKm),
                        ),
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: textColor.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 18),

                _GoalRing(
                  progress: goalKg <= 0 ? 0 : avoidedKg / goalKg,
                  goalLabel: l10n.co2Goal(kgFormat.format(goalKg)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalRing extends StatelessWidget {
  const _GoalRing({required this.progress, required this.goalLabel});

  /// Share of the goal reached; values over 1 fill the ring.
  final double progress;

  /// The goal, shown under the percentage.
  final String goalLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final percent = (progress * 100).round();
    final textColor = colorScheme.onPrimary;

    return Semantics(
      label: l10n.co2GoalProgress(percent),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: 104,
        child: CustomPaint(
          painter: _GoalRingPainter(
            progress: progress.clamp(0, 1),
            trackColor: textColor.withValues(alpha: 0.18),
            progressColor: colorScheme.tertiaryFixedDim,
          ),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text(
                '$percent%',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: .w600,
                  color: textColor,
                ),
              ),
              Text(
                goalLabel,
                style: TextStyle(
                  fontSize: 11,
                  color: textColor.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoalRingPainter extends CustomPainter {
  const _GoalRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
  });

  final double progress;
  final Color trackColor;
  final Color progressColor;

  static const _strokeWidth = 8.0;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(_strokeWidth / 2);
    final paint = Paint()
      ..style = .stroke
      ..strokeWidth = _strokeWidth;

    canvas.drawArc(rect, 0, math.pi * 2, false, paint..color = trackColor);

    if (progress > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        math.pi * 2 * progress,
        false,
        paint
          ..color = progressColor
          ..strokeCap = .round,
      );
    }
  }

  @override
  bool shouldRepaint(_GoalRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor;
  }
}
