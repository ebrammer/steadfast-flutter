# Glossary

> **Purpose:** Terms and their meanings

**Adapter Layer**: Layer that maps primitives to Material Design ThemeData/ColorScheme (`lib/ui/adapter/`)

**Allowed imports**: Permitted import relationships between layers (e.g., UI may import application, semantic, domain; Application may import repositories, domain)

**Arbitrary values**: Hardcoded styling values that bypass tokens (e.g., `EdgeInsets.all(16)`, raw hex colors) - forbidden in the architecture

**Base Layer**: Reusable roles that map primitives to Flutter types (`lib/ui/base/`)

**Bootstrap**: Initialization system that loads environment variables, initializes logging, and sets up services before the app starts

**Component state**: Temporary UI state (modal open, draft text) that lives in Flutter widgets, not persisted

**Components**: Reusable UI building blocks located in `lib/ui/components/`

**CRUD**: Create, Read, Update, Delete - the four basic database operations

**DAOs**: Data Access Objects - Drift's generated classes that provide type-safe database queries

**Data layer**: Repositories, local SQLite database, remote Supabase client (`lib/data/`)

**Definition of Done**: Checklist criteria for feature completion: works offline, app restart retains state, no forbidden imports, tokens-only styling, tests exist

**Deletion log**: Table that tracks soft-deleted records for sync purposes

**Domain layer**: Pure Dart business logic, models, and repository interfaces (`lib/domain/`)

**Drift**: Type-safe SQLite database library for Flutter that uses code generation

**Forbidden imports**: Disallowed import relationships (e.g., UI must not import data layer directly, domain must not import Flutter)

**go_router**: Declarative routing library for Flutter that handles navigation and deep linking

**Hardcoded values**: UI constants not sourced from the design system (forbidden - must use semantic layer)

**LWW**: Last Write Wins - a conflict resolution strategy for sync operations

**Migration**: Database schema changes applied sequentially via migration files in `lib/data/local/sqlite/migrations/`

**Offline-first**: Architecture principle where SQLite is the source of truth and the app works without network connectivity

**Primitives Layer**: Raw scale values (colors, spacing, typography, etc.) located in `lib/ui/primitives/`

**Provider**: Riverpod's reactive state container that holds and provides data to widgets

**Repository**: Data access layer that handles database operations, transactions, and data mapping, located in `lib/data/repositories/`

**RLS**: Row Level Security - Supabase policy mechanism that enforces data access rules (e.g., createdby = auth.uid())

**Riverpod**: State management library used for dependency injection and reactive state management

**Schema**: Database structure including tables, columns, indexes, and relationships

**Semantic Layer**: UI intent - meaningful, context-aware design values (`lib/ui/semantic/`)

**Soft delete**: Deletion strategy that marks records as deleted rather than removing them, tracked in deletion log

**Source of truth**: The authoritative data store - SQLite is the source of truth, Supabase is a replica/sync courier

**SQLite**: Local, durable database that stores all app data on the device and serves as the authoritative data source

**Supabase**: Backend service used for user authentication, data synchronization, and backup

**Sync**: Process of synchronizing data between local SQLite database and Supabase cloud storage

**Sync boundary**: Separation layer that handles push/pull operations without UI coupling

**TokenColors**: Primitive color system with all color families and shade scales (`lib/ui/primitives/color.dart`)

**Transaction**: Database operation that groups multiple SQL statements into an atomic unit (all succeed or all fail)

**UI layer**: Screens and components located in `lib/ui/`

**Widget**: Flutter's basic building block for UI - everything in Flutter is a widget
