import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/domain/entities/entity_user.dart';
import 'package:sprinter/domain/usecases/authentication.dart';
import 'package:sprinter/domain/usecases/impl/rules/authentication_rules.dart';

import '../../../infrastructure/repositories/authentication.dart';
import '../../entities/errors/authentication_error.dart';

/// Creates the [AuthenticationUseCase] backed by [authenticationRepository].
AuthenticationUseCase newAuthenticationUseCase(
  AuthenticationRepository authenticationRepository,
) {
  return _AuthenticationUseCase(authenticationRepository);
}

class _AuthenticationUseCase implements AuthenticationUseCase {
  const _AuthenticationUseCase(this._authenticationRepository);

  final AuthenticationRepository _authenticationRepository;

  @override
  Future<Result<void, AuthenticationError>> attemptLogin(
    UserCredentials credentials,
  ) async {
    final trimmedCredentials = credentials.copyWith(
      email: credentials.email.trim(),
      password: credentials.password.trim(),
    );

    return await _authenticationRepository.attemptLogin(trimmedCredentials);
  }

  @override
  Future<Result<void, AuthenticationError>> attemptRegister(
    UserCredentials credentials,
  ) async {
    final trimmedCredentials = credentials.copyWith(
      name: credentials.name?.trim(),
      email: credentials.email.trim(),
    );

    final validCredentials = AuthenticationRules.validateRegister(
      trimmedCredentials,
    );
    if (validCredentials is Failure) {
      return validCredentials;
    }

    return await _authenticationRepository.attemptRegister(trimmedCredentials);
  }
}
