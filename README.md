# Steadfast: Faith

A Flutter app helping Christians walk with God through prayer, journaling, and scripture memorization.

## Project Structure

This project follows a strict clean architecture with:
- **Domain layer**: Pure Dart business logic
- **Data layer**: Repositories, local SQLite database, remote Supabase sync
- **Application layer**: Riverpod state management
- **UI layer**: Token-first design system with semantic theming

## Getting Started

See [docs/checklist.md](docs/checklist.md) for step-by-step setup instructions.

## Architecture

- **State Management**: Riverpod
- **Routing**: go_router
- **Database**: Drift (SQLite)
- **Design System**: Three-layer tokens → base → semantic
- **Offline-First**: Local database is source of truth, Supabase for sync
