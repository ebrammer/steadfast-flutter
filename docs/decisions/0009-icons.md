# Decision 0009: Icons

**Status**: Initial Implementation  
**Date**: 2025-01-27  
**Decision**: Use Material Symbols now; plan for custom icons later

## Rationale

- Material Symbols provides comprehensive icon set
- Good default appearance
- Custom icons can be added later without breaking changes

## Current Implementation

- Use `material_symbols_icons` package or Flutter's built-in Material icons
- Icon sizes defined in tokens
- Semantic icon usage through design system

## Future Plan

- Add custom icon assets when needed
- Update icon tokens to reference custom icons
- Semantic layer remains unchanged

## Implementation

- Tokens: `lib/ui/tokens/t_icon.dart`
- Semantic: Access via `AppTheme` for icon sizes
