# dashboard_module

Dashboard feature module for Accrue.

## Scope

This package contains the dashboard feature split by clean architecture layers:

- `src/domain`: business entities, failures, repository contracts and use cases.
- `src/application`: state orchestration and view-model mapping.
- `src/infrastructure`: DTOs, mappers, data sources and repository implementation.
- `ui`: routes, pages and presentational widgets.

## Public API

The package intentionally exports only:

- dependency registration
- route names and route pages

Everything under `src/` remains internal to keep package boundaries explicit.
