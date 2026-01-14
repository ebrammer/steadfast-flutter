import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:steadfast_flutter/app/app.dart';
import 'package:steadfast_flutter/core/logging/log.dart';

/// Bootstrap function that initializes all services before the app starts.
///
/// Initialization order:
/// 1. Load environment variables (.env file)
/// 2. Initialize logging
/// 3. Initialize database (placeholder - actual setup in step 1.12)
/// 4. Run app with Riverpod ProviderScope
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // 1. Load environment variables (optional - file may not exist yet)
    try {
      await dotenv.load();
      log.i('Environment variables loaded');
    } catch (e) {
      // .env file doesn't exist yet - that's okay during development
      log.w('No .env file found - continuing without environment variables');
    }

    // 2. Logging is already available (static instance)
    log.i('Logging initialized');

    // 3. Database initialization will be added in step 1.12
    // TODO: Initialize Drift database when data layer is set up

    // 4. Run app with Riverpod
    runApp(
      const ProviderScope(
        child: App(),
      ),
    );
  } catch (e, stackTrace) {
    // If bootstrap fails, log error and show error screen
    log.e('Bootstrap failed', error: e, stackTrace: stackTrace);
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Failed to initialize app'),
          ),
        ),
      ),
    );
  }
}
