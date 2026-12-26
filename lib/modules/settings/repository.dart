import 'package:sprinter/entities/settings.dart';
import 'package:sprinter/infrastructure/storage/keys.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';
import 'package:sprinter/logger.dart';
import 'package:sprinter/modules/settings/spec.dart';

/// Creates the [SettingsRepository] that keeps the app preferences in [storage].
SettingsRepository newSettingsRepository(AppStorage storage) {
  return _SettingsRepository(storage);
}

class _SettingsRepository implements SettingsRepository {
  const _SettingsRepository(this._storage);

  final AppStorage _storage;

  @override
  Future<Language?> getLanguage() async {
    try {
      final code = await _storage.readString(StorageKeys.language);
      if (code == null) {
        return null;
      }

      return Language.fromCode(code);
    } catch (e, stackTrace) {
      logger.e('failed to read language', error: e, stackTrace: stackTrace);
      return null;
    }
  }

  @override
  Future<void> updateLanguage(Language? language) async {
    try {
      if (language == null) {
        await _storage.delete(StorageKeys.language);
        return;
      }

      await _storage.writeString(
        key: StorageKeys.language,
        value: language.code,
      );
    } catch (e, stackTrace) {
      logger.e('failed to save language', error: e, stackTrace: stackTrace);
    }
  }

  @override
  Future<ThemePreference> getTheme() async {
    try {
      final theme = await _storage.readString(StorageKeys.theme);
      return ThemePreference.values.asNameMap()[theme] ?? .system;
    } catch (e, stackTrace) {
      logger.e('failed to read theme', error: e, stackTrace: stackTrace);
      return .system;
    }
  }

  @override
  Future<void> updateTheme(ThemePreference theme) async {
    try {
      await _storage.writeString(key: StorageKeys.theme, value: theme.name);
    } catch (e, stackTrace) {
      logger.e('failed to save theme', error: e, stackTrace: stackTrace);
    }
  }
}
