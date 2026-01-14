# Sync Strategy

## Status

**Documentation Only** - Implementation planned for Phase 2

## Overview

This document describes the planned sync strategy for synchronizing local data with Supabase backend.

## Architecture

### Components

1. **Sync Service**: Orchestrates sync process
2. **Outbox Queue**: Tracks pending changes
3. **Conflict Resolver**: Handles conflicts (strategy TBD)
4. **Sync Adapter**: Supabase-specific sync logic

## Sync Flow

### Initial Sync (App Start)

1. Check last sync timestamp
2. Fetch changes from remote since last sync
3. Apply remote changes to local DB
4. Push local changes to remote
5. Resolve conflicts if any
6. Update sync timestamp

### Incremental Sync

1. Read from outbox (pending local changes)
2. Push changes to remote
3. Pull remote changes since last sync
4. Merge changes
5. Clear outbox on success

## Conflict Resolution

**Strategy**: To be decided (see [Offline-First Architecture](./offline_first.md))

Options:
- Last-write-wins
- Merge strategy
- User prompt

## Error Handling

- **Network Errors**: Retry with exponential backoff
- **Authentication Errors**: Prompt for re-authentication
- **Conflict Errors**: Apply conflict resolution strategy
- **Permanent Failures**: Log and notify user

## Performance

- **Batch Operations**: Sync multiple records in batches
- **Incremental Sync**: Only sync changed records
- **Background Processing**: Don't block UI
- **Rate Limiting**: Respect API rate limits

## Security

- **Authentication**: Use Supabase auth tokens
- **Authorization**: Respect row-level security policies
- **Encryption**: Encrypt sensitive data (see [Encryption](./encryption.md))

## Implementation Plan

1. Create sync service interface
2. Implement outbox queue
3. Implement Supabase sync adapter
4. Add conflict resolution
5. Add error handling and retry logic
6. Add background sync support

## References

- [Offline-First Architecture](./offline_first.md)
- [Supabase Documentation](https://supabase.com/docs)
