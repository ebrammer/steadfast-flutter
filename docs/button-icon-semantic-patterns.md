# Button Icon Semantic Patterns

**Note:** This document is now superseded by [Button System Documentation](./button-system.md) which covers the complete button system including variants, usage, and best practices.

This document outlines the semantic patterns for icon buttons, to be used when building semantic components directly from `ButtonIcon` instead of using wrapper variants.

## Variant Patterns

### Primary Icon Button
**Status:** Not implemented
**Pattern:**
- `backgroundColor`: `AppTheme.color.buttonPrimary`
- `iconColor`: `AppTheme.color.buttonPrimaryIcon`
- `iconColor` (disabled): `AppTheme.color.buttonPrimaryIconDisabled`
- `borderRadius`: `BorderRadius.circular(Radius.md)`
- `borderRadius`: Rounded (not circular)

### Secondary Icon Button
**Status:** Implemented as `ButtonIconSecondary`
**Pattern:**
- `backgroundColor`: `AppTheme.color.buttonSecondary`
- `iconColor`: `AppTheme.color.buttonSecondaryIcon`
- `iconColor` (disabled): `AppTheme.color.buttonSecondaryIconDisabled`
- `borderRadius`: `BorderRadius.circular(Radius.md)`
- `borderRadius`: Rounded (not circular)
- **Note:** No selected state support

**Example:**
```dart
ButtonIcon(
  token: IconToken.actionAdd,
  onPressed: onPressed,
  backgroundColor: AppTheme.of(context).color.buttonSecondary,
  iconColor: AppTheme.of(context).color.buttonSecondaryIcon,
  borderRadius: BorderRadius.circular(Radius.md),
)
```

### Tertiary Icon Button
**Status:** Implemented as `ButtonIconTertiary`
**Pattern:**
- `backgroundColor`: `AppTheme.color.buttonTertiary` (typically transparent)
- `iconColor`: `AppTheme.color.buttonTertiaryIcon`
- `iconColor` (selected): `AppTheme.color.buttonTertiaryIconActive`
- `iconColor` (disabled): `AppTheme.color.buttonTertiaryIconDisabled`
- `borderRadius`: `BorderRadius.circular(Radius.circle)`
- **Note:** Supports selected state with full parameter passthrough

**Example:**
```dart
ButtonIcon(
  token: IconToken.actionRepeat,
  onPressed: onPressed,
  selected: isSelected,
  backgroundColor: AppTheme.of(context).color.buttonTertiary,
  iconColor: isSelected 
    ? AppTheme.of(context).color.buttonTertiaryIconActive
    : AppTheme.of(context).color.buttonTertiaryIcon,
  borderRadius: BorderRadius.circular(Radius.circle),
)
```

## Recommendation

### For New Semantic Components
Build directly from `ButtonIcon` using the patterns above, similar to `ButtonToolbarTop`. This provides:
- Full flexibility for custom behavior
- No unnecessary abstraction layers
- Clear, explicit configuration
- Easier to understand and maintain

### For Existing Variants
- **ButtonIconTertiary**: Keep if it provides value (selected state logic, parameter passthrough)
- **ButtonIconSecondary**: Consider deprecating in favor of direct `ButtonIcon` usage with documented pattern
- **ButtonIconPrimary**: Not needed - build directly from `ButtonIcon` when needed

### Migration Path
1. Document semantic patterns (this file)
2. For new components, use `ButtonIcon` directly
3. Gradually migrate existing `ButtonIconSecondary` usage to direct `ButtonIcon` calls
4. Keep `ButtonIconTertiary` if it continues to provide value, or migrate to direct usage
