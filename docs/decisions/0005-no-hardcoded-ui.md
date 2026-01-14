# Decision 0005: No Hardcoded UI Values

**Status**: Locked  
**Date**: 2025-01-27  
**Decision**: Enforce "no hardcoded UI constants" in `lib/ui/**`

## Rationale

- Maintainability: single source of truth for design values
- Consistency: ensures design system is followed
- Theming: easier to support multiple themes later
- Design updates: change tokens, not scattered code

## Enforcement Approach

- All UI values (colors, spacing, radius, typography, shadows, icon sizes, durations) must come from semantic layer
- Use `AppTheme` facade to access semantic values
- Linting rules (analysis_options.yaml) can help catch violations
- Code review process should flag hardcoded values

## Allowed Exceptions

- The number `0` where semantically appropriate (e.g., zero padding)
- Values that are truly algorithmic (e.g., `width / 2`)

## Implementation

- Design system provides `AppTheme` in `lib/ui/semantic/s_theme.dart`
- Components import from semantic layer only
- Base layer maps tokens to Flutter types
- Tokens layer contains primitive values
