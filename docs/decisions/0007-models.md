# Decision 0007: Data Models

**Status**: Planned  
**Date**: 2025-01-27  
**Decision**: Use Freezed + json_serializable + build_runner for models

## Rationale

- Immutable data classes with `copyWith`
- JSON serialization support
- Union types support (sealed classes)
- Code generation ensures consistency

## Implementation Status

- **Current**: Minimal model definitions (basic classes)
- **Planned**: Add Freezed annotations and code generation
- **Timeline**: Phase 2

## Implementation

- Models in `lib/domain/models/`
- Use `@freezed` annotations
- Generate with `flutter pub run build_runner build`

## References

- [Freezed Documentation](https://pub.dev/packages/freezed)
- [json_serializable Documentation](https://pub.dev/packages/json_serializable)
