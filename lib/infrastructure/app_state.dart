import 'package:material_ui/material_ui.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/entity_settings.dart';
import 'package:sprinter/domain/entities/entity_user.dart';
import 'package:sprinter/domain/entities/errors/user_error.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';

/// Represents the application state.
class AppState with ChangeNotifier {
  /// The user of the app.
  User? user;

  /// The user's preferred language; null follows the device.
  Language? language;

  /// The user's preferred theme.
  var theme = ThemePreference.system;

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

  /// Loads the saved language and theme. Called before the app starts.
  Future<void> loadSettings() async {
    final (savedLanguage, savedTheme) = await (
      settingsUseCase.getLanguage(),
      settingsUseCase.getTheme(),
    ).wait;

    language = savedLanguage;
    theme = savedTheme;
    notifyListeners();
  }

  /// Applies [value] right away and saves it; null follows the device.
  ///
  /// The in-memory value is the source of truth: if saving fails, the choice
  /// still holds until the app restarts.
  Future<void> setLanguage(Language? value) async {
    language = value;
    notifyListeners();

    await settingsUseCase.updateLanguage(value);
  }

  /// Applies [value] right away and saves it.
  ///
  /// The in-memory value is the source of truth: if saving fails, the choice
  /// still holds until the app restarts.
  Future<void> setTheme(ThemePreference value) async {
    theme = value;
    notifyListeners();

    await settingsUseCase.updateTheme(value);
  }
}
