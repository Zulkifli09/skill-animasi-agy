# Idea-to-App (`idea-to-app`) Skill

A unified, language-agnostic Antigravity skill that guides software development from a raw idea to a tested, documented, production-ready website or application.

## Reference Synthesis
This skill combines the strongest engineering practices from six proven skill & architecture frameworks:
1. **[obra/superpowers](https://github.com/obra/superpowers)** — Brainstorming before coding, bite-sized implementation plans, TDD (Red-Green-Refactor), systematic debugging, and *Verification Before Completion*.
2. **[github/spec-kit](https://github.com/github/spec-kit)** — Spec-Driven Development (`CONSTITUTION.md`, `spec.md`, `plan.md`, `tasks.md`) with prioritized, independently testable User Stories.
3. **[bmad-code-org/BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD)** — Adaptive Track Sizing (`S` / `M` / `L`) and multi-role lenses (`Analyst`, `PM`, `UX`, `Architect`, `Developer`, `QA`).
4. **[GoogleCloudPlatform/cloud-solutions](https://github.com/GoogleCloudPlatform/cloud-solutions)** — Production architecture blueprints, Mermaid topology diagrams, security/trust boundaries, observability, and deployment readiness.
5. **Anti-AI-Slop Design (`anthropics/skills/frontend-design` + `ui-ux-pro-max`)** — Pre-UI 5-line Design Brief, intentional color tokens & typography, WCAG AA accessibility, and zero generic template tropes.
6. **WebApp Testing & OWASP Security (`webapp-testing` + `security-and-hardening`)** — Live browser/E2E verification (console/network/responsive checks) and strict boundary security gates.

## Directory Structure
```text
.agents/skills/idea-to-app/
├── SKILL.md                                  # Master 6-phase workflow, Track sizing & Brownfield mode
├── references/
│   ├── 01-discovery-and-specs.md             # Brainstorming, Constitution & Spec guide
│   ├── 02-architecture-and-blueprints.md     # Stack-agnostic architecture & ADRs
│   ├── 03-planning-and-execution.md          # Task slicing, TDD, parallel subagents, debugging
│   ├── 04-verification-and-handoff.md        # Verification gate, live browser QA & doc sync
│   ├── 05-anti-ai-slop-design.md             # Anti-AI-slop UI/UX & Design Brief rules
│   └── 06-security-and-hardening.md          # OWASP boundary, auth, secrets & injection gates
├── templates/
│   ├── ARCHITECTURE.md
│   ├── CONSTITUTION.md
│   ├── PLAN.md
│   ├── SPEC.md
│   └── TASKS.md
└── scripts/
    ├── init-docs.ps1                         # Windows PowerShell docs scaffolder
    └── init-docs.sh                          # Bash docs scaffolder
```

## Alur Kerja End-to-End (6 Fase + Gate)

```text
[Ide / Request]
      │
      ▼
Phase 0: Adaptive Track Sizing (S = Quick | M = Standard App | L = Complex System)
      │
      ▼
Phase 1: Discovery & Spec  ──► Output: docs/CONSTITUTION.md + docs/specs/001-mvp/spec.md
      │  (Gate: User setuju scope & pendekatan)
      ▼
Phase 2: Architecture & Anti-AI-Slop Design Brief
      │  ──► Output: docs/specs/001-mvp/plan.md + docs/ARCHITECTURE.md
      │  (Gate: User setuju stack, arsitektur & visual direction)
      ▼
Phase 3: Task Decomposition
      │  ──► Output: docs/specs/001-mvp/tasks.md (Setup -> Foundation -> US1 MVP -> US2...)
      ▼
Phase 4: Iterative Build & TDD (Red -> Green -> Refactor -> Update checkbox [x])
      │
      ▼
Phase 5: Verification, Security & Live Browser QA
      │  (Gate: Fresh build/lint/test pass + OWASP check + 0 console/network errors)
      ▼
Phase 6: Living Docs Sync & Handoff (README.md + ARCHITECTURE.md sinkron dengan kode)
```

---

## Prompt Siap Pakai di Setiap Fase

> **Catatan**: Anda bisa menjalankan seluruh alur otomatis dalam satu kali jalan, **atau** memanggilnya bertahap per fase menggunakan prompt di bawah ini.

### 🚀 Mode Otomatis (1 Prompt dari Awal sampai Jadi)
```text
Gunakan skill idea-to-app. Saya ingin membangun [website/aplikasi] untuk [jelaskan ide singkat & target user].
Pilih track yang sesuai, mulai dari Phase 1 (tanya jika ada yang belum jelas, lalu buat spec), dan tunggu konfirmasi saya sebelum lanjut ke coding.
```

### Phase 0 & 1 — Discovery, Brainstorming & Spec
```text
[idea-to-app | Phase 1]
Ide saya: [jelaskan ide].
Tolong lakukan Discovery: cek context repo (jika ada), ajukan maksimal 3-5 pertanyaan penting beserta default-nya, bandingkan 2-3 opsi pendekatan, lalu buat docs/CONSTITUTION.md dan docs/specs/001-mvp/spec.md. Jangan coding dulu sebelum spec saya setujui.
```

### Phase 2 — Architecture, Blueprint & Anti-AI-Slop Design Brief
```text
[idea-to-app | Phase 2]
Spec sudah oke. Sekarang rancang arsitektur di docs/specs/001-mvp/plan.md (dan docs/ARCHITECTURE.md jika Track L).
Gunakan stack [sebutkan bahasa/framework, atau tulis: "pilihkan yang paling cocok"].
Untuk UI, buat Design Brief 5-baris dulu (hindari AI slop, tentukan palette token, tipografi, layout, dan 1 signature element) sebelum membuat komponen.
```

### Phase 3 — Task Decomposition (Pemecahan Tugas)
```text
[idea-to-app | Phase 3]
Berdasarkan spec.md dan plan.md, pecah pekerjaan ke docs/specs/001-mvp/tasks.md menjadi fase Setup, Foundational, dan User Story slices (P1 MVP dulu). Tandai tugas paralel dengan [P] dan cantumkan file serta kontrak input/output-nya.
```

### Phase 4 — Iterative Build & TDD
```text
[idea-to-app | Phase 4]
Mulai kerjakan tasks.md secara bertahap (selesaikan Phase 1 Setup & Phase 2 Foundational dulu, lalu User Story 1 MVP).
Terapkan TDD (tulis test gagal -> implementasi minimal -> test pass) dan centang [x] di tasks.md setiap selesai.
```

### Phase 5 — Verification, Security & Live Browser QA
```text
[idea-to-app | Phase 5]
Lakukan verifikasi penuh sebelum selesai:
1. Jalankan build, linter, dan seluruh test suite (tampilkan output asli).
2. Audit keamanan sesuai checklist OWASP (validasi input, auth/ownership, tidak ada secret hardcoded).
3. Untuk web app, jalankan server dan cek di browser (desktop & mobile) pastikan 0 console error dan alur P1 berjalan lancar.
```

### Phase 6 — Living Documentation & Handoff
```text
[idea-to-app | Phase 6]
Sinkronkan README.md (cara install, env vars, run, test) dan docs/ARCHITECTURE.md agar 100% sesuai dengan kode final yang dibangun, lalu berikan ringkasan hasil verifikasi.
```

### 🔧 Prompt Tambahan: Tambah Fitur ke Proyek Lama (Brownfield)
```text
[idea-to-app | Brownfield]
Pelajari codebase dan docs/ yang sudah ada dulu tanpa menimpa CONSTITUTION.md.
Saya ingin menambah fitur baru: [jelaskan fitur]. Buat folder spec baru (misal docs/specs/002-nama-fitur/) lalu ikuti alur Phase 1 -> Phase 6.
```

---

## Usage
Installed in both:
- **Workspace**: `.agents/skills/idea-to-app/`
- **Global**: `~/.gemini/config/skills/idea-to-app/`

Simply start a conversation in any project with a prompt like:
> *"Gunakan skill `idea-to-app`: saya ingin membangun aplikasi [deskripsi ide]..."*
