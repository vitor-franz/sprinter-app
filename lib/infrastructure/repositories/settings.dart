import 'package:sprinter/domain/entities/entity_settings.dart';

/// Defines the interface for managing settings.
abstract class SettingsRepository {
  /// Saves the language preference; null removes it, so the app follows the
  /// device. A failure is logged and ignored.
  Future<void> updateLanguage(Language? language);

  /// Gets the saved language preference; null when none is saved, the saved
  /// value isn't supported, or the storage can't be read.
  Future<Language?> getLanguage();

  /// Saves the theme preference. A failure is logged and ignored.
  Future<void> updateTheme(ThemePreference theme);

  /// Gets the saved theme preference; [ThemePreference.system] when none is
  /// saved, the saved value is unknown, or the storage can't be read.
  Future<ThemePreference> getTheme();
}
