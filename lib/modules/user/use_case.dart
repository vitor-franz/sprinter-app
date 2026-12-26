import 'package:sprinter/entities/result.dart';
import 'package:sprinter/entities/user.dart';
import 'package:sprinter/entities/errors/user_error.dart';
import 'package:sprinter/modules/user/spec.dart';

/// Creates the [UserUseCase] backed by [userRepository].
UserUseCase newUserUseCase(UserRepository userRepository) {
  return _UserUseCase(userRepository);
}

class _UserUseCase implements UserUseCase {
  const _UserUseCase(this._userRepository);
  
  final UserRepository _userRepository;

  @override
  Future<Result<User, UserError>> getUserInformation() async {
    return await _userRepository.getUserInformation();
  }
}
