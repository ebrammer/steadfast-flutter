# Steadfast: Faith - Setup Checklist

This checklist guides the step-by-step setup of the Steadfast: Faith Flutter application with strict architecture and token-first design system.

**App Purpose**: A Flutter app helping Christians walk with God through prayer, journaling, and scripture memorization.

## Phase 1: Foundation

### 1.0 Project Bootstrap
- [x] [1.0 Project Bootstrap](./steps/phase-1/1.0-project-bootstrap.md)
  - Platform Support: Configured for iOS and Android only (removed web, linux, macos, windows)
  - App Identity: Display Name "Steadfast: Faith", Bundle ID `com.syllabi.steadfastprayer` (matches original project)
  - iOS Setup: Created Podfile, ran `pod install`, fixed Info.plist (NSBonjourServices, NSLocalNetworkUsageDescription)
  - Project Description: Updated to reflect app purpose (prayer, journaling, scripture memorization)

### 1.1 Repo Structure
- [x] [1.1 Repo Structure](./steps/phase-1/1.1-repo-structure.md)

### 1.2 Linting & Guardrails
- [x] [1.2 Linting & Guardrails](./steps/phase-1/1.2-linting-guardrails.md)

### 1.3 Env/Secrets
- [x] [1.3 Env/Secrets](./steps/phase-1/1.3-env-secrets.md)

### 1.4 Dependencies
- [x] [1.4 Dependencies](./steps/phase-1/1.4-dependencies.md)
  - Core: flutter_riverpod, go_router, drift, flutter_dotenv, path_provider, path
  - Backend: supabase_flutter (for future sync implementation)
  - Security: flutter_secure_storage, encrypt, crypto
  - Storage: shared_preferences
  - Notifications: flutter_local_notifications, timezone
  - Utilities: uuid, intl, collection, equatable, package_info_plus
  - Dev: build_runner, drift_dev (for code generation)

### 1.5 Bootstrap Layer
- [x] [1.5 Bootstrap Layer](./steps/phase-1/1.5-bootstrap-layer.md)
  - Created bootstrap system: loads .env, initializes logging, wraps app with Riverpod ProviderScope
  - Created App widget as root widget
  - Updated main.dart to call bootstrap
  - Database initialization placeholder added (will be implemented in step 1.12)
  - Logging utility created (minimal implementation for bootstrap needs)

### 1.6 Logging
- [x] [1.6 Logging](./steps/phase-1/1.6-logging.md)
  - Created central logging utility with log.d(), log.i(), log.w(), log.e() methods
  - Debug mode: prints to console with full details
  - Release mode: minimal/no output (TODO for future Sentry integration)
  - Error logging supports optional error and stackTrace parameters
  - Architecture documentation complete

### 1.7 Design System (Tokens/Base/Semantic)
- [ ] [1.7 Design System](./steps/phase-1/1.7-design-system.md)

### 1.8 Router Setup
- [ ] [1.8 Router Setup](./steps/phase-1/1.8-router-setup.md)

### 1.9 UI Barrel Imports
- [ ] [1.9 UI Barrel Imports](./steps/phase-1/1.9-ui-barrel-imports.md)

### 1.10 Component Primitives
- [ ] [1.10 Component Primitives](./steps/phase-1/1.10-component-primitives.md)

### 1.11 Dumb Screens
- [ ] [1.11 Dumb Screens](./steps/phase-1/1.11-dumb-screens.md)

### 1.12 Data Layer Shells
- [ ] [1.12 Data Layer Shells](./steps/phase-1/1.12-data-layer-shells.md)

### 1.13 GitHub Auto-Commit Scripts
- [ ] [1.13 GitHub Auto-Commit Scripts](./steps/phase-1/1.13-github-auto-commit.md)

### 1.14 Testing Placeholders
- [ ] [1.14 Testing Placeholders](./steps/phase-1/1.14-testing-placeholders.md)

### 1.15 Offline-First & Sync Docs
- [ ] [1.15 Offline-First & Sync Docs](./steps/phase-1/1.15-offline-first-sync-docs.md)

## Phase 2: Implementation (Later)

- [ ] Feature implementation
- [ ] Sync logic implementation
- [ ] Testing implementation
- [ ] Performance optimization
- [ ] Production readiness

---

**Status**: Phase 1 in progress  
**Last Updated**: 2025-01-27
