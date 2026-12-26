import 'package:material_ui/material_ui.dart';

/// Font family for body text, set as the default of both themes.
const bodyFontFamily = 'Inter';

/// Serif font family for headings and the wordmark.
const headingFontFamily = 'Fraunces';

/// Light theme for the application ("Trilha": paper, forest green and
/// terracotta).
///
/// [ColorScheme.tertiary] is the rewards color (leaves, prizes) and the focus
/// accent of the fields; [ColorScheme.tertiaryFixedDim] is its lighter shade,
/// for use on the primary color.
final lightTheme = _buildTheme(
  background: const Color(0xFFF4EFE4),
  colorScheme: const .light(
    brightness: .light,
    primary: Color(0xFF1F5A3D),
    onPrimary: Color(0xFFF4EFE4),
    secondary: Color(0xFFE3EBE4),
    onSecondary: Color(0xFF1F5A3D),
    tertiary: Color(0xFFB0551F),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFF6E1D3),
    onTertiaryContainer: Color(0xFF7A3A12),
    tertiaryFixedDim: Color(0xFFF0A57A),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFFBF8F1),
    onSurface: Color(0xFF1E2A22),
    onSurfaceVariant: Color(0xFF5A665D),
    outline: Color(0xFFB8B8AE),
    outlineVariant: Color(0xFFD8D4C8),
  ),
);

/// Dark theme for the application ("Trilha noturna": deep forest, cream text,
/// lighter green and terracotta so they keep their contrast).
final darkTheme = _buildTheme(
  background: const Color(0xFF111814),
  colorScheme: const .dark(
    brightness: .dark,
    primary: Color(0xFF8FCBA6),
    onPrimary: Color(0xFF0F2A1C),
    secondary: Color(0xFF23332A),
    onSecondary: Color(0xFFEFE9DC),
    tertiary: Color(0xFFE89A6B),
    onTertiary: Color(0xFF2B1406),
    tertiaryContainer: Color(0xFF3A2418),
    onTertiaryContainer: Color(0xFFF3C4A6),
    tertiaryFixedDim: Color(0xFFF0A57A),
    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),
    surface: Color(0xFF18221C),
    onSurface: Color(0xFFEFE9DC),
    onSurfaceVariant: Color(0xFFA9B3A9),
    outline: Color(0xFF4A574E),
    outlineVariant: Color(0xFF2C3830),
  ),
);

/// Builds a theme with the given colors. Everything else, such as fonts and text
/// styles, is the same in the light and dark themes.
ThemeData _buildTheme({
  required Color background,
  required ColorScheme colorScheme,
}) {
  return ThemeData(
    brightness: colorScheme.brightness,
    fontFamily: bodyFontFamily,
    scaffoldBackgroundColor: background,
    colorScheme: colorScheme,
    textTheme: _textTheme,
  );
}

/// Text styles of the app: titles in Fraunces, the rest in Inter. Styles not
/// listed here, such as [TextTheme.bodyMedium], keep Material's defaults.
const _textTheme = TextTheme(
  displayMedium: TextStyle(
    fontFamily: headingFontFamily,
    fontSize: 44,
    fontWeight: .w400,
    height: 1.05,
    letterSpacing: -0.9,
  ),
  headlineSmall: TextStyle(
    fontFamily: headingFontFamily,
    fontSize: 24,
    fontWeight: .w600,
    height: 1.1,
    letterSpacing: 0.25,
  ),
  titleLarge: TextStyle(
    fontFamily: headingFontFamily,
    fontSize: 20,
    fontWeight: .w600,
    height: 1.43,
    letterSpacing: 0.25,
  ),
  titleSmall: TextStyle(
    fontSize: 15,
    fontWeight: .w600,
    height: 1.43,
    letterSpacing: 0.25,
  ),
  bodySmall: TextStyle(fontSize: 13, height: 1.43, letterSpacing: 0.25),
  labelLarge: TextStyle(
    fontSize: 14,
    fontWeight: .w600,
    height: 1.43,
    letterSpacing: 0.25,
  ),
  labelMedium: TextStyle(
    fontSize: 12,
    fontWeight: .w600,
    height: 1.43,
    letterSpacing: 1.4,
  ),
  labelSmall: TextStyle(
    fontSize: 11,
    fontWeight: .w600,
    height: 1.43,
    letterSpacing: 0.25,
  ),
);
