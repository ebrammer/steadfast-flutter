# Tech Stack

> **Purpose:** Stack layers & responsibilities

## Flutter

- **What it does in the app:** Screens, components, gestures, native APIs, cross-platform UI
- **Plain language:** The framework that builds the mobile app interface and connects to device capabilities for iOS and Android

## Dart (strict)

- **What it does in the app:** Type safety, compile-time checks, code organization
- **Plain language:** The programming language that catches errors before the app runs

## Riverpod

- **What it does in the app:** State management, dependency injection, reactive data flow
- **Plain language:** Stores data that multiple screens need to share and react to, manages app-wide state

## go_router

- **What it does in the app:** Declarative routing, page transitions, navigation, deep linking
- **Plain language:** Handles moving between screens and deep linking

## Design System (Primitives → Adapter → Base → Semantic)

- **What it does in the app:** Colors, spacing, typography, borders, styling values, theme configuration
- **Plain language:** Centralized design system values that control how everything looks, with automatic light/dark mode support

## Drift (SQLite)

- **What it does in the app:** Local, durable data storage, authoritative data source, type-safe database queries
- **Plain language:** The database that stores all app data on the device with compile-time safety

## Repositories

- **What it does in the app:** Data access boundaries, CRUD operations, data mapping, business logic separation
- **Plain language:** The layer that reads from and writes to the database, keeping business logic out of the UI

## Supabase (auth + sync only)

- **What it does in the app:** User authentication, data synchronization, backup
- **Plain language:** Handles user login and keeps data synced across devices

## flutter_secure_storage

- **What it does in the app:** Secure key-value storage, encrypted local storage
- **Plain language:** Provides secure storage for sensitive data like tokens and credentials

## encrypt / crypto

- **What it does in the app:** Encryption, cryptography, secure data handling
- **Plain language:** Provides encryption capabilities for secure data operations

## build_runner

- **What it does in the app:** Code generation for Drift database, Freezed models, JSON serialization
- **Plain language:** Automatically generates boilerplate code to reduce manual work and ensure consistency
