import 'package:flutter/material.dart';

/// Design tokens for motion/animation.
///
/// Duration and curve definitions for animations throughout the UI.
class Motion {
  Motion._();

  // Durations (milliseconds)
  static const int durationInstant = 0;
  static const int durationFast = 150;
  static const int durationNormal = 250;
  static const int durationSlow = 350;
  static const int durationSlower = 500;

  // Curves
  static const Curve curveDefault = Curves.easeInOut;
  static const Curve curveEaseIn = Curves.easeIn;
  static const Curve curveEaseOut = Curves.easeOut;
  static const Curve curveEaseInOut = Curves.easeInOut;
  static const Curve curveLinear = Curves.linear;
}
