# Decision 0010: Testing Strategy

**Status**: Planned  
**Date**: 2025-01-27  
**Decision**: Unit tests + Golden tests (widget tests)

## Rationale

- Unit tests for domain logic and utilities
- Golden tests for UI consistency and regression detection
- Comprehensive coverage ensures maintainability

## Implementation Status

- **Current**: Placeholder structure and documentation
- **Planned**: Full implementation in Phase 2

## Structure

- `test/domain/` - Unit tests for domain layer
- `test/ui/` - Golden tests for UI components
- `test/data/` - Repository and adapter tests

## Tools

- `flutter_test` for unit and widget tests
- `golden_toolkit` for golden test support (planned)

## References

- [Flutter Testing Documentation](https://docs.flutter.dev/testing)
- See [Testing Architecture](./architecture/testing.md)
