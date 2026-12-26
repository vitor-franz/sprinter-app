import 'package:sprinter/entities/result.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/entities/errors/authentication_error.dart';

/// Defines the contract for authentication-related business logic
abstract class AuthenticationUseCase {
  /// Attempts to do login in the app with email and password
  Future<Result<void, AuthenticationError>> attemptLogin(
    UserCredentials credentials,
  );

  /// Attempts to register the user in the app with the given credentials
  Future<Result<void, AuthenticationError>> attemptRegister(
    UserCredentials credentials,
  );
}

/// Defines the contract for authentication data operations
abstract class AuthenticationRepository {
  /// Attempts to do login in the app with email and password
  Future<Result<void, AuthenticationError>> attemptLogin(
    UserCredentials credentials,
  );

  /// Attempts to register the user with the given credentials
  Future<Result<void, AuthenticationError>> attemptRegister(
    UserCredentials credentials,
  );
}
