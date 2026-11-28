import 'package:flutter/widgets.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/entity_user.dart';
import 'package:sprinter/domain/entities/errors/authentication_error.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';

/// Represents the state for the register screen.
class RegisterState with ChangeNotifier {
  var _loading = false;
  var _disposed = false;

  /// Name field controller.
  final nameController = TextEditingController();

  /// Email field controller.
  final emailController = TextEditingController();

  /// Password field controller.
  final passwordController = TextEditingController();

  /// Name field node.
  final nameNode = FocusNode();

  /// Email field node.
  final emailNode = FocusNode();

  /// Password field node.
  final passwordNode = FocusNode();

  /// Whether a register request is running.
  bool get loading => _loading;

  /// The email as it was registered (trimmed), to fill in the login screen.
  String get registeredEmail => emailController.text.trim();

  @override
  void dispose() {
    _disposed = true;
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    nameNode.dispose();
    emailNode.dispose();
    passwordNode.dispose();
    super.dispose();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  /// Attempts to register the user with the given credentials.
  ///
  /// [onSuccess] runs before [loading] is reset, so the button stays disabled
  /// until the logged user is loaded.
  Future<Result<void, AuthenticationError>> attemptRegister({
    required Future<void> Function() onSuccess,
  }) async {
    _loading = true;
    _notify();

    final credentials = UserCredentials(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    try {
      final result = await authenticationUseCase.attemptRegister(credentials);
      if (result is Success) {
        await onSuccess();
      }

      return result;
    } finally {
      _loading = false;
      _notify();
    }
  }
}
