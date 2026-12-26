/// This class provides flags from Dart's environment variables (defined via
/// `--dart-define`)
abstract final class BuildFlags {
  /// Base URL used for API requests: the scheme, host and port only. The
  /// `/api` prefix belongs to each request path, not to this value.
  ///
  /// Example:
  /// flutter run --dart-define="baseURL=https://api.example.com"
  ///
  /// If no value is provided, this will default to an empty string.
  static const baseURL = String.fromEnvironment('baseURL');
}
