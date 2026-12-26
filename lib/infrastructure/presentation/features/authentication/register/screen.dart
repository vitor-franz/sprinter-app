import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/infrastructure/presentation/app_state.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/layout.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/redirect_row.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/steps.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/register/state.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_button.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_error_modal.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_text_field.dart';
import 'package:sprinter/l10n/app_localizations.dart';
import 'package:sprinter/modules/authentication/error.dart';

/// Screen where the user creates an account with name, email and password.
class RegisterScreen extends StatelessWidget {
  /// Standard constructor.
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RegisterState(),
      child: const _RegisterScreen(),
    );
  }
}

class _RegisterScreen extends StatelessWidget {
  const _RegisterScreen();

  Future<void> _submit(
    BuildContext context,
    RegisterState state,
    AppLocalizations l10n,
  ) async {
    if (state.loading || !state.canSubmit) {
      return;
    }

    final result = await state.attemptRegister(
      onSuccess: context.read<AppState>().loadUser,
    );

    if (!context.mounted) {
      return;
    }

    if (result case Failure(:final error)) {
      final email = state.registeredEmail;
      await showErrorModal(context, message: error.translate(l10n));

      // The account exists but has no session: send the user back to log in
      // with the email they just registered.
      if (error == AuthenticationError.accountCreatedLoginRequiredError &&
          context.mounted) {
        TextInput.finishAutofillContext();
        context.pop(email);
      }
      return;
    }

    TextInput.finishAutofillContext();
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Consumer<RegisterState>(
      builder: (context, state, _) {
        // Leaving during the request could log the user in while they are
        // already back on the login screen.
        return PopScope(
          canPop: !state.loading,
          child: AuthenticationLayout(
            title: l10n.registerTitle,
            subtitle: l10n.registerSubtitle,
            form: Column(
              children: [
                const AuthenticationSteps(),

                const SizedBox(height: 32),

                // Saving is triggered only once the account exists, so leaving
                // after a rejected attempt saves nothing.
                AutofillGroup(
                  onDisposeAction: AutofillContextAction.cancel,
                  child: Column(
                    children: [
                      DefaultTextField(
                        controller: state.nameController,
                        focusNode: state.nameNode,
                        textInputAction: .next,
                        label: l10n.name,
                        hint: l10n.nameHint,
                        autofillHints: const [AutofillHints.name],
                      ),

                      const SizedBox(height: 24),

                      DefaultTextField(
                        controller: state.emailController,
                        focusNode: state.emailNode,
                        textInputAction: .next,
                        label: l10n.email,
                        hint: l10n.emailHint,
                        autofillHints: const [AutofillHints.email],
                      ),

                      const SizedBox(height: 24),

                      DefaultTextField(
                        controller: state.passwordController,
                        focusNode: state.passwordNode,
                        textInputAction: .done,
                        label: l10n.password,
                        hint: l10n.registerPasswordHint,
                        isPassword: true,
                        autofillHints: const [AutofillHints.newPassword],
                        onSubmitted: (_) => _submit(context, state, l10n),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                DefaultButton(
                  loading: state.loading,
                  enabled: state.canSubmit,
                  callback: () => _submit(context, state, l10n),
                  text: l10n.registerAction,
                ),
              ],
            ),
            footer: AuthenticationRedirectRow(
              redirectToRegister: false,
              enabled: !state.loading,
              callback: () => context.pop(),
            ),
          ),
        );
      },
    );
  }
}
