import 'package:go_router/go_router.dart';
import 'package:sprinter/infrastructure/presentation/features/activities/new/screen.dart';
import 'package:sprinter/infrastructure/presentation/features/activities/screen.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/login/screen.dart';
import 'package:sprinter/infrastructure/presentation/features/authentication/register/screen.dart';
import 'package:sprinter/infrastructure/presentation/features/home/screen.dart';
import 'package:sprinter/infrastructure/presentation/features/products/screen.dart';
import 'package:sprinter/infrastructure/presentation/features/profile/screen.dart';
import 'package:sprinter/infrastructure/presentation/shared/layout/shell.dart';

/// Store the routes for the application.
abstract final class AppRoutes {
  /// Defines the route for the Login Screen.
  static const login = '/login';

  /// Defines the route for the Register Screen, opened over the login (push
  /// it). Returns the registered email (a [String]) when the account was created
  /// but the user still has to log in.
  static const register = '/register';

  /// Defines the route for the Home Screen (first tab of the bottom navigation).
  static const home = '/home';

  /// Defines the route for the Activities Screen (second tab).
  static const activities = '/activities';

  /// Defines the route for the New Activity Screen, opened over the main
  /// sections (push it).
  static const newActivity = '/new-activity';

  /// Defines the route for the Products Screen, the store (third tab).
  static const products = '/products';

  /// Defines the route for the Profile Screen (fourth tab).
  static const profile = '/profile';
}

/// Creates the router for the application, starting at [initialLocation].
GoRouter createRouter({required String initialLocation}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, _) => const RegisterScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (_, _) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.activities,
                builder: (_, _) => const ActivitiesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.products,
                builder: (_, _) => const ProductsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (_, _) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.newActivity,
        builder: (_, _) => const NewActivityScreen(),
      ),
    ],
  );
}
