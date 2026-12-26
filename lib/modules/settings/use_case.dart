import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/settings.dart';
import 'package:sprinter/modules/settings/error.dart';
import 'package:sprinter/modules/settings/spec.dart';

/// Creates the [SettingsUseCase] backed by [repository].
SettingsUseCase newSettingsUseCase(SettingsRepository repository) {
  return _SettingsUseCase(repository);
}

class _SettingsUseCase implements SettingsUseCase {
  const _SettingsUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<Language?> getLanguage() async {
    return await _repository.getLanguage();
  }

  @override
  Future<Result<void, SettingsError>> updateLanguage(Language? language) async {
    return await _repository.updateLanguage(language);
  }

  @override
  Future<ThemePreference> getTheme() async {
    return await _repository.getTheme();
  }

  @override
  Future<Result<void, SettingsError>> updateTheme(ThemePreference theme) async {
    return await _repository.updateTheme(theme);
  }
}
