# Tasks: [FEATURE_NAME]

**Spec**: [spec.md](./spec.md) | **Plan**: [plan.md](./plan.md)

**Legend**: `[P]` = Parallelizable (independent files) | `[US1]` = User Story 1

---

## Phase 1: Setup (Project Initialization)
- [ ] T001 Initialize project structure and dependency manifest per `plan.md`
- [ ] T002 [P] Configure linter, formatter, and test runner
- [ ] T003 [P] Create `.env.example` and configuration loader

## Phase 2: Foundational (Blocking Prerequisites)
> **GATE**: Complete all Phase 2 tasks before starting any User Story slice.
- [ ] T004 Setup storage/database schema and migration/seed mechanism
- [ ] T005 [P] Implement base error handling, structured logging, and health check
- [ ] T006 [P] Implement authentication / session boundary (if required by spec)

**Checkpoint**: Foundation ready and verified.

---

## Phase 3: User Story 1 — [MVP Title] (Priority: P1) 🎯 MVP
**Goal**: [What this slice delivers]
**Independent Test**: [Exact test/command to verify US1]

- [ ] T007 [P] [US1] Write failing tests for [core behavior / endpoint]
- [ ] T008 [US1] Implement domain model & service in `src/...`
- [ ] T009 [US1] Implement API route / UI view in `src/...`
- [ ] T010 [US1] Verify US1 tests pass and manual/browser smoke test succeeds

**Checkpoint**: User Story 1 (MVP) works end-to-end independently.

---

## Phase 4: User Story 2 — [Secondary Title] (Priority: P2)
**Goal**: [What this slice delivers]
**Independent Test**: [Exact test/command to verify US2]

- [ ] T011 [P] [US2] Write failing tests for [US2 behavior]
- [ ] T012 [US2] Implement [US2] logic & UI/API integration
- [ ] T013 [US2] Verify US2 tests pass

---

## Final Phase: Polish, Docs & Verification
- [ ] T014 [P] Handle edge cases, empty/error states, and accessibility pass
- [ ] T015 [P] Sync `README.md` and `docs/ARCHITECTURE.md` with built code
- [ ] T016 Run full build, lint, and test suite — record fresh passing output
