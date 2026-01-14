import 'package:flutter/foundation.dart';

/// Central logging utility for the application.
///
/// Provides consistent logging across the app with different log levels.
/// In debug mode, logs are printed to console. In release mode, minimal output
/// (documented for future Sentry integration).
class Logger {
  const Logger._();

  /// Debug logs (verbose, development only)
  void d(String message) {
    if (kDebugMode) {
      debugPrint('[DEBUG] $message');
    }
  }

  /// Info logs (general information)
  void i(String message) {
    if (kDebugMode) {
      debugPrint('[INFO] $message');
    }
  }

  /// Warning logs (potential issues)
  void w(String message) {
    if (kDebugMode) {
      debugPrint('[WARN] $message');
    }
  }

  /// Error logs (errors with optional exception)
  void e(String message, {Object? error, StackTrace? stackTrace}) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message');
      if (error != null) {
        debugPrint('  Error: $error');
      }
      if (stackTrace != null) {
        debugPrint('  StackTrace: $stackTrace');
      }
    }
    // TODO: In release mode, send to Sentry
  }
}

/// Global logger instance
const log = Logger._();
