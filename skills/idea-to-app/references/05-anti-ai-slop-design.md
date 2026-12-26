# Anti-AI-Slop UI/UX Design Guide

*Synthesized from `anthropics/skills/frontend-design` and `ui-ux-pro-max`.*

Whenever building a website, web app, or mobile/desktop UI (unless the user explicitly provides a fixed design system or asks for a specific look), **pause and define a concise Design Brief before writing CSS/JSX/HTML**.

## 1. Anti-Slop Rules (What to Avoid by Default)
Avoid generic LLM "cookie-cutter" tropes unless the user's brand/brief specifically calls for them:
- **No generic purple/indigo SaaS gradients** (`indigo-500 -> purple-600`) on white cards as a default crutch.
- **No monotonous `rounded-xl` card grids** with identical padding, soft gray drop-shadows, and filler icons.
- **No "Warm Corporate" cliché** (cream `#F4F1EA` + generic serif + terracotta) or **lazy dark mode** (pure `#000` + harsh neon green) without domain justification.
- **No placeholder/robotic copy** ("Welcome to our platform", "Revolutionize your workflow", "Lorem ipsum", fake 99.9% stats). Write crisp, domain-authentic copy.
- **No unstyled or broken states**: Every data view MUST design **Loading** (skeleton/spinner), **Empty** (clear CTA), and **Error** (actionable retry) states.

## 2. Mandatory Pre-UI Design Brief (5 Lines)
Before writing UI code, lock these 5 decisions:
1. **Aesthetic Direction**: e.g., *Editorial Minimalist*, *High-Density Data Workbench*, *Tactile Brutalist*, *Clean Nordic Utility*, *Playful Studio* — matched to the product's domain.
2. **Color Tokens (3–5 semantic tokens)**:
   - `--bg-canvas`, `--bg-surface`, `--text-primary`, `--text-muted`, `--accent-primary`, `--border-subtle`.
   - Maintain **WCAG AA contrast** (>= 4.5:1 for body text, >= 3:1 for large text/UI controls).
3. **Typography Pairing**: Choose an intentional display + body/mono pairing (avoid raw unstyled system defaults when web fonts are appropriate) with clear scale hierarchy (`h1` -> `h2` -> `body` -> `caption`).
4. **Layout & Spatial Rhythm**: Asymmetric/editorial grid, bento grid, or sidebar+workspace — with consistent spacing scale (`4px/8px` base) and generous breathing room.
5. **Signature Element**: One memorable visual/interactive detail that fits the product (e.g., live command palette, crisp keyboard shortcut hints, tactile status pills, or fluid micro-transition).

## 3. UX & Accessibility Non-Negotiables
- **Responsive by default**: Test/design for both mobile (`375px`) and desktop (`1280px+`) without horizontal overflow.
- **Interactive affordances**: Clear `:hover`, `:focus-visible` (keyboard ring), `:active`, and `:disabled` states.
- **Semantic HTML**: Use `<button>`, `<nav>`, `<main>`, `<label>`, and `alt` attributes properly — never `<div onClick>` for primary actions.
- **Motion discipline**: Subtle, purposeful transitions (`150ms–250ms ease-out`); respect `prefers-reduced-motion`.
