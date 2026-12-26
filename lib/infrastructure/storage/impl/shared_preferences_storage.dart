import 'package:shared_preferences/shared_preferences.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';

/// Creates the plain [AppStorage], for non-sensitive preferences such as theme and language.
AppStorage newSharedPreferencesStorage() {
  return _SharedPreferencesStorage();
}

class _SharedPreferencesStorage implements AppStorage {
  final _preferences = SharedPreferencesAsync();

  @override
  Future<String?> readString(String key) async {
    return await _preferences.getString(key);
  }

  @override
  Future<void> writeString({required String key, required String value}) async {
    await _preferences.setString(key, value);
  }

  @override
  Future<void> delete(String key) async {
    await _preferences.remove(key);
  }
}
