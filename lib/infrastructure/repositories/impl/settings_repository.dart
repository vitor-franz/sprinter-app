// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sprinter/infrastructure/repositories/settings.dart';
import 'package:sprinter/infrastructure/storage/keys.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';
import 'package:sprinter/l10n/app_localizations.dart';

SettingsRepository newSettingsRepository(AppStorage storage) {
  return _SettingsRepository(storage);
}

class _SettingsRepository implements SettingsRepository {
  const _SettingsRepository(this._storage);

  final AppStorage _storage;

  @override
  Future<Locale> getLanguage() async {
    final languageCode = await _storage.readString(StorageKeys.languageKey);
    if (languageCode != null) {
      return Locale(languageCode);
    }

    // No saved preference: follow the device language when the app supports it.
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
    final isSupported = AppLocalizations.supportedLocales.any(
      (locale) => locale.languageCode == deviceLocale.languageCode,
    );

    return isSupported
        ? Locale(deviceLocale.languageCode)
        : const Locale('en');
  }

  @override
  Future<void> updateLanguage(Locale locale) async {
    await _storage.writeString(
      key: StorageKeys.languageKey,
      value: locale.languageCode,
    );
  }

  @override
  Future<ThemeMode> getTheme() async {
    final theme = await _storage.readString(StorageKeys.themeKey);
    return ThemeMode.values.asNameMap()[theme] ?? ThemeMode.system;
  }

  @override
  Future<void> updateTheme(ThemeMode theme) async {
    await _storage.writeString(key: StorageKeys.themeKey, value: theme.name);
  }
}
