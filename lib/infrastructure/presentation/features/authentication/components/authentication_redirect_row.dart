// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sprinter/l10n/app_localizations.dart';

/// Row with a question and a link to switch between login and register.
class AuthenticationRedirectRow extends StatelessWidget {
  /// Standard constructor.
  const AuthenticationRedirectRow({
    super.key,
    required this.redirectToRegister,
    required this.callback,
    this.enabled = true,
  });

  /// When true, the row links to register; otherwise to login.
  final bool redirectToRegister;

  /// Called when the link is tapped.
  final VoidCallback callback;

  /// When false, the link can't be tapped (e.g. while a request is running).
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          redirectToRegister ? l10n!.noAccountQuestion : l10n!.hasAccountQuestion,
          style: TextStyle(
            fontSize: 14,
            color: colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        TextButton(
          onPressed: enabled ? callback : null,
          style: TextButton.styleFrom(
            foregroundColor: colorScheme.primary,
            padding: const EdgeInsets.only(left: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            redirectToRegister ? l10n.signUp : l10n.signIn,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
