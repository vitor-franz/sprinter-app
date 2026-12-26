import 'package:material_ui/material_ui.dart';

/// A home section's title with a link on the right (e.g. "Recent · History").
class HomeSectionHeader extends StatelessWidget {
  /// Standard constructor.
  const HomeSectionHeader({
    super.key,
    required this.title,
    required this.linkLabel,
    required this.onLinkPressed,
  });

  /// The section's title, already styled.
  final Widget title;

  /// Text of the link.
  final String linkLabel;

  /// Called when the link is tapped.
  final VoidCallback onLinkPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: .center,
      children: [
        Expanded(child: title),
        TextButton(
          onPressed: onLinkPressed,
          style: TextButton.styleFrom(
            foregroundColor: colorScheme.primary,
            padding: const .symmetric(horizontal: 8),
            minimumSize: const Size(48, 40),
            textStyle: textTheme.bodySmall?.copyWith(fontWeight: .w600),
          ),
          child: Text(linkLabel),
        ),
      ],
    );
  }
}
