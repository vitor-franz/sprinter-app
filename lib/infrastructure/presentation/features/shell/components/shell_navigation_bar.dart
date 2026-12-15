import 'package:material_ui/material_ui.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Bottom navigation between the app's main sections: home, activities,
/// store and profile, in this order.
class ShellNavigationBar extends StatelessWidget {
  /// Standard constructor.
  const ShellNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  /// Index of the section being shown.
  final int currentIndex;

  /// Called with the index of the section the user tapped.
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onSelected,
        height: 64,
        elevation: 0,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        labelBehavior: .alwaysShow,
        labelTextStyle: .resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              fontSize: 11,
              fontWeight: .w600,
              color: colorScheme.primary,
            );
          }
          return TextStyle(
            fontSize: 11,
            fontWeight: .w500,
            color: colorScheme.onSurfaceVariant,
          );
        }),
        destinations: [
          _destination(
            context,
            icon: Icons.home_outlined,
            selectedIcon: Icons.home_rounded,
            label: l10n.navHome,
          ),
          _destination(
            context,
            icon: Icons.show_chart_rounded,
            selectedIcon: Icons.show_chart_rounded,
            label: l10n.navActivities,
          ),
          _destination(
            context,
            icon: Icons.storefront_outlined,
            selectedIcon: Icons.storefront_rounded,
            label: l10n.navStore,
          ),
          _destination(
            context,
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }

  Widget _destination(
    BuildContext context, {
    required IconData icon,
    required IconData selectedIcon,
    required String label,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return NavigationDestination(
      icon: Icon(icon, size: 22, color: colorScheme.onSurfaceVariant),
      selectedIcon: Icon(selectedIcon, size: 22, color: colorScheme.primary),
      label: label,
    );
  }
}
