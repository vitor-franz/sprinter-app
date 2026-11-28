import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'home_state.dart';

/// The home screen, shown after the user is authenticated.
class HomeScreen extends StatelessWidget {
  /// Standard constructor.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeState(),
      child: const _HomeScreenContent(),
    );
  }
}

class _HomeScreenContent extends StatelessWidget {
  const _HomeScreenContent();

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
