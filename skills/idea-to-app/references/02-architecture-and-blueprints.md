# Phase 2: Architecture & Production Blueprints

*Synthesized from `GoogleCloudPlatform/cloud-solutions` (Enterprise Blueprints), `github/spec-kit` (Technical Plan), and `BMAD-METHOD` (Architect & UX Lenses).*

## 1. Language-Agnostic Stack Selection
Never force a single language. Match the stack to the problem and user preference:
- **Web Fullstack / SaaS**: TypeScript (Next.js / Remix / SvelteKit / Astro) or Python/Go/Rust backend + React/Vue/HTML+HTMX frontend.
- **High-Throughput API / Microservice**: Go, Rust, Python (FastAPI), Node/TypeScript (Fastify/Hono), Java/Kotlin, or C# (.NET).
- **Data / AI / Automation**: Python (FastAPI + Pydantic + Celery/Temporal/workers).
- **CLI / Developer Tool**: Go, Rust, Python, or Node/TypeScript.
- **Mobile / Cross-Platform**: Flutter, React Native / Expo, SwiftUI, or Kotlin.

Document the exact **Language/Version**, **Primary Dependencies**, **Storage**, **Testing Framework**, and **Target Platform** in `plan.md`.

## 2. Topology & Structure Patterns
Choose one explicit layout and document it in `plan.md`:
- **Option 1: Single Project / Modular Monolith** (`src/{domain,services,adapters,cli}/`, `tests/`): Best default for 80% of apps.
- **Option 2: Web App (Frontend + Backend)** (`backend/src/`, `frontend/src/`, `shared/`): When frontend and backend have separate runtimes or deploy targets.
- **Option 3: Monorepo / Multi-Service** (`apps/`, `packages/`, `infra/`): For Track L systems with web, mobile, workers, and shared SDKs.

## 3. Core Blueprint Pillars (Cloud-Solutions Rigor)
Every Track M/L `plan.md` or `ARCHITECTURE.md` must address:
1. **System Diagram**: A Mermaid `flowchart` or `sequenceDiagram` showing actors, frontend, API, workers, and data stores.
2. **Data Model & Ownership**: Entities, primary/foreign keys, indexes, and state transitions.
3. **Interface Contracts**: API endpoints (method, path, request/response schemas, error codes), CLI commands, or event payloads.
4. **Security & Trust Boundaries**:
   - Authentication & authorization model (RBAC/ABAC, session/JWT).
   - Input validation & sanitization at every external boundary.
   - Secrets management (`.env.example` committed, real `.env` gitignored).
5. **Observability & Resilience**:
   - Structured logging (request ID, level, context; never log secrets/PII).
   - Health check endpoint (`/health` or `/ready`) for services.
   - Graceful error handling, timeouts, and retries for external calls.
6. **UX & Accessibility (for Web/App UI)**:
   - Key user flows, loading/empty/error states, responsive layout, keyboard/screen-reader basics.
7. **Deployment & Portability**:
   - Reproducible local setup (`README.md`, optional `Dockerfile` / `docker-compose.yml`).
   - Clear separation of build-time vs runtime config.

## 4. Architecture Decision Records (ADRs)
For major choices (e.g., PostgreSQL vs SQLite, Monolith vs Microservices, Auth provider), record a brief ADR in `plan.md` or `docs/adr/001-<decision>.md`:
- **Context**: What problem/constraint forced a choice?
- **Decision**: What we chose.
- **Consequences / Trade-offs**: What we gain and what we accept.
