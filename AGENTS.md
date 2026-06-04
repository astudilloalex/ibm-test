# AI Agent Rules & Project Guide: Accrue Frontend

Welcome! As an AI agent working on the `accrue_frontend` project, this file serves as your central index. This repository strictly utilizes **Domain-Driven Design (DDD)** packaged within a **Modular Monolithic** Flutter structure.

## Context and Specialized Skills

Before you modify, refactor, or create any new files in this project, you **MUST** familiarize yourself with the specialized skills located in the `.agents/skills/` directory. These files govern implementation details and act as the absolute source of truth for architectural conformity.

### Index of Skills

1.  **[Supreme Architecture Rules](.agents/skills/supreme_architecture/SKILL.md)**
    *   **When to read:** Whenever starting work on a new feature or when unsure about package scopes.
    *   **What it covers:** The overall monorepo layout (`accounting_module`, `auth_module`, `accrue_core`, etc.), the 4 layers of DDD (`domain`, `infrastructure`, `application`, `ui`), and broad dependency rules.

2.  **[Domain Layer Rules](.agents/skills/domain_layer/SKILL.md)**
    *   **When to read:** When modifying core business logic, creating entities, or writing abstractions.
    *   **What it covers:** Rules for pure-Dart `Entities`, defining repository contracts (`IFeatureRepository`), immutable states (`equatable`), and creating `Failure` domains.

3.  **[Infrastructure Layer Rules](.agents/skills/infrastructure_layer/SKILL.md)**
    *   **When to read:** When implementing network logic, local databases, or serializing data.
    *   **What it covers:** Mapping responses via DTOs (`freezed`, `json_serializable`), providing concrete implementations for the Domain interfaces, and catching low-level exceptions.

4.  **[BLoC State Management](.agents/skills/bloc_state_management/SKILL.md)**
    *   **When to read:** When implementing UI state, events, or linking UI pages to Domain UseCases.
    *   **What it covers:** File naming structures, maintaining functional programming principles using `fpdart` (`Either`, `Option`), handling domain Failures gracefully in states, and strictly decoupling BLoC from Flutter UI specifics like `BuildContext`.

## General Directives for AI
*   **Do not extrapolate:** Stick to the described architectural layers. If the UI needs data from the server, do not call an API directly from the UI. Route the request through `UI -> BLoC -> Application (optional) -> Domain Repository Interface -> Infrastructure Repository Implementation -> Data Source`.
*   **Purity is vital:** Ensure the Domain layer never imports `flutter` libraries or specific network/database libraries.
*   **Errors are values:** Do not rely on try/catch logic bleeding into the UI. Map try/catch data from Infrastructure into `Either<Failure, Success>` classes that transit upward through the BLoC safely.
