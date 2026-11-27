// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sprinter/domain/usecases/settings.dart';
import 'package:sprinter/infrastructure/repositories/settings.dart';

SettingsUseCase newSettingsUseCase(SettingsRepository repository) {
  return _SettingsUseCase(repository);
}

class _SettingsUseCase implements SettingsUseCase {
  const _SettingsUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<Locale> getLanguage() async {
    return await _repository.getLanguage();
  }

  @override
  Future<void> updateLanguage(Locale locale) async {
    return await _repository.updateLanguage(locale);
  }

  @override
  Future<ThemeMode> getTheme() async {
    return await _repository.getTheme();
  }

  @override
  Future<void> updateTheme(ThemeMode theme) async {
    return await _repository.updateTheme(theme);
  }
}
