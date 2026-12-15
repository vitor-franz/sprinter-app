import 'package:material_ui/material_ui.dart';

/// Full-width button with the app's default style.
class DefaultButton extends StatelessWidget {
  /// Standard constructor.
  const DefaultButton({
    super.key,
    required this.callback,
    required this.text,
    this.icon,
    this.loading = false,
    this.enabled = true,
  });

  /// Called when the button is pressed.
  final VoidCallback callback;

  /// Label of the button.
  final String text;

  /// Optional icon shown after [text] (e.g. an arrow for "continue" actions).
  final IconData? icon;

  /// When true, the button is disabled and shows a spinner instead of [text].
  final bool loading;

  /// When false, the button is disabled and shown dimmed.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: loading || !enabled ? null : callback,
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: loading
              ? colorScheme.primary
              : colorScheme.primary.withValues(alpha: 0.4),
          disabledForegroundColor: loading
              ? colorScheme.onPrimary
              : colorScheme.onPrimary.withValues(alpha: 0.7),
          shape: const StadiumBorder(),
          elevation: 0,
        ),
        child: loading
            ? SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colorScheme.onPrimary,
                ),
              )
            : Row(
                mainAxisSize: .min,
                children: [
                  Text(
                    text,
                    style: const TextStyle(fontSize: 16, fontWeight: .w600),
                  ),
                  if (icon != null) ...[
                    const SizedBox(width: 10),
                    Icon(icon, size: 20),
                  ],
                ],
              ),
      ),
    );
  }
}
