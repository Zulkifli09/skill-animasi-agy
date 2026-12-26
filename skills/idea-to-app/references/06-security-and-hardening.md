# Security & Hardening Gate

*Synthesized from OWASP Top-10, `security-and-hardening` skills, and `GoogleCloudPlatform/cloud-solutions`.*

Apply these guardrails across all languages and frameworks before marking any backend, fullstack, or client app complete.

## 1. Secrets & Configuration Hygiene
- **Never hardcode** API keys, JWT secrets, database passwords, or tokens in source files, tests, or client bundles.
- Always provide `.env.example` with dummy placeholder values and ensure `.env` is in `.gitignore`.
- Never expose server-only secrets to client-side code (`NEXT_PUBLIC_*`, `VITE_*`, etc. are public!).

## 2. Input Validation & Injection Prevention
- **Validate at every boundary**: Use schema validation (e.g., Zod, Pydantic, Go `validator`, class-validator) on all HTTP bodies, query params, path params, and CLI args.
- **SQL / NoSQL Injection**: Always use parameterized queries or ORM query builders — never concatenate user input into query strings.
- **XSS / HTML Injection**: Never use `eval()`, `new Function()`, or raw `dangerouslySetInnerHTML` / `v-html` / `innerHTML` with untrusted input without strict sanitization.
- **Command / Path Traversal**: Never pass unsanitized user input to shell commands or file paths (`path.resolve` + prefix check).

## 3. Authentication & Authorization (Prevent IDOR)
- **Never trust client-side checks alone**: Enforce authn/authz on the server for every protected route/mutation.
- **Ownership checks**: When fetching or mutating a resource by ID (`/items/:id`), verify `resource.ownerId === currentUser.id` (or role permission) to prevent IDOR.
- **Passwords & Sessions**: Hash passwords with Argon2id or bcrypt; use `HttpOnly`, `Secure`, `SameSite=Lax/Strict` cookies for sessions.

## 4. API & Network Hardening
- **CORS**: Restrict origins explicitly in production (never wildcard `*` with `credentials: true`).
- **Rate Limiting & Payload Caps**: Bound request body sizes and rate-limit auth/login/OTP/expensive endpoints.
- **Error Responses**: Return safe, generic messages to clients (`400`/`401`/`403`/`404`/`500`) — never leak stack traces, SQL errors, or internal file paths in production responses.
- **Dependency Safety**: Pin or lock dependencies (`package-lock.json`, `uv.lock`, `go.sum`, `Cargo.lock`) and avoid abandoned/suspicious packages.
