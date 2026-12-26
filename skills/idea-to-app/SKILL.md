---
name: idea-to-app
description: >-
  End-to-end, language-agnostic product & engineering skill that guides any raw idea
  into a production-ready website or application with living documentation. Synthesizes
  Superpowers (brainstorming, bite-sized plans, TDD, verification), Spec-Kit (constitution,
  specs, plans, tasks), BMAD-Method (adaptive sizing & multi-role lenses), GCP Cloud
  Solutions (architecture blueprints, security, observability), Frontend-Design / UI-UX
  (anti-AI-slop design discipline), and WebApp-Testing / OWASP Security gates. Use whenever
  the user wants to build a new website/app from an idea, add a feature to an existing
  project, or structure a codebase with complete, maintainable documentation.
---

# Idea-to-App: Unified Engineering & Documentation Workflow

Transform any raw idea into a tested, documented, production-ready website or application — regardless of programming language, framework, or deployment target.

## Core Principles (The Iron Laws)

1. **Think Before Coding**: Never jump into implementation on non-trivial requests without clarifying *who* it is for, *what* problem it solves, and *which* architectural trade-offs apply.
2. **Adaptive Sizing (No Over-Engineering, No Under-Planning)**: Match process depth to project complexity using Tracks `S`, `M`, or `L`.
3. **Spec as Source of Truth**: Keep living documentation (`docs/`) synchronized with code so any developer or AI agent can onboard or resume seamlessly.
4. **Vertical MVP Slicing**: Deliver working, independently testable User Story slices (`P1` MVP first) rather than building horizontal layers in isolation.
5. **Evidence Before Completion**: Never claim a build, test, or feature works without running fresh verification commands and observing passing output.

---

## Step 0: Size the Work (Adaptive Track Selection)

Before creating files, classify the request into one of three tracks and state your choice briefly:

| Track | Scope | Required Artifacts | Execution Mode |
| :--- | :--- | :--- | :--- |
| **Track S (Quick)** | Single-file tool, simple static landing page, small tweak | Inline 5-line design + direct approval | Direct build -> Verify |
| **Track M (Standard App)** | Multi-page web app, API + frontend, CLI/library, standard SaaS MVP | `docs/CONSTITUTION.md`, `docs/specs/001-mvp/{spec,plan,tasks}.md` | Phased build (Setup -> Foundation -> US1..N) -> Verify |
| **Track L (Complex System)** | Multi-service platform, complex domain, auth + payments + async jobs, team scale | Full `docs/` suite + `ARCHITECTURE.md` + ADRs + Contracts + Data Model | Spec -> Plan -> Parallel Subagents / TDD -> Code Review -> Verify |

---

## The 6-Phase Lifecycle

### Phase 1: Discovery & Intent (`Analyst` + `PM` Lens)
*Reference: [references/01-discovery-and-specs.md](./references/01-discovery-and-specs.md)*

1. **Inspect Context First**: If a codebase exists, read key files (`README.md`, package manifests, directory tree) before asking questions. Never ask what the repo already answers.
2. **Clarify Ambiguities**: Ask 1-3 focused questions (with recommended defaults) only for decisions that materially change what gets built (target users, core action, auth/data persistence, deployment target).
3. **Propose 2-3 Approaches**: Briefly compare approaches with trade-offs and recommend one.
4. **Lock the Spec**: For Track M/L, scaffold `docs/` using [scripts/init-docs.ps1](./scripts/init-docs.ps1) (or `.sh`) and write:
   - `docs/CONSTITUTION.md` (from [templates/CONSTITUTION.md](./templates/CONSTITUTION.md))
   - `docs/specs/001-mvp/spec.md` (from [templates/SPEC.md](./templates/SPEC.md))
5. **Gate**: Get user approval on the spec/approach before designing architecture.

