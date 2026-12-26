# Phase 3 & 4: Task Decomposition, TDD & Execution

*Synthesized from `obra/superpowers` (Writing Plans, TDD, Systematic Debugging, Subagent-Driven Dev) and `github/spec-kit` (Tasks).*

## 1. Phased Task Breakdown (`tasks.md`)
Structure every implementation plan into clear, dependency-ordered phases:
- **Phase 1: Setup**: Initialize repo, dependencies, linter/formatter, `.env.example`, test runner.
- **Phase 2: Foundational (Blocking Gate)**: Core DB/storage schema, auth/session middleware, config loader, base error/logging utilities. *No User Story work starts until Phase 2 passes.*
- **Phase 3..N: User Story Slices (`[US1]`, `[US2]`...)**:
  - Group tasks by User Story, not by technical layer.
  - Each story ends with an **Independent Test Checkpoint** proving the slice works end-to-end.
  - Mark independent tasks with `[P]` so they can run in parallel.
- **Final Phase: Polish, Docs & Verification**: Edge cases, performance/accessibility pass, `README.md` & `docs/` sync, full test/build verification.

## 2. Bite-Sized Task Anatomy
Each task should specify:
- **Files**: Exact paths to create or modify.
- **Interfaces (`Consumes` / `Produces`)**: Exact function/endpoint/component names and types so parallel implementers or future sessions stay aligned.
- **Verification**: Exact command or check proving the task works.

## 3. Test-Driven Development (Red-Green-Refactor)
For business logic, APIs, and critical UI flows:
1. **RED**: Write a failing test that specifies the exact expected behavior. Run it and confirm it fails for the right reason.
2. **GREEN**: Write the minimal, clean code needed to pass the test.
3. **REFACTOR**: Clean up duplication, improve naming, and re-run tests to confirm they stay green.

## 4. Parallel Execution (Track L / Multi-Module)
When multiple `[P]` tasks touch independent files/modules (e.g., separate API routes, independent UI components, or test suites):
- Dispatch subagents with explicit file ownership, `Consumes`/`Produces` contracts, and verification commands.
- Always review/verify the integrated result yourself after subagents finish.

## 5. Systematic Debugging (4-Phase Root Cause)
When something fails unexpectedly, **never guess-and-patch**:
1. **Reproduce**: Capture the exact failing command, input, stack trace, or browser error.
2. **Isolate**: Narrow down to the exact module, boundary, or state transition.
3. **Hypothesize**: Form a single falsifiable theory for *why* it failed.
4. **Fix & Verify**: Write/update a regression test, apply the minimal fix, and run the full relevant test suite.
