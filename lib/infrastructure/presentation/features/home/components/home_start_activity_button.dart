import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// The home's main action: opens the new activity screen.
class HomeStartActivityButton extends StatelessWidget {
  /// Standard constructor.
  const HomeStartActivityButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 60,
      child: FilledButton(
        onPressed: () => context.push(AppRoutes.newActivity),
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: const StadiumBorder(),
          elevation: 0,
          textStyle: const TextStyle(fontSize: 17, fontWeight: .w600),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: colorScheme.onPrimary,
                shape: .circle,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                size: 22,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Text(l10n.startActivity),
          ],
        ),
      ),
    );
  }
}
