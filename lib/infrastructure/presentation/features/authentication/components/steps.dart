import 'package:material_ui/material_ui.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// The three steps of the app (move, collect, redeem), shown as numbered
/// cards on the register screen.
class AuthenticationSteps extends StatelessWidget {
  /// Standard constructor.
  const AuthenticationSteps({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Expanded(
          child: _Step(number: '01', label: l10n!.stepMove),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _Step(number: '02', label: l10n.stepCollect),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _Step(number: '03', label: l10n.stepRedeem),
        ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.label});

  final String number;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const .symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            number,
            style: TextStyle(
              fontFamily: headingFontFamily,
              fontSize: 13,
              color: colorScheme.tertiary,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            maxLines: 1,
            overflow: .ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: .w600,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
