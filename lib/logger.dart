import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// App-wide logger.
final logger = Logger(filter: _AppLogFilter());

/// Logs in debug and profile builds, never in release.
///
/// The package's default filter only logs when asserts run (debug), so a
/// `--profile` run on a device printed nothing at all.
class _AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    if (kReleaseMode) {
      return false;
    }

    return event.level >= level!;
  }
}
