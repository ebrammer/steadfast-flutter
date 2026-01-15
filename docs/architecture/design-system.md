# Design System Architecture

## Overview

The design system follows a four-layer architecture: **Primitives → Adapter → Base → Semantic**. This ensures a single source of truth for all design values and prevents hardcoded UI constants.

## External References

- [Forui Text Field](https://forui.dev/docs/form/text-field)

## Layer Structure

### 1. Primitives Layer (`lib/ui/primitives/`)

Raw scale values defined as Dart constants. These are the "atoms" of the design system.

**Files:**
- `color.dart` - Color palette (all color families with shade scales)
- `space.dart` - Spacing scale (4px, 8px, 12px, etc.)
- `radius.dart` - Border radius scale
- `typography.dart` - Font families, sizes, weights, line heights
- `shadow.dart` - Shadow definitions
- `motion.dart` - Animation durations and curves
- `icon.dart` - Icon sizes
- `border.dart` - Border widths

**Rules:**
- Raw scale values (no Flutter types)
- No semantic meaning (just raw values)
- Platform-agnostic

### 2. Adapter Layer (`lib/ui/adapter/`)

Maps primitives to Material Design ThemeData/ColorScheme. Bridges primitives to Flutter's Material theming system.

**Files:**
- `material_theme_adapter.dart` - Maps primitives to ColorScheme and ThemeData

**Rules:**
- Mentions Material ThemeData / ColorScheme
- Maps primitives to Material Design 3 theming
- Platform-specific (Flutter Material)

### 3. Base Layer (`lib/ui/base/`)

Reusable roles that map primitives to Flutter types (Color, TextStyle, etc.). Provides the bridge between primitives and Flutter widgets.

**Files:**
- `theme.dart` - BaseTheme class that holds base values
- `text.dart` - Text style mappings
- `controls.dart` - Control style mappings

**Rules:**
- Uses Flutter types (Color, TextStyle, etc.)
- Maps primitives to Flutter equivalents
- Reusable roles (not yet semantic)

### 4. Semantic Layer (`lib/ui/semantic/`)

UI intent - meaningful, context-aware design values. This is what UI components actually use.

**Files:**
- `color.dart` - Semantic colors (background, textPrimary, primary, etc.)
- `space.dart` - Semantic spacing (componentPadding, layoutGap, etc.)
- `radius.dart` - Semantic radii (button, card, sheet)
- `text.dart` - Semantic text styles (title, body, caption, etc.)
- `motion.dart` - Semantic motion
- `theme.dart` - AppTheme facade (single access point)

**Rules:**
- Meaningful names (not "color500" but "textPrimary")
- Context-aware (knows what it's for)
- Single access point via `AppTheme`

## File Placement Rules

When deciding where a file belongs:

- **`primitives/`**: Raw scale values (color scales, spacing scales, typography scales, etc.)
- **`adapter/`**: Anything that mentions Material ThemeData / ColorScheme
- **`base/`**: Reusable roles (base text styles, base control styles, etc.)
- **`semantic/`**: UI intent (semantic colors, semantic spacing, semantic text styles that describe purpose)

## Usage

### In Components

```dart
// ✅ CORRECT: Use semantic layer
Container(
  padding: AppTheme.space.cardPadding,
  decoration: BoxDecoration(
    color: AppTheme.color.surface,
    borderRadius: AppTheme.radius.card,
  ),
  child: AppText.title('Hello'),
)

// ❌ WRONG: Hardcoded values
Container(
  padding: EdgeInsets.all(16), // NO!
  decoration: BoxDecoration(
    color: Colors.white, // NO!
    borderRadius: BorderRadius.circular(8), // NO!
  ),
)
```

### Import Strategy

```dart
// In UI components, import from barrel:
import 'package:steadfast_flutter/ui/ui.dart';

// Access via AppTheme:
AppTheme.color.buttonPrimaryBg
AppTheme.space.screenPadding
AppTheme.text.title
```

## Enforcement

- **Linting**: Analysis options should flag hardcoded values where possible
- **Code Review**: Reviewers should check for hardcoded UI values
- **Documentation**: This document serves as reference

## Theming (Future)

The four-layer system makes theming easier:
- Change primitives → affects entire app
- Change adapter mappings → affects Material ColorScheme/ThemeData
- Change base mappings → affects Flutter type conversions
- Change semantic mappings → affects component appearance

## Examples

### Adding a New Color

1. **Primitive**: Add to `primitives/color.dart`
   ```dart
   static const Color accentBlue = Color(0xFF3B82F6);
   ```

2. **Adapter** (if needed): Map to ColorScheme in `adapter/material_theme_adapter.dart`
   ```dart
   // Maps primitives to Material ColorScheme
   ```

3. **Base**: Use directly from primitives (primitives already use Flutter Color types)

4. **Semantic**: Use in `semantic/color.dart`
   ```dart
   static const primary = TokenColors.blue600;
   ```

5. **Usage**: Use in components
   ```dart
   AppTheme.color.primary
   ```
