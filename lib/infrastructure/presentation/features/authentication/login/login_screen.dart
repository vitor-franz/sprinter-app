import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/infrastructure/app_state.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/authentication_divider.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/authentication_redirect_row.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_button.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_error_modal.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_text_field.dart';
import 'package:sprinter/l10n/app_localizations.dart';

import 'login_state.dart';

/// Screen where the user logs in with email and password.
class LoginScreen extends StatelessWidget {
  /// Standard constructor.
  const LoginScreen({super.key, this.initialEmail});

  /// Email to fill in when the screen opens (e.g. right after an account was
  /// created without a session).
  final String? initialEmail;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginState(initialEmail: initialEmail),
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

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: .symmetric(horizontal: 24),
            child: Consumer<LoginState>(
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
                      l10n!.loginSubtitle,
                      style: TextStyle(
                        fontSize: 16,
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),

                    const SizedBox(height: 24),

                    AutofillGroup(
                      child: Column(
                        children: [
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
                            autofillHints: const [AutofillHints.password],
                            onSubmitted: (_) => _submit(context, state, l10n),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    _ForgotYourPassword(),

                    const SizedBox(height: 16),

                    DefaultButton(
                      loading: state.loading,
                      enabled: state.canSubmit,
                      callback: () => _submit(context, state, l10n),
                      text: l10n.loginAction,
                    ),

                    const SizedBox(height: 16),

                    AuthenticationDivider(),

                    const SizedBox(height: 16),

                    AuthenticationRedirectRow(
                      redirectToRegister: true,
                      enabled: !state.loading,
                      callback: () => context.go(AppRoutes.register),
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

class _ForgotYourPassword extends StatelessWidget {
  const _ForgotYourPassword();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          alignment: Alignment.centerRight,
        ),
        child: Text(
          l10n!.forgotYourPassword,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
