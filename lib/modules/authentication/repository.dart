import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sprinter/core/app_error.dart';
import 'package:sprinter/core/build_flags.dart';
import 'package:sprinter/core/logger.dart';
import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/infrastructure/network/error_response.dart';
import 'package:sprinter/infrastructure/network/send_request.dart';
import 'package:sprinter/infrastructure/storage/keys.dart';
import 'package:sprinter/infrastructure/storage/storage.dart';
import 'package:sprinter/modules/authentication/error.dart';
import 'package:sprinter/modules/authentication/spec.dart';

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
      return .failure(rejected ? .invalidCredentialsError : .unexpectedError);
    }

    final token = _readToken(response);
    if (token == null) {
      await _clearSession();
      return .failure(.unexpectedError);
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

      try {
        final errorResponse = ErrorResponse.fromJSON(
          jsonDecode(response.body) as Map<String, dynamic>,
        );

        return .failure(
          AuthenticationError.values.byCode(errorResponse.code) ??
              .unexpectedError,
        );
      } catch (e, stackTrace) {
        logger.e(
          'failed to read register error: ${e.runtimeType}',
          stackTrace: stackTrace,
        );
        return .failure(.unexpectedError);
      }
    }

    final token = _readToken(response);
    if (token == null) {
      await _clearSession();
      return .failure(.accountCreatedLoginRequiredError);
    }

    final sessionResult = await _startSession(token);
    if (sessionResult is Failure) {
      return .failure(.accountCreatedLoginRequiredError);
    }

    return sessionResult;
  }

  /// Returns the token of a login or register response; null when it's missing,
  /// empty or the body can't be read.
  String? _readToken(http.Response response) {
    try {
      final token = jsonDecode(response.body)['token'] as String?;
      if (token == null || token.isEmpty) {
        return null;
      }

      return token;
    } catch (e, stackTrace) {
      logger.e(
        'failed to read token: ${e.runtimeType}',
        stackTrace: stackTrace,
      );
      return null;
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
      return .failure(.unexpectedError);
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
      return .failure(.unexpectedError);
    }
  }

  /// Removes the stored token and user, so a half-finished login doesn't
  /// leave a token from one account next to the user of another.
  Future<void> _clearSession() async {
    for (final key in [StorageKeys.authToken, StorageKeys.currentUser]) {
      try {
        await _storage.delete(key);
      } catch (e, stackTrace) {
        logger.e('failed to delete $key', error: e, stackTrace: stackTrace);
      }
    }
  }

  AuthenticationError _toAuthenticationError(RequestError error) {
    return switch (error) {
      .noConnection => .noConnectionError,
      .unexpected => .unexpectedError,
    };
  }
}
