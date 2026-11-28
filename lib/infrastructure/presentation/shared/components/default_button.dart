// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Full-width button with the app's default style.
class DefaultButton extends StatelessWidget {
  /// Standard constructor.
  const DefaultButton({
    super.key,
    required this.callback,
    required this.text,
    this.loading = false,
    this.enabled = true,
  });

  /// Called when the button is pressed.
  final VoidCallback callback;

  /// Label of the button.
  final String text;

  /// When true, the button is disabled and shows a spinner instead of [text].
  final bool loading;

  /// When false, the button is disabled and shown dimmed.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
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
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: loading
            ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: colorScheme.onPrimary,
                ),
              )
            : Text(
                text,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
      ),
    );
  }
}
