// TODO: migrate to package:material_ui once the Flutter 3.47+ deprecation is handled.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/infrastructure/app_state.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';
import 'package:sprinter/l10n/app_localizations.dart';

Future<void> main() async {
  // Initializes widget binding before running the app
  WidgetsFlutterBinding.ensureInitialized();

  // Add native splash screen
  FlutterNativeSplash.preserve(widgetsBinding: WidgetsBinding.instance);

  // Initialize use cases
  initialize();

  // The splash stays until the saved user is loaded, so the app opens
  // directly on the right screen.
  final appState = AppState();
  await appState.loadUser();

  final router = createRouter(
    initialLocation: appState.user != null ? AppRoutes.home : AppRoutes.login,
  );

  // Remove native splash screen
  FlutterNativeSplash.remove();

  runApp(
    ChangeNotifierProvider.value(
      value: appState,
      child: SprinterApp(router: router),
    ),
  );
}

/// Root widget of the application.
class SprinterApp extends StatelessWidget {
  /// Standard constructor.
  const SprinterApp({super.key, required this.router});

  /// Router of the application.
  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Sprinter',
      themeMode: appState.theme,
      theme: lightTheme,
      darkTheme: darkTheme,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        // TODO: use GlobalMaterialLocalizations from package:material_ui.
        // ignore: deprecated_member_use
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        // TODO: use GlobalCupertinoLocalizations from package:cupertino_ui.
        // ignore: deprecated_member_use
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
