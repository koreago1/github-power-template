# GitHub Power Template

[![CI](https://github.com/koreago1/github-power-template/actions/workflows/ci.yml/badge.svg)](https://github.com/koreago1/github-power-template/actions/workflows/ci.yml)
[![CodeQL](https://github.com/koreago1/github-power-template/actions/workflows/codeql.yml/badge.svg)](https://github.com/koreago1/github-power-template/actions/workflows/codeql.yml)
[![Pages](https://github.com/koreago1/github-power-template/actions/workflows/pages.yml/badge.svg)](https://github.com/koreago1/github-power-template/actions/workflows/pages.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/koreago1/github-power-template/badge)](https://scorecard.dev/viewer/?uri=github.com/koreago1/github-power-template)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

GitHub의 핵심 자동화·보안·협업 기능을 처음부터 모두 활용할 수 있도록 구성된 표준 템플릿 저장소입니다.

> [!TIP]
> 이 저장소는 **GitHub Template Repository**로 활용할 수 있습니다. 새 프로젝트를 만들 때 GitHub UI의 **Use this template** 버튼 또는 `gh repo create <new-repo> --template koreago1/github-power-template` 명령으로 즉시 복제할 수 있습니다.

## 포함된 GitHub 핵심 기능

| 영역 | 기능 | 설정 위치 |
| :--- | :--- | :--- |
| **CI/CD** | Node 22/24 매트릭스 테스트·빌드, 동시성 취소, Job Summary, `timeout-minutes` | `.github/workflows/ci.yml` |
| **정적 보안 분석** | CodeQL SAST (JS/TS + GitHub Actions 스캔, 주간 스케줄) | `.github/workflows/codeql.yml` |
| **공급망 보안** | PR 의존성 취약점·라이선스 검사 (Dependency Review) | `.github/workflows/dependency-review.yml` |
| **의존성 자동 업데이트** | Dependabot 그룹 업데이트 (npm + github-actions) | `.github/dependabot.yml` |
| **릴리스 자동화** | PR 라벨 기반 Release Drafter + 태그 푸시 자동 릴리스 + `SHA256SUMS.txt` | `.github/workflows/release*.yml` |
| **SLSA 빌드 출처 증명** | `actions/attest-build-provenance`로 릴리스 아티팩트 Attestation 생성 | `.github/workflows/release.yml` |
| **OpenSSF Scorecard** | 주간 공급망 보안 점수 측정 + 코드 스캐닝 SARIF 업로드 | `.github/workflows/scorecard.yml` |
| **PR 자동화** | 변경 경로 기반 자동 라벨링 + Conventional PR 제목 검증 | `.github/workflows/pr-automation.yml` |
| **이슈/PR 위생** | 비활성 이슈·PR 자동 정리 (Stale 관리) | `.github/workflows/stale.yml` |
| **정적 사이트 배포** | `docs/` 폴더 자동 GitHub Pages 배포 | `.github/workflows/pages.yml` |
| **협업 표준화** | YAML Issue Forms, PR 템플릿, CODEOWNERS, Security/Contributing | `.github/` |
| **클라우드 IDE** | GitHub Codespaces (`devcontainer.json` + GitHub CLI 내장) | `.devcontainer/devcontainer.json` |
| **저장소 규칙/보안** | `main` Ruleset(필수 상태 체크 + CodeQL 게이트), 릴리스 태그 보호 Ruleset, Secret Scanning(Push Protection·Validity Checks·Non-Provider Patterns), Discussions, Auto-Merge 원클릭 적용 | `scripts/bootstrap-github-features.ps1` |
| **Copilot 지침** | Copilot 코드 리뷰/에이전트용 저장소 규칙 | `.github/copilot-instructions.md` |

## 워크플로 구조

```mermaid
flowchart LR
  Dev["브랜치 개발 / Codespaces"] --> PR["Pull Request 생성"]
  PR --> Checks["CI + CodeQL + Dependency Review + PR Automation"]
  Checks --> Merge["Squash & Auto-Merge -> main"]
  Merge --> Draft["Release Drafter 초안 자동 갱신"]
  Merge --> Pages["GitHub Pages 자동 배포"]
  Merge --> Tag["v*.*.* 태그 푸시"]
  Tag --> Release["GitHub Release + 아티팩트 배포"]
```

## 빠른 시작

```powershell
# 1. 로컬 검증
npm run lint
npm test
npm run build

# 2. GitHub 저장소 측 설정(Rulesets, 라벨, Discussions, 보안 기능) 원클릭 적용
powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap-github-features.ps1 -Repo "OWNER/REPO" -AsTemplate -EnablePages
```
