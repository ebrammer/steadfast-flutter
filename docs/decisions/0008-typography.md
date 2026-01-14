# Decision 0008: Typography

**Status**: Initial Implementation  
**Date**: 2025-01-27  
**Decision**: Use system fonts initially; plan for custom fonts later

## Rationale

- System fonts work immediately without asset management
- Good default appearance on all platforms
- Custom fonts can be added later without breaking changes

## Current Implementation

- Typography tokens use system font families
- Font sizes, weights, and line heights defined in tokens
- Semantic text styles map to system fonts

## Future Plan

- Add custom font assets when design is finalized
- Update typography tokens to reference custom fonts
- Semantic layer remains unchanged

## Implementation

- Tokens: `lib/ui/tokens/t_typography.dart`
- Base: `lib/ui/base/b_text.dart`
- Semantic: `lib/ui/semantic/s_text.dart`
