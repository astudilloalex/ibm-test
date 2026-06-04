---
name: Supreme Architecture
description: The foundational architectural guide for the Accrue Frontend Flutter project. Defines the DDD layers, monorepo package structure, and general technology stack rules.
---

# Supreme Architecture Rules

This skill defines the overarching architectural principles of the `accrue_frontend` project. It must be consulted whenever starting a new feature or making architectural decisions.

## 1. Modular Monolith Structure
The project uses a monorepo approach with separate Flutter packages to achieve modularity.
- **Core Packages:** `accrue_core`, `accrue_ui`, `accrue_network`, `accrue_storage`, `app_logging`.
- **Feature Modules:** `auth_module`, `accounting_module`, `dashboard_module`, `subscription_module`, `workspace_module`.
- **App Shell:** `accrue_shell` routing and global navigation.
- **Main App Entry:** `apps/accrue_app` integrates all modules via dependency injection and GoRouter.

When creating a new feature, verify whether it belongs to an existing feature module or requires a new package. Feature packages must not tightly couple to each other; they communicate via interfaces or the application shell where necessary.

## 2. Domain-Driven Design (DDD) Layers
Inside any feature module (`lib/src/`), the code must rigorously adhere to DDD principles.

The codebase is structured into four main layers:
1. **Domain (`src/domain/`)**: The core business rules and entities. Very pure, no flutter dependencies.
2. **Infrastructure (`src/infrastructure/`)**: Data fetching, API clients, local storage, DTOs, and Repository implementations.
3. **Application (`src/application/`)**: Use cases and logic that tie domain operations together.
4. **UI (`ui/`)**: Presentation logic (Pages, Widgets, BLoCs, Models). Usually organized by feature as `ui/pages/page_name`.

## 3. The Golden Rules of Dependency
- The **Domain** layer is pure Dart. It **MUST NOT** import any generic Flutter UI libraries (`flutter/material.dart`, etc.) or third-party infrastructure packages.
- The **Infrastructure** depends on the **Domain** layer to implement repository interfaces defined in the domain.
- The **Application** layer depends on the **Domain** layer orchestrating actions via the repository interfaces.
- The **UI** layer depends on the **Application** and **Domain** layers.
- Dependency inversion and injection is coordinated via `get_it` or custom service locators per module.

## 4. Key Technology Stack
- **State Management:** `flutter_bloc`. BLoCs sit inside the UI layer (`ui/pages/feat/bloc/`).
- **Functional Programming & Error Handling:** `fpdart` (`Either`, `Option`). Used extensively for mapping failures and successes from repos.
- **Dependency Injection:** `get_it` for registering singletons, factories, and lazy singletons.
- **Navigation:** `go_router` for structured and deep-linkable declarative routing.
- **Immutability:** `equatable` to enforce value equality across states and domain entities.
