import 'package:material_ui/material_ui.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Where the user starts and follows an outdoor activity. Opened over the
/// main sections, without the bottom navigation.
class NewActivityScreen extends StatelessWidget {
  /// Standard constructor.
  const NewActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.newActivityTitle)),
      body: const Placeholder(),
    );
  }
}
