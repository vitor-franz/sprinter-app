// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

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
