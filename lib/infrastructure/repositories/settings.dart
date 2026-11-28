import 'dart:ui' show Locale;

import 'package:material_ui/material_ui.dart' show ThemeMode;

/// Defines the interface for managing settings.
abstract class SettingsRepository {
  /// Updates the language preference.
  Future<void> updateLanguage(Locale locale);

  /// Get the saved language preference.
  Future<Locale> getLanguage();

  /// Updates the theme preference.
  Future<void> updateTheme(ThemeMode theme);

  /// Get the saved theme preference.
  Future<ThemeMode> getTheme();
}
