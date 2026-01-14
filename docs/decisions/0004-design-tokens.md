# Decision 0004: Design Tokens Source

**Status**: Locked  
**Date**: 2025-01-27  
**Decision**: Use Dart-only token files (not JSON)

## Rationale

- Type safety at compile time
- No runtime parsing overhead
- Better IDE support and autocomplete
- Easier refactoring
- Direct integration with Flutter types

## Implementation

- Tokens defined in `lib/ui/tokens/` as Dart files
- Three-layer system: tokens → base → semantic
- No hardcoded UI values in `lib/ui/**` code

## References

- See [Design System Architecture](./architecture/design-system.md)
