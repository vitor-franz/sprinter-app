import 'package:sprinter/core/result.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/modules/user/error.dart';

/// Defines the contract for user-related business logic
abstract interface class UserUseCase {
  /// Get the user information from the storage
  Future<Result<User, UserError>> getUserInformation();
}

/// Contract for user data operations
abstract interface class UserRepository {
  /// Get the user information from storage
  Future<Result<User, UserError>> getUserInformation();
}
