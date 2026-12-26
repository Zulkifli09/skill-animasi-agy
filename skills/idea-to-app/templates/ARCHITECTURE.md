# System Architecture: [PROJECT_NAME]

> Living architecture blueprint. Keep this synchronized whenever components, data stores, or trust boundaries change.

## 1. High-Level Overview
[Brief description of what the system does, its primary actors, and architectural style (e.g., Modular Monolith, Client-Server SPA + API, Event-Driven).]

## 2. System Topology
```mermaid
flowchart TB
    Client["Web / Mobile / CLI Client"] --> Gateway["API / App Server"]
    Gateway --> Auth["Auth & Session Boundary"]
    Gateway --> Core["Domain Services"]
    Core --> DB[("Primary Database")]
    Core --> Cache[("Cache / Queue (if any)")]
```

## 3. Component Responsibilities
| Component | Responsibility | Location |
| :--- | :--- | :--- |
| [Frontend / UI] | [User interaction, state, validation] | `src/ui/` or `frontend/` |
| [API / Transport] | [Routing, auth middleware, serialization] | `src/api/` or `backend/` |
| [Domain / Core] | [Business rules, invariants] | `src/domain/` |
| [Persistence] | [Repositories, migrations, queries] | `src/db/` |

## 4. Data Flow & Key Sequences
```mermaid
sequenceDiagram
    actor U as User
    participant UI as Client
    participant API as Server
    participant DB as Database
    U->>UI: Perform core action
    UI->>API: Request (validated payload)
    API->>DB: Query / Mutate
    DB-->>API: Result
    API-->>UI: Response (JSON / HTML)
    UI-->>U: Updated state
```

## 5. Security & Trust Boundaries
- **Authentication**: [Mechanism]
- **Authorization**: [Role/ownership checks]
- **Input Validation**: [Schema validation at boundaries]
- **Secrets**: Stored in environment variables; never committed.

## 6. Deployment & Operations
- **Local Dev**: [Command to run locally]
- **Build & Test**: [Commands for CI]
- **Health Check**: [Endpoint or command]
- **Logging**: [Structured log format & key fields]

## 7. Architecture Decision Records (ADRs)
- **ADR-001**: [Decision title] — [Brief rationale and trade-off]
