# Offline-First Architecture

## Overview

The application follows an offline-first architecture where local data is the source of truth for the UI, and remote sync provides eventual consistency.

## Principles

1. **Local is Source of Truth**: UI always reads from local database
2. **Offline Capable**: App works fully offline
3. **Eventual Consistency**: Remote sync happens asynchronously
4. **Optimistic Updates**: UI updates immediately, sync happens in background

## Data Flow

```
User Action → Local DB (immediate) → UI Update
                    ↓
              Sync Queue
                    ↓
            Remote Sync (async)
```

## Sync Triggers

1. **App Start**: Sync on application launch
2. **Foreground**: Sync when app comes to foreground
3. **Manual**: User-triggered sync
4. **Background**: Background sync (future implementation)

## Conflict Strategy

**Status**: Not yet decided. Options:

### Option A: Last-Write-Wins
- Simpler implementation
- May lose data if conflicts occur
- Good for single-user scenarios

### Option B: Merge Strategy
- More complex implementation
- Preserves more data
- Good for collaborative scenarios

**Decision**: To be made in Phase 2

## Data Model

### IDs
- **Local IDs**: UUIDs generated client-side
- **Remote IDs**: Server-assigned IDs (when synced)
- **Mapping**: Maintain mapping between local and remote IDs

### Timestamps
- **Created At**: Local timestamp (UTC)
- **Updated At**: Local timestamp (UTC), updated on sync
- **Synced At**: Timestamp of last successful sync

### Versioning
- **Version Field**: Optional version number for conflict detection
- **ETags**: Optional ETags for HTTP-based sync

## Queue/Outbox Pattern

### Outbox Table
- Stores pending changes (create, update, delete)
- Processed during sync
- Cleared after successful sync

### Queue Processing
1. Read from outbox
2. Attempt sync to remote
3. Mark as synced on success
4. Retry on failure (with backoff)

## Encryption Boundary

**Status**: Documented, not implemented

### Approach: Repository Decorator
- Encryption happens at repository layer
- Transparent to domain layer
- Encrypt before storing locally
- Decrypt when reading

### Implementation (Future)
- Repository decorator pattern
- Encryption keys managed securely
- Field-level or record-level encryption

## Implementation Status

- **Current**: Local database only, no sync
- **Planned**: Sync implementation in Phase 2
- **Documentation**: This document guides future implementation

## References

- See [Sync Strategy](./sync.md) for detailed sync implementation
- See [Encryption](./encryption.md) for encryption details
