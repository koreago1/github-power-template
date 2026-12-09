# Security Policy

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| latest  | :white_check_mark: |

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub issues.**

Instead, please use GitHub's **Private Vulnerability Reporting** feature under the
**Security > Advisories** tab of this repository.

We will acknowledge your report within 48 hours and keep you updated on triage,
remediation, and coordinated disclosure timelines.

## Automated Security Controls Enabled in This Repository

- **CodeQL SAST** (`codeql.yml`): Weekly & PR-level static analysis for application code and GitHub Actions.
- **Dependabot Alerts & Security Updates** (`dependabot.yml`): Automated vulnerability detection and grouped PR updates.
- **Dependency Review** (`dependency-review.yml`): Blocks vulnerable dependencies on pull requests.
- **Secret Scanning & Push Protection**: Prevents accidental credential commits.
