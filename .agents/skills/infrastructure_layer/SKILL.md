---
name: Infrastructure Layer
description: Creating DTOs (Data Transfer Objects), Mappers, and API Data Sources. Connecting with external boundaries.
---

# Infrastructure Layer Skill

This skill sets the rules for the Infrastructure Layer (`lib/src/infrastructure/`) in the Accrue frontend project. The infrastructure layer is the implementation detail corresponding to the rules set by the Domain layer.

## 1. Repositories Implementations
- Implementation files for abstract repositories are located here (e.g., `feature_repository_impl.dart`).
- They must implement the `IFeatureRepository` interfaces defined in the domain layer.
- Ensure any raw `Exception` (e.g., `SocketException`, `DioException`) is caught in the `DataSource` or `Repository` and appropriately mapped and returned as an `Either<Failure, T>`. The UI/BLoC must never deal with raw Dart exceptions thrown by the lower layers.

## 2. DTOs and Mappers
- Network models, JSON serializable classes, and raw database responses do NOT belong in the domain layer.
- Define them here as **DTOs (Data Transfer Objects)** (e.g., `FeatureDto.dart`).
- DTOs heavily utilize `json_serializable` and `freezed` rules.
- DTOs must provide methods or Mappers to transform to and from Domain Entities (e.g., `.toDomain()`, `.fromDomain()`).

## 3. Data Sources
- Segment logic into **RemoteDataSources** (using network packages like `dio` via an encapsulating `accrue_network` package interface) and **LocalDataSources** (using `shared_preferences` or `SQL` via `accrue_storage`).
- Repositories are responsible for orchestrating these data sources, performing caching logic if necessary, and then returning the unified domain entity wrapped cleanly in `Either`.

## 4. Dependency Registration
- Register infrastructure services, data sources, and repositories utilizing get_it in the module-specific injection file (e.g., `module_injection.dart`).
- Prefer defining Lazy Singletons or Factory bindings for data sources and repositories since they generally maintain no state.
