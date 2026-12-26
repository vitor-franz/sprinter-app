import 'package:sprinter/core/logger.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/infrastructure/storage/keys.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';
import 'package:sprinter/modules/user/error.dart';
import 'package:sprinter/modules/user/spec.dart';

/// Creates the [UserRepository] that reads the current user from [storage].
UserRepository newUserRepository(AppStorage storage) {
  return _UserRepository(storage);
}

class _UserRepository implements UserRepository {
  const _UserRepository(this._storage);

  final AppStorage _storage;

  @override
  Future<Result<User, UserError>> getUserInformation() async {
    try {
      final user = await _storage.readJSON(StorageKeys.currentUser);
      if (user == null) {
        return .failure(.notFoundError);
      }

      return .success(User.fromJSON(user));
    } catch (e, stackTrace) {
      // This runs before the app starts; a stored user that no longer matches
      // the entity must not crash the startup.
      logger.e(
        'failed to read user information',
        error: e,
        stackTrace: stackTrace,
      );
      return .failure(.unexpectedError);
    }
  }
}
