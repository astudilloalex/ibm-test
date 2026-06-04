---
name: BLoC State Management
description: Guidelines on how to write Events, States, and BLoCs, including immutable states, error handling with fpdart (Either), and separation of UI from logic.
---

# BLoC State Management Skill

This skill outlines the strict rules and guidelines for using `flutter_bloc` in the `accrue_frontend` project. It must be followed when architecting and implementing feature states.

## 1. File Structure and Naming
All state management logic for a specific feature page must be kept within the `ui/pages/<page_name>/bloc` directory.
- **`<feature>_bloc.dart`**: Contains the BLoC implementation.
- **`<feature>_event.dart`**: Contains the event hierarchy.
- **`<feature>_state.dart`**: Contains the state structure, generally using the `copyWith` pattern.

## 2. Immutability and State Structure
- **ALWAYS** use the `equatable` package. Both States and Events must extend `Equatable`. You must override the `props` getter to correctly test for state changes.
- **States must be a single final class** using the `copyWith` pattern rather than a sealed class with multiple different states (e.g., `LoadingState`, `LoadedState`). Keep a single `<Feature>State` class holding fields like `isLoading`, `error`, `data`, etc. This prevents the loss of partial state when transitioning statuses.
- Initialize default values cleanly in an `.initial` factory or standard constructor.

## 3. Dealing with Errors and Domain Results
The project relies heavily on `fpdart`.
- Repositories return `TaskEither<Failure, T>` or `Future<Either<Failure, T>>`.
- The BLoC must handle both sides of the `Either` monad explicitly, usually using `.fold()` or pattern matching.
- **Failures vs Errors:** Catch and handle low-level exceptions in the infrastructure layer. The BLoC should only ever receive well-defined `Failure` classes from the domain/repository. Map these domain failures to appropriate UI data states, not by throwing.

## 4. UI Separation and Side Effects
- Form submissions and user interactions are dispatched as Events (e.g., `SubmitFormTouched`, `AccountNameChanged`).
- Do not pass UI concepts (`BuildContext`, `Navigator`, etc.) into BLoC events or methods. BLoCs must remain logically pure.
- Navigation/Routing side actions must be handled by `BlocListener` in the UI reacting to specific state changes (e.g., listening to an `isSuccess` flag), rather than the BLoC directly manipulating routing.
