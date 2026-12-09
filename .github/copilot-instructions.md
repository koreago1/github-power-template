# Copilot Instructions

Guidance for GitHub Copilot (IDE chat, PR review, and Coding Agent) in this repository.

## Project conventions
- Node.js >= 22, ESM (`"type": "module"`), zero runtime dependencies.
- Source in `src/`, tests in `test/` using the built-in `node:test` runner.
- Keep functions pure and small; export named functions.

## Verify before finishing
```bash
npm run lint
npm test
npm run build
```

## Commits and PRs
- Use Conventional Commits: `feat:`, `fix:`, `docs:`, `ci:`, `chore:`, `refactor:`, `test:`, `security:`.
- PR titles must follow the same format (enforced by CI).
- Link issues with `Closes #123`.

## Workflow security standards (`.github/workflows/`)
- Declare least-privilege `permissions` at workflow or job level.
- Set `timeout-minutes` on every job.
- Use `persist-credentials: false` on `actions/checkout`.
- Never use `pull_request_target` unless strictly required; never check out untrusted PR code with it.
- Never commit secrets; rely on Secret Scanning push protection.
