# Testing Architecture

## Overview

Testing strategy includes unit tests for domain logic and golden tests for UI components. Full implementation is planned for Phase 2.

## Test Structure

```
test/
  domain/          # Unit tests for domain layer
  ui/              # Golden tests for UI components
  data/            # Repository and adapter tests
```

## Unit Tests

- **Location**: `test/domain/`
- **Purpose**: Test pure Dart logic, value objects, utilities
- **Tools**: `flutter_test`
- **Example**: Test domain models, validation logic, calculations

## Golden Tests

- **Location**: `test/ui/`
- **Purpose**: Visual regression testing for UI components
- **Tools**: `flutter_test` + `golden_toolkit` (planned)
- **Example**: Test that components render correctly and match golden files

## Repository Tests

- **Location**: `test/data/`
- **Purpose**: Test repository implementations
- **Tools**: `flutter_test` + mocks
- **Example**: Test CRUD operations, error handling

## Current Status

- **Phase 1**: Structure created, sample unit test exists
- **Phase 2**: Full implementation planned

## Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/domain/example_test.dart

# Update golden files
flutter test --update-goldens
```

## Best Practices

- **Test isolation**: Each test should be independent
- **Mock external dependencies**: Use mocks for repositories, network calls
- **Test edge cases**: Test error conditions, boundary values
- **Keep tests fast**: Unit tests should run quickly
- **Golden file management**: Commit golden files, review changes carefully

## Future Enhancements

- **Integration tests**: End-to-end testing
- **Performance tests**: Benchmark critical paths
- **Coverage reports**: Track test coverage
- **CI/CD integration**: Run tests automatically
