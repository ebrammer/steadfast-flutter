import 'package:flutter/material.dart';

/// Design tokens for shadows.
///
/// Shadow definitions for elevation and depth throughout the UI.
class ShadowTokens {
  ShadowTokens._();

  static const BoxShadow none = BoxShadow(
    color: Colors.transparent,
    offset: Offset.zero,
    blurRadius: 0,
    spreadRadius: 0,
  );

  static const BoxShadow sm = BoxShadow(
    color: Color(0x0A000000), // 4% opacity
    offset: Offset(0, 1),
    blurRadius: 2,
    spreadRadius: 0,
  );

  static const BoxShadow md = BoxShadow(
    color: Color(0x14000000), // 8% opacity
    offset: Offset(0, 2),
    blurRadius: 4,
    spreadRadius: 0,
  );

  static const BoxShadow lg = BoxShadow(
    color: Color(0x1F000000), // 12% opacity
    offset: Offset(0, 4),
    blurRadius: 8,
    spreadRadius: 0,
  );

  static const BoxShadow xl = BoxShadow(
    color: Color(0x29000000), // 16% opacity
    offset: Offset(0, 8),
    blurRadius: 16,
    spreadRadius: 0,
  );

  static const BoxShadow xxl = BoxShadow(
    color: Color(0x33000000), // 20% opacity
    offset: Offset(0, 16),
    blurRadius: 24,
    spreadRadius: 0,
  );
}
