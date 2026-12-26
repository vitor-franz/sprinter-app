import 'package:material_ui/material_ui.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/settings.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';

/// Represents the application state.
class AppState with ChangeNotifier {
  User? _user;
  Language? _language;
  var _theme = ThemePreference.system;

  /// The user of the app.
  User? get user => _user;

  /// The user's preferred language; null follows the device.
  Language? get language => _language;

  /// The user's preferred theme.
  ThemePreference get theme => _theme;

  /// Loads the logged user from storage.
  ///
  /// Called before the app starts (to decide the initial route) and after a
  /// successful login or register.
  Future<void> loadUser() async {
    final result = await userUseCase.getUserInformation();
    _user = switch (result) {
      Success(:final value) => value,
      Failure() => null,
    };
    notifyListeners();
  }

  /// Loads the saved language and theme. Called before the app starts.
  Future<void> loadSettings() async {
    final (savedLanguage, savedTheme) = await (
      settingsUseCase.getLanguage(),
      settingsUseCase.getTheme(),
    ).wait;

    _language = savedLanguage;
    _theme = savedTheme;
    notifyListeners();
  }

  /// Applies [value] right away and saves it; null follows the device.
  ///
  /// The in-memory value is the source of truth: if saving fails, the choice
  /// still holds until the app restarts.
  Future<void> setLanguage(Language? value) async {
    _language = value;
    notifyListeners();

    await settingsUseCase.updateLanguage(value);
  }

  /// Applies [value] right away and saves it.
  ///
  /// The in-memory value is the source of truth: if saving fails, the choice
  /// still holds until the app restarts.
  Future<void> setTheme(ThemePreference value) async {
    _theme = value;
    notifyListeners();

    await settingsUseCase.updateTheme(value);
  }
}
