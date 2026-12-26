import 'package:flutter/widgets.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';
import 'package:sprinter/modules/authentication/error.dart';

/// Represents the state for the login screen.
class LoginState with ChangeNotifier {
  /// Standard constructor.
  LoginState() {
    emailController.addListener(_updateCanSubmit);
    passwordController.addListener(_updateCanSubmit);
  }

  var _loading = false;
  var _canSubmit = false;
  var _disposed = false;

  /// Email field controller.
  final emailController = TextEditingController();

  /// Password field controller.
  final passwordController = TextEditingController();

  /// Email field node.
  final emailNode = FocusNode();

  /// Password field node.
  final passwordNode = FocusNode();

  /// Whether a login request is running.
  bool get loading => _loading;

  /// Whether both fields have something besides whitespace, so Log In can be
  /// pressed.
  bool get canSubmit => _canSubmit;

  @override
  void dispose() {
    _disposed = true;
    emailController.dispose();
    passwordController.dispose();
    emailNode.dispose();
    passwordNode.dispose();
    super.dispose();
  }

  void _updateCanSubmit() {
    final value =
        emailController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty;
    if (value == _canSubmit) {
      return;
    }

    _canSubmit = value;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  /// Fills in the [email] of an account that was just created and clears any
  /// password typed before.
  void fillRegisteredEmail(String email) {
    emailController.text = email;
    passwordController.clear();
  }

  /// Attempts to log in the application with the given credentials.
  ///
  /// [onSuccess] runs before [loading] is reset, so the button stays disabled
  /// until the logged user is loaded.
  Future<Result<void, AuthenticationError>> attemptLogin({
    required Future<void> Function() onSuccess,
  }) async {
    _loading = true;
    _notify();

    final credentials = UserCredentials(
      email: emailController.text,
      password: passwordController.text,
    );

    try {
      final result = await authenticationUseCase.attemptLogin(credentials);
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
