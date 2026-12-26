import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprinter/infrastructure/presentation/shared/layout/navigation_bar.dart';

/// Frame of the app's main sections: shows the current section with the
/// bottom navigation under it. Each section keeps its state when the user
/// switches to another one.
class AppShell extends StatelessWidget {
  /// Standard constructor.
  const AppShell({super.key, required this.navigationShell});

  /// The sections' navigators, from the router.
  final StatefulNavigationShell navigationShell;

  void _select(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: ShellNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onSelected: _select,
      ),
    );
  }
}
