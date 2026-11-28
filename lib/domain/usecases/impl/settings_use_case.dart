import 'dart:ui' show Locale;

import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:sprinter/domain/usecases/settings.dart';
import 'package:sprinter/infrastructure/repositories/settings.dart';

/// Creates the [SettingsUseCase] backed by [repository].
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
