import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';

/// Creates the encrypted [AppStorage], for sensitive data such as tokens and user data.
AppStorage newSecureStorage() {
  return _SecureStorage();
}

class _SecureStorage implements AppStorage {
  final _storage = const FlutterSecureStorage();

  @override
  Future<String?> readString(String key) async {
    return await _storage.read(key: key);
  }

  @override
  Future<void> writeString({required String key, required String value}) async {
    await _storage.write(key: key, value: value);
  }

  @override
  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }
}
