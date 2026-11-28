import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/errors/authentication_error.dart';
import 'package:sprinter/infrastructure/app_state.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/authentication_divider.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/authentication_redirect_row.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/register/register_state.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_button.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_error_modal.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_text_field.dart';
import 'package:sprinter/l10n/app_localizations.dart';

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
    if (state.loading) {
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

      // The account exists but has no session: send the user to log in with
      // the email they just registered.
      if (error == AuthenticationError.accountCreatedLoginRequiredError &&
          context.mounted) {
        TextInput.finishAutofillContext();
        context.go(AppRoutes.login, extra: email);
      }
      return;
    }

    TextInput.finishAutofillContext();
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: .symmetric(horizontal: 24),
            child: Consumer<RegisterState>(
              builder: (context, state, _) {
                return Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Sprinter',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: .bold,
                        color: colorScheme.onSurface,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      l10n!.registerSubtitle,
                      style: TextStyle(
                        fontSize: 16,
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Saving is triggered only once the account exists, so
                    // leaving after a rejected attempt saves nothing.
                    AutofillGroup(
                      onDisposeAction: AutofillContextAction.cancel,
                      child: Column(
                        children: [
                          DefaultTextField(
                            controller: state.nameController,
                            focusNode: state.nameNode,
                            textInputAction: .next,
                            label: l10n.name,
                            icon: Icons.person_outlined,
                            autofillHints: const [AutofillHints.name],
                          ),

                          const SizedBox(height: 8),

                          DefaultTextField(
                            controller: state.emailController,
                            focusNode: state.emailNode,
                            textInputAction: .next,
                            label: l10n.email,
                            icon: Icons.email_outlined,
                            autofillHints: const [AutofillHints.email],
                          ),

                          const SizedBox(height: 8),

                          DefaultTextField(
                            controller: state.passwordController,
                            focusNode: state.passwordNode,
                            textInputAction: .done,
                            label: l10n.password,
                            icon: Icons.lock_outlined,
                            isPassword: true,
                            autofillHints: const [AutofillHints.newPassword],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    DefaultButton(
                      loading: state.loading,
                      callback: () => _submit(context, state, l10n),
                      text: l10n.signUp,
                    ),

                    const SizedBox(height: 16),

                    AuthenticationDivider(),

                    const SizedBox(height: 16),

                    AuthenticationRedirectRow(
                      redirectToRegister: false,
                      enabled: !state.loading,
                      callback: () => context.go(AppRoutes.login),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
