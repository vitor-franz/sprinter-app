/// Represents the languages available in the application.
enum Language {
  /// Represents the portuguese language.
  portuguese,

  /// Represents the english language.
  english,

  /// Represents the spanish language.
  spanish;

  /// The ISO 639-1 code of the language, without region: the translations
  /// are language-only.
  String get code => switch (this) {
    .portuguese => 'pt',
    .english => 'en',
    .spanish => 'es',
  };

  /// Returns the [Language] with the given [code], or null when the app
  /// doesn't support it.
  static Language? fromCode(String code) {
    for (final language in values) {
      if (language.code == code) {
        return language;
      }
    }

    return null;
  }
}

/// Represents the themes available in the application.
enum ThemePreference {
  /// Represents the same theme as the user's system.
  system,

  /// Represents the light theme.
  light,

  /// Represents the dark theme.
  dark,
}
