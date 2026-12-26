import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/settings.dart';
import 'package:sprinter/modules/settings/error.dart';

/// Defines the interface for managing settings.
abstract interface class SettingsUseCase {
  /// Saves the language preference; null means following the device.
  Future<Result<void, SettingsError>> updateLanguage(Language? language);

  /// Gets the saved language preference; null means following the device.
  Future<Language?> getLanguage();

  /// Saves the theme preference.
  Future<Result<void, SettingsError>> updateTheme(ThemePreference theme);

  /// Gets the saved theme preference.
  Future<ThemePreference> getTheme();
}

/// Defines the contract for reading and saving the settings on the device.
abstract interface class SettingsRepository {
  /// Saves the language preference; null removes it, so the app follows the
  /// device.
  Future<Result<void, SettingsError>> updateLanguage(Language? language);

  /// Gets the saved language preference; null when none is saved, the saved
  /// value isn't supported, or the storage can't be read.
  Future<Language?> getLanguage();

  /// Saves the theme preference.
  Future<Result<void, SettingsError>> updateTheme(ThemePreference theme);

  /// Gets the saved theme preference; [ThemePreference.system] when none is
  /// saved, the saved value is unknown, or the storage can't be read.
  Future<ThemePreference> getTheme();
}
