import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/infrastructure/presentation/app_state.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/layout.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/redirect_row.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_button.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_error_modal.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_text_field.dart';
import 'package:sprinter/l10n/app_localizations.dart';

import 'state.dart';

/// Screen where the user logs in with email and password.
class LoginScreen extends StatelessWidget {
  /// Standard constructor.
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginState(),
      child: const _LoginScreen(),
    );
  }
}

class _LoginScreen extends StatelessWidget {
  const _LoginScreen();

  /// Shared by the Log In button and the keyboard's Done key.
  Future<void> _submit(
    BuildContext context,
    LoginState state,
    AppLocalizations l10n,
  ) async {
    if (state.loading || !state.canSubmit) {
      return;
    }

    final result = await state.attemptLogin(
      onSuccess: context.read<AppState>().loadUser,
    );

    if (!context.mounted) {
      return;
    }

    if (result case Failure(:final error)) {
      showErrorModal(context, message: error.translate(l10n));
      return;
    }

    TextInput.finishAutofillContext();
    context.go(AppRoutes.home);
  }

  Future<void> _openRegister(BuildContext context, LoginState state) async {
    final email = await context.push<String>(AppRoutes.register);
    if (email == null || !context.mounted) {
      return;
    }

    state.fillRegisteredEmail(email);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Consumer<LoginState>(
      builder: (context, state, _) {
        return AuthenticationLayout(
          title: l10n.loginTitle,
          subtitle: l10n.loginSubtitle,
          form: Column(
            children: [
              AutofillGroup(
                child: Column(
                  children: [
                    DefaultTextField(
                      controller: state.emailController,
                      focusNode: state.emailNode,
                      textInputAction: .next,
                      label: l10n.email,
                      hint: l10n.emailHint,
                      autofillHints: const [AutofillHints.email],
                    ),

                    const SizedBox(height: 28),

                    DefaultTextField(
                      controller: state.passwordController,
                      focusNode: state.passwordNode,
                      textInputAction: .done,
                      label: l10n.password,
                      hint: l10n.loginPasswordHint,
                      isPassword: true,
                      autofillHints: const [AutofillHints.password],
                      onSubmitted: (_) => _submit(context, state, l10n),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              DefaultButton(
                loading: state.loading,
                enabled: state.canSubmit,
                callback: () => _submit(context, state, l10n),
                text: l10n.loginAction,
              ),

              const SizedBox(height: 22),

              const _RewardsHint(),
            ],
          ),
          footer: AuthenticationRedirectRow(
            redirectToRegister: true,
            enabled: !state.loading,
            callback: () => _openRegister(context, state),
          ),
        );
      },
    );
  }
}

/// Reminds the user that outdoor activity turns into rewards.
class _RewardsHint extends StatelessWidget {
  const _RewardsHint();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Icon(Icons.eco_outlined, size: 18, color: colorScheme.tertiary),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            l10n.loginRewardsHint,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
