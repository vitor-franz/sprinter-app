// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/entity_settings.dart';
import 'package:sprinter/domain/entities/entity_user.dart';
import 'package:sprinter/domain/entities/errors/user_error.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';

/// Represents the application state.
class AppState with ChangeNotifier {
  /// The user of the app.
  User? user;

  /// The user's preferred language.
  var language = Language.english;

  /// The user's preferred theme mode.
  var theme = ThemeMode.system;

  /// Defines the loading state.
  var loading = false;

  /// Loads the logged user from storage.
  ///
  /// Called before the app starts (to decide the initial route) and after a
  /// successful login or register.
  Future<void> loadUser() async {
    loading = true;
    notifyListeners();

    final result = await userUseCase.getUserInformation();
    user = result is Success<User, UserError> ? result.value : null;

    loading = false;
    notifyListeners();
  }
}
