# Decision 0003: Local Database

**Status**: Locked  
**Date**: 2025-01-27  
**Decision**: Use Drift (formerly Moor) for SQLite

## Rationale

- Type-safe database access with code generation
- Reactive queries with Stream support
- Strong typing and compile-time safety
- Excellent Flutter integration

## Implementation

- Database schema in `lib/data/local/drift/`
- Migrations handled by Drift
- Repositories use Drift DAOs

## References

- [Drift Documentation](https://drift.simonbinder.eu/)
