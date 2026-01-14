import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Steadfast logo icon widget.
class SteadfastLogoIcon extends StatelessWidget {
  const SteadfastLogoIcon({
    super.key,
    required this.size,
    this.color,
  });

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).iconTheme.color ?? Colors.black;

    return SvgPicture.asset(
      'assets/icons/steadfast-logo.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        iconColor,
        BlendMode.srcIn,
      ),
      semanticsLabel: 'Steadfast Logo',
    );
  }
}

/// Bible icon widget.
///
/// Supports regular, fill, and duotone weights.
class BibleIcon extends StatelessWidget {
  const BibleIcon({
    super.key,
    required this.size,
    this.color,
    this.weight,
    this.duotoneSecondaryColor,
    this.duotoneSecondaryOpacity = 0.4,
  });

  final double size;
  final Color? color;
  final String? weight;
  final Color? duotoneSecondaryColor;
  final double duotoneSecondaryOpacity;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).iconTheme.color ?? Colors.black;

    if (weight == 'duotone') {
      return SvgPicture.asset(
        'assets/icons/bible-duotone.svg',
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(
          iconColor,
          BlendMode.srcIn,
        ),
        semanticsLabel: 'Bible',
      );
    }

    if (weight == 'fill') {
      return SvgPicture.asset(
        'assets/icons/bible-fill.svg',
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(
          iconColor,
          BlendMode.srcIn,
        ),
        semanticsLabel: 'Bible Fill',
      );
    }

    return SvgPicture.asset(
      'assets/icons/bible-regular.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        iconColor,
        BlendMode.srcIn,
      ),
      semanticsLabel: 'Bible',
    );
  }
}

/// Bible fill icon widget.
class BibleFillIcon extends StatelessWidget {
  const BibleFillIcon({
    super.key,
    required this.size,
    this.color,
  });

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).iconTheme.color ?? Colors.black;

    return SvgPicture.asset(
      'assets/icons/bible-fill.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        iconColor,
        BlendMode.srcIn,
      ),
      semanticsLabel: 'Bible Fill',
    );
  }
}

/// Blank icon widget.
///
/// Used for game blank spaces.
class BlankIcon extends StatelessWidget {
  const BlankIcon({
    super.key,
    required this.size,
    this.color,
  });

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).iconTheme.color ?? Colors.black;

    return SvgPicture.asset(
      'assets/icons/blank.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        iconColor,
        BlendMode.srcIn,
      ),
      semanticsLabel: 'Blank',
    );
  }
}