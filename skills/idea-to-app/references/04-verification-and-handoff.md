# Phase 5 & 6: Verification, Code Review & Living Docs

*Synthesized from `obra/superpowers` (Verification Before Completion, Code Review) and `BMAD-METHOD` (QA Gate & Retrospective).*

## 1. The Verification-Before-Completion Gate
Before claiming *any* task, feature, or project is complete:
1. **Identify** the exact commands that prove compilation, linting, tests, and runtime behavior.
2. **Run** the full commands fresh (not from memory or a previous edit).
3. **Read** the complete output and exit codes.
4. **Verify**:
   - Build / Typecheck: exit code `0`, 0 errors.
   - Linter / Formatter: 0 errors.
   - Tests: 100% of reported tests passing (note explicitly if any are mocked or skipped).
   - Live App / UI (`webapp-testing` pattern): Start the dev/prod server and verify in a real browser (Playwright or browser subagent):
     - Key routes render without **console errors** or **uncaught page exceptions**.
     - API/network requests return expected `2xx`/`3xx` statuses (no unexpected `4xx`/`5xx`).
     - Desktop (`1280px`) and mobile (`375px`) viewports have no broken layouts or horizontal overflow.
     - Core P1 user flow works end-to-end (form submit, navigation, state persistence).

## 2. Spec, Design & Security Review Checklist
Review the implementation against `spec.md`, `plan.md`, `CONSTITUTION.md`, [05-anti-ai-slop-design.md](./05-anti-ai-slop-design.md), and [06-security-and-hardening.md](./06-security-and-hardening.md):
- [ ] Every `FR-xxx` in `spec.md` is implemented and testable.
- [ ] Every `SC-xxx` measurable outcome is satisfied or has a clear verification path.
- [ ] Edge cases (empty states, loading states, invalid inputs, auth failures, timeouts) are handled gracefully.
- [ ] UI follows the intentional Design Brief (no generic AI slop, WCAG AA contrast, responsive, keyboard accessible).
- [ ] Security gate passed: input validation at boundaries, parameterized queries, auth/ownership checks, no hardcoded secrets, `.env` gitignored.
- [ ] No duplicated logic across modules; functions are focused and readable.

## 3. Living Documentation Sync
Documentation is part of the deliverable, not an afterthought:
- **`README.md`**: Project overview, prerequisites, quickstart install/run/test commands, environment variables table, and project structure.
- **`docs/ARCHITECTURE.md`**: Updated Mermaid diagram and component responsibilities reflecting the actual built code.
- **`docs/specs/<feature>/tasks.md`**: All completed tasks checked `[x]`; any deferred items or known limitations documented clearly.
- **`CHANGELOG.md`** (optional for Track L): Summary of MVP and subsequent milestones.
