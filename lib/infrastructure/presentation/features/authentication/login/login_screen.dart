// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/errors/authentication_error.dart';
import 'package:sprinter/infrastructure/app_state.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/authentication_divider.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/components/authentication_redirect_row.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_button.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_error_modal.dart';
import 'package:sprinter/infrastructure/presentation/shared/components/default_text_field.dart';
import 'package:sprinter/l10n/app_localizations.dart';

import 'login_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginState(),
      child: const _LoginScreenContent(),
    );
  }
}

class _LoginScreenContent extends StatefulWidget {
  const _LoginScreenContent();

  @override
  State<_LoginScreenContent> createState() => _LoginScreenContentState();
}

class _LoginScreenContentState extends State<_LoginScreenContent> {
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

                    DefaultTextField(
                      controller: state.emailController,
                      focusNode: state.emailNode,
                      textInputAction: .next,
                      label: l10n.email,
                      icon: Icons.email_outlined,
                    ),

                    const SizedBox(height: 8),

                    DefaultTextField(
                      controller: state.passwordController,
                      focusNode: state.passwordNode,
                      textInputAction: .done,
                      label: l10n.password,
                      icon: Icons.lock_outlined,
                      isPassword: true,
                    ),

                    const SizedBox(height: 16),

                    _ForgotYourPassword(),

                    const SizedBox(height: 16),

                    DefaultButton(
                      loading: state.loading,
                      callback: () async {
                        final result = await state.attemptLogin(
                          onSuccess: context.read<AppState>().loadUser,
                        );

                        if (!context.mounted) {
                          return;
                        }

                        if (result is Failure<void, AuthenticationError>) {
                          showErrorModal(
                            context,
                            message: result.error.translate(l10n),
                          );
                          return;
                        }

                        context.go(AppRoutes.home);
                      },
                      text: l10n.loginAction,
                    ),

                    const SizedBox(height: 16),

                    AuthenticationDivider(),

                    const SizedBox(height: 16),

                    AuthenticationRedirectRow(
                      redirectToRegister: true,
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
