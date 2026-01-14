import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_theme_screen.dart';
import 'package:steadfast_flutter/ui/screens/prayer_create_screen.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';

/// Home screen.
///
/// Main entry point of the app with navigation to key features.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigateToPrayerCreate(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const PrayerCreateScreen()));
  }

  void _navigateToDevTheme(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const DevThemeScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThisColor.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Space.x8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Steadfast: Faith',
                style: TextStyle(
                  fontSize: FontSize.xl4,
                  fontWeight: FontWeight.w700,
                  color: ThisColor.neutral900,
                ),
              ),
              const SizedBox(height: Space.x12),
              ElevatedButton(
                onPressed: () => _navigateToPrayerCreate(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ThisColor.blue600,
                  foregroundColor: ThisColor.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: Space.x12,
                    vertical: Space.x6,
                  ),
                ),
                child: Text(
                  'Create Prayer',
                  style: TextStyle(
                    fontSize: FontSize.lg,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: Space.x6),
              ElevatedButton(
                onPressed: () => _navigateToDevTheme(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ThisColor.neutral200,
                  foregroundColor: ThisColor.neutral900,
                  padding: EdgeInsets.symmetric(
                    horizontal: Space.x12,
                    vertical: Space.x6,
                  ),
                ),
                child: Text(
                  'Design System',
                  style: TextStyle(
                    fontSize: FontSize.lg,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
