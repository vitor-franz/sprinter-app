import 'package:flutter/material.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/entity_user.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';

import '../../../../../domain/entities/errors/authentication_error.dart';

class RegisterState with ChangeNotifier {
  /// Defines the loading state of Register Screen
  var loading = false;

  /// Name field controller
  final nameController = TextEditingController();

  /// Email field controller
  final emailController = TextEditingController();

  /// Password field controller
  final passwordController = TextEditingController();

  /// Name field node
  final nameNode = FocusNode();

  /// Email field node
  final emailNode = FocusNode();

  /// Password field node
  final passwordNode = FocusNode();

  /// Attempts to register the user with the given credentials
  ///
  /// [onSuccess] runs before [loading] is reset, so the button stays disabled
  /// until the logged user is loaded.
  Future<Result<void, AuthenticationError>> attemptRegister({
    required Future<void> Function() onSuccess,
  }) async {
    loading = true;
    notifyListeners();

    final credentials = UserCredentials(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    try {
      final result = await authenticationUseCase.attemptRegister(credentials);
      if (result is Success) {
        await onSuccess();
      }

      return result;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    nameNode.dispose();
    emailNode.dispose();
    passwordNode.dispose();
    super.dispose();
  }
}
