# Decision 0002: Routing

**Status**: Locked  
**Date**: 2025-01-27  
**Decision**: Use go_router for navigation

## Rationale

- Declarative routing with type-safe navigation
- Deep linking support
- URL-based navigation (web-ready)
- Nested routing support

## Implementation

- Router configuration in `lib/ui/routing/router.dart`
- Route definitions in `lib/ui/routing/routes.dart`
- Screens are "dumb" components that compose UI elements

## References

- [go_router Documentation](https://pub.dev/packages/go_router)
