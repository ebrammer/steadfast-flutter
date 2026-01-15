import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_theme_screen.dart';
import 'package:steadfast_flutter/ui/screens/prayer_create_screen.dart';
import 'package:steadfast_flutter/ui/screens/view_prayer.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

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

  void _navigateToViewPrayer(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const ViewPrayerScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Scaffold(
      backgroundColor: theme.color.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Space.x8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Steadfast: Faith',
                style: theme.text.titlePrimary,
              ),
              const SizedBox(height: Space.x12),
              Button(
                label: 'Create Prayer',
                onPressed: () => _navigateToPrayerCreate(context),
              ),
              const SizedBox(height: Space.x6),
              Button(
                label: 'View Prayer',
                onPressed: () => _navigateToViewPrayer(context),
                variant: Variant.secondary,
              ),
              const SizedBox(height: Space.x6),
              Button(
                label: 'Design System',
                onPressed: () => _navigateToDevTheme(context),
                variant: Variant.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
