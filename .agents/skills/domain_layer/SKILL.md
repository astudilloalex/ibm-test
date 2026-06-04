---
name: Domain Layer
description: Rules for defining core Entities, Value Objects, Failures, and Domain Repository interfaces for the Accrue architecture.
---

# Domain Layer Skill

This skill defines rules for building out the Domain Layer inside a module `lib/src/domain/`.

The domain layer is the heart of the application logic. It holds the entities, the business rules, the errors that can occur, and the interfaces for data persistence.

## 1. No External Architecture Dependencies
- The Domain layer is strictly pure Dart code.
- **DO NOT** import generic Flutter libraries (`package:flutter/material.dart`, `dart:ui`). 
- **DO NOT** import infrastructure details or packages like `dio`, `http`, `shared_preferences`, etc.

## 2. Entities and Value Objects
- Define core domain models as final classes.
- Make them strictly immutable using `equatable` or standard `==` overrides.
- Use `fpdart` features if applicable for complex functional mapping, but standard Dart classes are usually adequate.
- When an entity has a nested, immutable, validatable sub-part (e.g., an EmailAddress, a Password), consider using a formal Value Object pattern returning an `Either<ValueFailure, T>` on construction.

## 3. Repository Interfaces
- Repositories are represented here strictly as abstract interfaces (`abstract class IFeatureRepository`).
- They define the contract for retrieving and persisting entities.
- Method signatures should leverage `fpdart` to enforce explicit error handling. 
  - A standard query method signature: `Future<Either<DomainFailure, List<Entity>>> getEntities();`
  - Action/write signatures might return `Either<DomainFailure, Unit>` using `fpdart`'s `Unit` type to represent success without data.

## 4. Domain Failures
- Don't throw bare exceptions across bounded contexts.
- Create explicit sub-types of a main domain failure sealed class.
- Examples: `ServerFailure`, `NetworkFailure`, `UnauthorizedFailure`, `PermissionDeniedFailure`, or domain-specific ones like `InvalidAccountStateFailure`.
- This ensures the `application` and `ui` layers have an exhaustive, typed list of potential domain failures to handle via pattern matching, usually within `.fold()`.
