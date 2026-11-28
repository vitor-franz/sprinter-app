import 'package:go_router/go_router.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/login/login_screen.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/register/register_screen.dart';
import 'package:sprinter/infrastructure/presentation/features/home/home_screen.dart';

/// Store the routes for the application.
abstract class AppRoutes {
  /// Defines the route for the Login Screen. An optional email to fill in can
  /// be passed as `extra` (a [String]).
  static const login = '/login';

  /// Defines the route for the Register Screen.
  static const register = '/register';

  /// Defines the route for the Home Screen.
  static const home = '/home';
}

/// Creates the router for the application, starting at [initialLocation].
GoRouter createRouter({required String initialLocation}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (_, state) {
          final email = state.extra;
          return LoginScreen(initialEmail: email is String ? email : null);
        },
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (_, _) => const HomeScreen(),
      ),
    ],
  );
}
