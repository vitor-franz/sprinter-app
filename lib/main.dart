import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sprinter/core/build_flags.dart';
import 'package:sprinter/core/logger.dart';
import 'package:sprinter/infrastructure/infrastructure.dart';
import 'package:sprinter/infrastructure/presentation/app_state.dart';
import 'package:sprinter/infrastructure/presentation/routes.dart';
import 'package:sprinter/infrastructure/presentation/theme.dart';
import 'package:sprinter/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Without baseURL every request fails as "no connection".
  if (BuildFlags.baseURL.isEmpty) {
    logger.w(
      'baseURL is not set; requests will fail. Run with '
      '--dart-define=baseURL=http://<host>:<port>',
    );
  }

  FlutterNativeSplash.preserve(widgetsBinding: WidgetsBinding.instance);

  initializeDependencies();

  // The splash stays until the saved user and settings are loaded, so the app
  // opens directly on the right screen, language and theme.
  final appState = AppState();
  await (appState.loadUser(), appState.loadSettings()).wait;

  final router = createRouter(
    initialLocation: appState.user != null ? AppRoutes.home : AppRoutes.login,
  );

  runApp(
    ChangeNotifierProvider.value(
      value: appState,
      child: SprinterApp(router: router),
    ),
  );

  // Only after runApp, so the first frame is already the app's.
  FlutterNativeSplash.remove();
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
      themeMode: switch (appState.theme) {
        .system => ThemeMode.system,
        .light => ThemeMode.light,
        .dark => ThemeMode.dark,
      },
      locale: switch (appState.language) {
        final language? => Locale(language.code),
        null => null,
      },
      theme: lightTheme,
      darkTheme: darkTheme,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