### Phase 2: Architecture & Blueprint (`Architect` + `UX` Lens)
*References: [references/02-architecture-and-blueprints.md](./references/02-architecture-and-blueprints.md) | [references/05-anti-ai-slop-design.md](./references/05-anti-ai-slop-design.md) | [references/06-security-and-hardening.md](./references/06-security-and-hardening.md)*

1. **Select Stack & Topology** (Language-Agnostic): Choose the simplest stack that fits the user's constraints (or use the user's preferred language/framework). Document *why* in Technical Context.
2. **Define Design Brief (Anti-AI-Slop)** *(for UI/Web/App)*: Before writing UI code, lock aesthetic direction, 3–5 semantic color tokens, typography pairing, layout rhythm, and 1 signature element — avoiding generic AI templates.
3. **Design System Blueprint**: For Track M/L, produce `docs/specs/001-mvp/plan.md` (from [templates/PLAN.md](./templates/PLAN.md)) and for Track L, `docs/ARCHITECTURE.md` (from [templates/ARCHITECTURE.md](./templates/ARCHITECTURE.md)):
   - System topology & Mermaid diagram
   - Data model / entities & relationships
   - API / UI / CLI interface contracts
   - Security (OWASP boundaries, auth, validation, secrets), Observability (logging, health checks), and UX/Accessibility states
4. **Gate**: Confirm architecture & stack with the user (or proceed if already specified).

> **Brownfield / Existing Project Mode**: If `docs/CONSTITUTION.md` or source code already exists, **never overwrite existing docs**. Increment the feature folder (`docs/specs/002-<feature>/`) and preserve existing project conventions.

### Phase 3: Task Decomposition (`Tech Lead` Lens)
*Reference: [references/03-planning-and-execution.md](./references/03-planning-and-execution.md)*

1. Create `docs/specs/001-mvp/tasks.md` (from [templates/TASKS.md](./templates/TASKS.md)).
2. Organize into strict phases:
   - **Phase 1: Setup** (project init, linter/formatter, env config)
   - **Phase 2: Foundational** (blocking prerequisites: DB/storage, auth middleware, base types, error handling)
   - **Phase 3+: User Story Slices** (`[US1]` P1 MVP, `[US2]` P2, etc.) — each story independently testable!
   - **Final Phase: Polish, Docs & Verification**
3. Mark parallelizable tasks with `[P]` and specify exact file paths and `Consumes`/`Produces` interfaces.

### Phase 4: Iterative Build & TDD (`Developer` Lens)
*Reference: [references/03-planning-and-execution.md](./references/03-planning-and-execution.md)*

1. **Execute Phase-by-Phase**: Complete Setup and Foundational tasks before starting User Story slices.
2. **Test-First Discipline**: Where behavior is testable, write failing tests -> verify fail -> implement minimal code -> verify pass -> refactor.
3. **Systematic Debugging**: If a bug or test failure occurs, follow 4-phase root-cause analysis (Reproduce -> Isolate -> Hypothesize -> Fix & Verify) instead of guessing.
4. **Update Checkboxes**: Mark tasks `[x]` in `tasks.md` as they complete.

### Phase 5: Verification & Review (`QA` + `Reviewer` Lens)
*Reference: [references/04-verification-and-handoff.md](./references/04-verification-and-handoff.md)*

1. **Fresh Verification Gate**: Run full build, typecheck, linter, and test suite. For web apps, verify the live UI/routes (or start dev server and test).
2. **Spec Compliance Check**: Verify every `FR-xxx` and `SC-xxx` in `spec.md` against actual implementation.
3. **Code Quality & Security Check**: No hardcoded secrets, proper input validation, clean error handling, no dead code.

### Phase 6: Living Documentation & Handoff
*Reference: [references/04-verification-and-handoff.md](./references/04-verification-and-handoff.md)*

1. Ensure root `README.md` has accurate setup, run, test, and environment variable instructions.
2. Ensure `docs/ARCHITECTURE.md` and `docs/specs/` match what was actually built (update any deviations).
3. Present a clear summary with verified command outputs, file links, and next-step options.
