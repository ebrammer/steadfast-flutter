# Logging Architecture

## Overview

Central logging utility that provides consistent logging across the application with different log levels and proper handling for debug vs release modes.

## API

```dart
import 'package:steadfast_flutter/core/logging/log.dart';

// Debug logs (verbose, development only)
log.d('Debug message');

// Info logs (general information)
log.i('Info message');

// Warning logs (potential issues)
log.w('Warning message');

// Error logs (errors with optional exception)
log.e('Error message', error: exception, stackTrace: stackTrace);
```

## Implementation

- **Location**: `lib/core/logging/log.dart`
- **Debug Mode**: Prints to console with full details
- **Release Mode**: Minimal output (documented for future Sentry integration)

## Log Levels

1. **Debug (`log.d`)**: Verbose logging for development
2. **Info (`log.i`)**: General information about app flow
3. **Warning (`log.w`)**: Potential issues that don't break functionality
4. **Error (`log.e`)**: Errors that need attention, supports optional `error` and `stackTrace`

## Best Practices

- **Never log secrets**: Never log API keys, tokens, passwords, or sensitive data
- **Structured messages**: Use clear, descriptive messages
- **Error context**: Include relevant context in error logs
- **Stack traces**: Only include stack traces in debug mode

## Future Enhancements

- **Sentry Integration**: Hook into Sentry for error reporting in production
- **Log Levels**: Configurable log levels per environment
- **Log Persistence**: Store logs locally for debugging
- **Remote Logging**: Send critical logs to remote service

## Usage Examples

```dart
// Simple info log
log.i('User logged in');

// Error with exception
try {
  await repository.save(data);
} catch (e, stackTrace) {
  log.e('Failed to save data', error: e, stackTrace: stackTrace);
}

// Warning
if (retryCount > 3) {
  log.w('High retry count: $retryCount');
}
```
