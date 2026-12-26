# [PROJECT_NAME] Constitution

> Foundational engineering principles, quality gates, and constraints. This document governs all design, implementation, and review decisions.

## Core Principles

### I. Clarity & Simplicity (YAGNI)
Build only what directly serves validated user stories. Prefer clear, modular code over premature abstractions.

### II. Spec-Driven & Living Documentation
Specifications (`docs/specs/`) and architecture docs (`docs/ARCHITECTURE.md`) are the source of truth and must stay synchronized with code.

### III. Test-First & Verification Gate
- Core business logic and API boundaries must have automated tests.
- No task or feature is marked complete without fresh, passing build/lint/test verification output.

### IV. Security & Boundary Hygiene
- Validate and sanitize all external inputs at system boundaries.
- Never hardcode secrets, tokens, or credentials; use environment variables with `.env.example`.
- Apply least-privilege access control on all protected routes and data.

### V. Observability & Resilience
- Log structured, actionable errors (never swallowing exceptions silently).
- Expose health/readiness checks for services and handle external timeouts gracefully.

## Technical Constraints
- **Target Stack**: [Language / Framework / Runtime]
- **Supported Environments**: [Local / Container / Cloud]
- **Code Style & Linting**: [Formatter / Linter tools]

## Governance
- Any deviation from these principles must be justified in `plan.md` (Complexity Tracking) or an ADR (`docs/adr/`).

**Version**: 1.0.0 | **Created**: [DATE]
