import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sprinter/build_flags.dart';
import 'package:sprinter/domain/entities/entity_error.dart';
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/entity_user.dart';
import 'package:sprinter/infrastructure/network/send_request.dart';
import 'package:sprinter/infrastructure/storage/keys.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';

import '../../../domain/entities/errors/authentication_error.dart';
import '../../../logger.dart';
import '../authentication.dart';

/// Creates the [AuthenticationRepository] that saves the session in [storage].
AuthenticationRepository newAuthenticationRepository(AppStorage storage) {
  return _AuthenticationRepository(storage);
}

class _AuthenticationRepository implements AuthenticationRepository {
  const _AuthenticationRepository(this._storage);

  final AppStorage _storage;

  @override
  Future<Result<void, AuthenticationError>> attemptLogin(
    UserCredentials credentials,
  ) async {
    final http.Response response;
    switch (await sendRequest(
      () => http.post(
        Uri.parse('${BuildFlags.baseURL}/api/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(credentials.toJSON()),
      ),
    )) {
      case Failure(:final error):
        return .failure(_toAuthenticationError(error));
      case Success(:final value):
        response = value;
    }

    final status = response.statusCode;
    if (status != 200) {
      logger.w('login failed with status $status');

      final rejected = status >= 400 && status < 500 && status != 429;
      return .failure(
        rejected ? .invalidCredentialsError : .internalServerError,
      );
    }

    String? token;
    try {
      token = jsonDecode(response.body)['token'] as String?;
    } catch (e, stackTrace) {
      logger.e(
        'failed to read login response: ${e.runtimeType}',
        stackTrace: stackTrace,
      );
    }

    if (token == null || token.isEmpty) {
      await _clearSession();
      return .failure(.internalServerError);
    }

    return await _startSession(token);
  }

  @override
  Future<Result<void, AuthenticationError>> attemptRegister(
    UserCredentials credentials,
  ) async {
    final http.Response response;
    switch (await sendRequest(
      () => http.post(
        Uri.parse('${BuildFlags.baseURL}/api/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(credentials.toJSON()),
      ),
    )) {
      case Failure(:final error):
        return .failure(_toAuthenticationError(error));
      case Success(:final value):
        response = value;
    }

    final status = response.statusCode;
    if (status != 200) {
      logger.w('register failed with status $status');
      return .failure(
        status == 400 ? _toRegisterError(response) : .internalServerError,
      );
    }

    String? token;
    try {
      token = jsonDecode(response.body)['token'] as String?;
    } catch (e, stackTrace) {
      logger.e(
        'failed to read register response: ${e.runtimeType}',
        stackTrace: stackTrace,
      );
    }

    if (token == null || token.isEmpty) {
      await _clearSession();
      return .failure(.accountCreatedLoginRequiredError);
    }

    final sessionResult = await _startSession(token);
    if (sessionResult is Failure) {
      return .failure(.accountCreatedLoginRequiredError);
    }

    return sessionResult;
  }

  /// Maps the backend's error code of a rejected register (status 400).
  AuthenticationError _toRegisterError(http.Response response) {
    try {
      final errorResponse = ErrorResponse.fromJSON(
        jsonDecode(response.body) as Map<String, dynamic>,
      );

      return switch (errorResponse.code) {
        'USER_ALREADY_EXISTS' => .userAlreadyExistsError,
        'NAME_IS_TOO_SHORT' => .nameIsTooShortError,
        'NAME_IS_TOO_LONG' => .nameIsTooLongError,
        'INVALID_EMAIL' => .invalidEmailError,
        'WEAK_PASSWORD' => .weakPasswordError,
        _ => .internalServerError,
      };
    } catch (e, stackTrace) {
      logger.e(
        'failed to read register error: ${e.runtimeType}',
        stackTrace: stackTrace,
      );
      return .internalServerError;
    }
  }

  /// Loads the user for [token] and only then saves the session. Any failure
  /// clears the stored session, so a leftover one can't survive a failed login.
  Future<Result<void, AuthenticationError>> _startSession(String token) async {
    final http.Response response;
    switch (await sendRequest(
      () => http.get(
        Uri.parse('${BuildFlags.baseURL}/api/auth/me'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ),
    )) {
      case Failure(:final error):
        await _clearSession();
        return .failure(_toAuthenticationError(error));
      case Success(:final value):
        response = value;
    }

    if (response.statusCode != 200) {
      await _clearSession();
      return .failure(.internalServerError);
    }

    try {
      final user = User.fromJSON(
        jsonDecode(response.body) as Map<String, dynamic>,
      );

      await _storage.writeString(key: StorageKeys.authToken, value: token);
      await _storage.writeJSON(
        key: StorageKeys.currentUser,
        value: user.toJSON(),
      );

      return .success(null);
    } catch (e, stackTrace) {
      logger.e(
        'failed to start session: ${e.runtimeType}',
        stackTrace: stackTrace,
      );
      await _clearSession();
      return .failure(.internalServerError);
    }
  }

  /// Removes the stored token and user, so a half-finished login doesn't
  /// leave a token from one account next to the user of another.
  Future<void> _clearSession() async {
    for (final key in [StorageKeys.authToken, StorageKeys.currentUser]) {
      try {
        await _storage.deleteString(key);
      } catch (e, stackTrace) {
        logger.e('failed to delete $key', error: e, stackTrace: stackTrace);
      }
    }
  }

  AuthenticationError _toAuthenticationError(RequestError error) {
    return switch (error) {
      .noConnection => .noConnectionError,
      .unexpected => .internalServerError,
    };
  }
}
