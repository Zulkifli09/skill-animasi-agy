# Phase 1: Discovery, Brainstorming & Specification

*Synthesized from `obra/superpowers` (Brainstorming), `github/spec-kit` (Spec-Driven Development), and `BMAD-METHOD` (Analyst & PM Lenses).*

## 1. Context Recon Before Asking
Before asking the user anything:
- Inspect the workspace root, existing `README.md`, package/dependency manifests (`package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, etc.), and existing `docs/`.
- Never ask questions whose answers already exist in the repo or prompt.

## 2. Targeted Clarification Rules
If the request is open-ended (e.g., *"Build me an app for X"*), ask **at most 3–5 high-leverage questions** grouped cleanly, with a **recommended default** for each so the user can just say "use defaults":
1. **Core User & Goal**: Who uses this, and what is the #1 action they must complete on day 1 (MVP)?
2. **Platform & Stack Preference**: Web app, API, mobile, CLI, or desktop? Any preferred language/framework, or should we pick the best fit?
3. **Data & Auth**: Does it need user accounts/roles and persistent database storage, or is it stateless/local-first?
4. **Scale & Deployment**: Local prototype, single-server/container, or cloud-native?

## 3. Laying Out Approaches
Before writing specs for Track M/L, present **2–3 concrete architectural/product approaches** with:
- **Option A (Recommended — Pragmatic MVP)**: Fastest path to working value, minimal moving parts.
- **Option B (Modular / Scalable)**: Better if multi-tenant, high traffic, or complex integrations are expected early.
- **Option C (Lightweight / Static / Local-first)**: Zero backend overhead if applicable.
State trade-offs clearly (complexity, cost, speed, maintainability) and ask the user to confirm.

## 4. Writing the Constitution (`docs/CONSTITUTION.md`)
Establish 4–6 non-negotiable project rules early:
- **Simplicity & YAGNI**: Build only what serves validated user stories.
- **Testing & Verification**: Required test levels (unit, integration, e2e) and "no completion without fresh test/build output".
- **Code Quality & Modularity**: Clear module boundaries, single responsibility, no silent failures.
- **Security & Privacy**: Input validation at boundaries, no secrets in code, least-privilege auth.
- **Documentation Sync**: Specs and `README.md` update alongside code changes.

## 5. Writing the Feature Spec (`docs/specs/<id>-<slug>/spec.md`)
Focus strictly on **WHAT** and **WHY** (technology-agnostic):
- **User Stories**: Ordered by priority (`P1` = MVP, `P2`, `P3`). Each story MUST be independently testable and deliver standalone value.
- **Acceptance Scenarios**: `Given [initial state], When [action], Then [expected outcome]`.
- **Functional Requirements (`FR-001`, `FR-002`...)**: Concrete, unambiguous system capabilities. Mark unknowns as `[NEEDS CLARIFICATION: ...]`.
- **Edge Cases**: Boundary conditions, empty states, network/auth failures, concurrent edits.
- **Success Criteria (`SC-001`, `SC-002`...)**: Measurable, observable outcomes.
