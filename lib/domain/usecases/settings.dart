import 'package:sprinter/domain/entities/entity_settings.dart';

/// Defines the interface for managing settings.
abstract class SettingsUseCase {
  /// Saves the language preference; null means following the device.
  Future<void> updateLanguage(Language? language);

  /// Gets the saved language preference; null means following the device.
  Future<Language?> getLanguage();

  /// Saves the theme preference.
  Future<void> updateTheme(ThemePreference theme);

  /// Gets the saved theme preference.
  Future<ThemePreference> getTheme();
}
