import 'package:sprinter/infrastructure/database/database.dart';
import 'package:sprinter/infrastructure/storage/impl/secure_storage.dart';
import 'package:sprinter/infrastructure/storage/impl/shared_preferences_storage.dart';
import 'package:sprinter/modules/activity/repository.dart';
import 'package:sprinter/modules/activity/spec.dart';
import 'package:sprinter/modules/activity/use_case.dart';
import 'package:sprinter/modules/authentication/repository.dart';
import 'package:sprinter/modules/authentication/spec.dart';
import 'package:sprinter/modules/authentication/use_case.dart';
import 'package:sprinter/modules/product/repository.dart';
import 'package:sprinter/modules/product/spec.dart';
import 'package:sprinter/modules/product/use_case.dart';
import 'package:sprinter/modules/settings/repository.dart';
import 'package:sprinter/modules/settings/spec.dart';
import 'package:sprinter/modules/settings/use_case.dart';
import 'package:sprinter/modules/user/repository.dart';
import 'package:sprinter/modules/user/spec.dart';
import 'package:sprinter/modules/user/use_case.dart';

/// Global instance for the authentication use case.
late final AuthenticationUseCase authenticationUseCase;

/// Global instance for the product use case.
late final ProductUseCase productUseCase;

/// Global instance for the activity use case.
late final ActivityUseCase activityUseCase;

/// Global instance for the user use case.
late final UserUseCase userUseCase;

/// Global instance for the settings use case.
late final SettingsUseCase settingsUseCase;

/// Creates the database, storages, repositories and use cases of the app.
void initializeDependencies() {
  // Local database
  final database = AppDatabase();

  // App storage
  final secureStorage = newSecureStorage();
  final sharedPreferencesStorage = newSharedPreferencesStorage();

  // Repositories
  final authenticationRepository = newAuthenticationRepository(secureStorage);
  final productRepository = newProductRepository(secureStorage);
  final activityRepository = newActivityRepository(database);
  final userRepository = newUserRepository(secureStorage);
  final settingsRepository = newSettingsRepository(sharedPreferencesStorage);

  // Use cases
  authenticationUseCase = newAuthenticationUseCase(authenticationRepository);
  productUseCase = newProductUseCase(productRepository);
  activityUseCase = newActivityUseCase(activityRepository);
  userUseCase = newUserUseCase(userRepository);
  settingsUseCase = newSettingsUseCase(settingsRepository);
}
