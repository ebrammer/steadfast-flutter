# Button System Documentation

## Overview

The button system provides a comprehensive, flexible set of button components with consistent styling, state management, and behavior across the application.

## Architecture

### Core Components

1. **`Button`** - Base text button class with variant support
2. **`ButtonIcon`** - Icon-only button with full state management
3. **Variant System** - Type-safe enum (`Variant`) for button styles

### Variant Types

The `Variant` enum (defined in `button.dart`) provides four button styles:

- **`primary`** - Prominent actions with primary-colored background
- **`secondary`** - Less prominent actions with gray background  
- **`tertiary`** - Subtle actions with transparent background
- **`outline`** - Transparent background with border

### Button Classes

- **`Button`** - Base class, can be used directly with `variant` parameter
- **`ButtonPrimary`** - Extends `Button`, overrides style for primary variant
- **`ButtonSecondary`** - Extends `Button`, overrides style for secondary variant
- **`ButtonTertiary`** - Standalone tertiary button (uses TextButton)
- **`ButtonIcon`** - Icon-only button supporting all variants

## Features

### State Management

- **Selected** - Toggle/selected state with custom colors and weights
- **Disabled** - Proper opacity and interaction blocking
- **Loading** - Spinner overlay with disabled interaction
- **Hover/Focus/Pressed** - Material Design state feedback

### Visual Properties

- **Icon Weight** - Regular, fill, duotone styles
- **Selected Weight** - Independent weight control when selected
- **Colors** - Variant-specific defaults, fully customizable
- **Backgrounds** - Variant defaults, custom backgrounds supported
- **Borders** - Outline variant includes border support
- **Border Radius** - Variant-specific (rounded for primary/secondary/outline, circular for tertiary)

### Interaction

- **Haptics** - Medium impact haptic feedback on tap (default)
- **Tooltips** - Optional tooltip support for icon buttons
- **Accessibility** - Full semantic labels and ARIA support

## Usage

### Barrel Imports

Use the barrel file for cleaner imports:

```dart
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
```

This exports:
- `Button`
- `ButtonIcon`
- `ButtonPrimary`
- `ButtonSecondary`
- `ButtonTertiary`
- `Variant` enum

### Text Buttons

```dart
// Using base Button with variant
Button(
  label: 'Save',
  onPressed: () {},
  variant: Variant.primary,
)

// Using specific button class
ButtonPrimary(
  label: 'Create',
  onPressed: () {},
  isLoading: true,
  hasContent: true,
)
```

### Icon Buttons

```dart
ButtonIcon(
  token: IconToken.actionAdd,
  onPressed: () {},
  variant: Variant.secondary,
  tooltip: 'Add item',
)
```

### Text + Icon Buttons

Use Flutter's built-in `.icon()` constructors with `AppIcon`:

```dart
FilledButton.icon(
  onPressed: () {},
  icon: AppIcon(token: IconToken.actionAdd, size: IconSize.sm),
  label: Text('Add'),
  style: ButtonStyle(...),
)
```

### Selected State

```dart
ButtonIcon(
  token: IconToken.stateFavorite,
  onPressed: () {},
  selected: isFavorite,
  selectedIconColor: ThisColor.red500,
  selectedWeight: 'fill',
)
```

### Destructive Actions

```dart
ButtonIcon(
  token: IconToken.actionDelete,
  onPressed: () {},
  isDestructive: true, // Uses error color
)
```

## Variant Behavior

### Primary
- Background: Primary color (`buttonPrimary`)
- Icon/Text: `onPrimary` (white/light)
- Border Radius: Rounded (`Radius.md`)
- Use: Main actions (Create, Save, Submit)

### Secondary
- Background: Gray (`buttonSecondary` = `surfaceContainer`)
- Icon/Text: `onSurface`
- Border Radius: Rounded (`Radius.md`)
- Use: Secondary actions (Add, Edit)

### Tertiary
- Background: Transparent
- Icon/Text: Muted by default (`buttonTertiaryIcon` = 70% opacity)
- Icon/Text (selected): Active (`buttonTertiaryIconActive` = primary)
- Border Radius: Circular (`Radius.circle`)
- Use: Subtle actions, toolbars, toggles

### Outline
- Background: Transparent
- Border: `buttonOutlineBorder` (1px)
- Icon/Text: `onSurface`
- Border Radius: Rounded (`Radius.md`)
- Use: Alternative to tertiary with border emphasis

## Form Components

### FormActionBar

Reusable bottom action bar for forms:

```dart
FormActionBar(
  leftActions: [
    ButtonIcon(token: IconToken.actionAdd, ...),
  ],
  onCancel: () => Navigator.pop(context),
  onPrimary: handleSave,
  primaryLabel: 'Save',
  primaryLoading: isLoading,
  primaryDisabled: !isValid,
)
```

## Migration Notes

### Deprecated Components

- **`ButtonIconSecondary`** - Use `ButtonIcon` with `variant: Variant.secondary`
- **`ButtonIconTertiary`** - Use `ButtonIcon` with `variant: Variant.tertiary`

### Best Practices

1. **Use barrel imports** - Import from `buttons.dart` for multiple button types
2. **Build semantic components** - Create domain-specific buttons (e.g., `ButtonToolbarTop`) that use base components
3. **Variant over classes** - Prefer `Button` with `variant` parameter for flexibility
4. **Explicit over implicit** - Set `selectedWeight`, `selectedIconColor` explicitly when needed

## Related Documentation

- [Button Icon Semantic Patterns](./button-icon-semantic-patterns.md) - Detailed variant patterns
- [Component Primitives](./steps/phase-1/1.10-component-primitives.md) - Component architecture
