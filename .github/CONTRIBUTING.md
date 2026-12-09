# Contributing Guide

Thank you for contributing! This repository is set up with GitHub's full collaboration and automation toolkit.

## Quick Workflow

1. **Create a branch** from `main`:
   ```bash
   git checkout -b feat/your-feature-name
   ```
2. **Make your changes** and verify locally:
   ```bash
   npm run lint
   npm test
   npm run build
   ```
3. **Commit using Conventional Commits**:
   - `feat: add new capability`
   - `fix: resolve edge-case crash`
   - `docs: update quickstart guide`
   - `ci: improve workflow caching`
   - `chore: clean up configuration`
4. **Open a Pull Request**:
   ```bash
   gh pr create --fill
   ```
5. **Verify automated checks**:
   - CI (Lint, Test, Build across Node 20 & 22)
   - CodeQL Security Scan
   - Dependency Review
   - Conventional PR Title check & Auto-Labeler
6. **Merge with Auto-Merge & Squash**:
   ```bash
   gh pr merge --auto --squash --delete-branch
   ```
