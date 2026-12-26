import 'package:sprinter/entities/result.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/entities/errors/user_error.dart';

/// Defines the contract for user-related business logic
abstract class UserUseCase {
  /// Get the user information from the storage
  Future<Result<User, UserError>> getUserInformation();
}

/// Contract for user data operations
abstract class UserRepository {
  /// Get the user information from storage
  Future<Result<User, UserError>> getUserInformation();
}
