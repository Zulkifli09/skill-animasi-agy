# Implementation Plan: [FEATURE_NAME]

**Feature ID**: `[001-feature-slug]` | **Date**: [DATE] | **Spec**: [spec.md](./spec.md)

## Summary
[2–3 sentences summarizing the primary requirement and chosen technical approach.]

## Technical Context (Language-Agnostic)
- **Language / Runtime**: [e.g., TypeScript / Node 22, Python 3.12, Go 1.23, Rust 1.80]
- **Primary Frameworks / Libraries**: [e.g., Next.js, FastAPI, Gin, Flutter]
- **Storage / Database**: [e.g., PostgreSQL, SQLite, Redis, LocalStorage, N/A]
- **Testing Stack**: [e.g., Vitest + Playwright, pytest, go test]
- **Target Platform**: [e.g., Web Browser, Linux Container, CLI, Mobile]
- **Key Constraints**: [e.g., latency, offline support, budget, auth method]

## Architecture & Topology
```mermaid
flowchart LR
    User["User / Client"] --> App["Frontend / UI"]
    App --> API["Backend / Domain API"]
    API --> DB[("Database / Storage")]
```

## Project Structure
```text
# Replace with actual chosen directory layout
src/
├── domain/          # Core business logic & models
├── services/        # Application services / use-cases
├── api/ or ui/      # Interface adapters (HTTP, CLI, UI)
└── lib/             # Shared utilities, config, logging
tests/
├── unit/
└── integration/
```

## Data Model & Interface Contracts
- **Entities**: [Key tables/schemas/types and relationships]
- **Endpoints / Commands / UI Routes**:
  - `METHOD /path` — [Purpose, request/response shape, auth requirement]

## Security, Observability & UX Notes
- **Security**: [Auth mechanism, validation library, CORS/CSRF/rate-limit notes]
- **Observability**: [Logging format, `/health` endpoint]
- **UX States**: [Loading, empty, error, responsive behavior]

## Complexity Tracking *(Only if deviating from Constitution)*
| Deviation | Why Needed | Simpler Alternative Rejected Because |
| :--- | :--- | :--- |
| [e.g., Separate worker queue] | [Async heavy jobs] | [Inline request would time out] |
