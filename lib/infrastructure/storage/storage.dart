import 'dart:convert';

/// Defines the contract for storage operations
abstract interface class AppStorage {
  /// Reads an string from the storage
  Future<String?> readString(String key);

  /// Writes an string in the storage
  Future<void> writeString({required String key, required String value});

  /// Deletes a value from the storage
  Future<void> delete(String key);
}

/// Reads and writes JSON as strings, in any [AppStorage].
extension AppStorageJSON on AppStorage {
  /// Reads a JSON from the storage
  Future<Map<String, dynamic>?> readJSON(String key) async {
    final value = await readString(key);
    if (value == null) {
      return null;
    }

    return jsonDecode(value) as Map<String, dynamic>;
  }

  /// Writes a JSON in the storage
  Future<void> writeJSON({
    required String key,
    required Map<String, dynamic> value,
  }) async {
    await writeString(key: key, value: jsonEncode(value));
  }
}
