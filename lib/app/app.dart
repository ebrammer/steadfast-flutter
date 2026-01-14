import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/screens/home_screen.dart';
import 'package:steadfast_flutter/ui/theme/theme_adapter.dart';

/// Root app widget.
///
/// This widget is wrapped by ProviderScope in bootstrap.dart.
/// Router and theme will be added in later steps.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Steadfast: Faith',
      theme: ThemeAdapter.createTheme(),
      darkTheme: ThemeAdapter.createTheme(brightness: Brightness.dark),
      themeMode: ThemeMode.system, // Respects system dark mode setting
      home: const HomeScreen(),
    );
  }
}
