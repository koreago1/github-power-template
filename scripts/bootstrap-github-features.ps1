<#
.SYNOPSIS
    Bootstraps GitHub repository-level power features via GitHub CLI (gh).
.DESCRIPTION
    Configures Discussions, Merge settings (squash, auto-merge, auto-delete branches),
    Template status (optional), Vulnerability Alerts, Automated Security Fixes,
    standardized labels, and a `main` branch Repository Ruleset.
.EXAMPLE
    .\bootstrap-github-features.ps1 -Repo "username/my-repo" -AsTemplate
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Repo,

    [switch]$AsTemplate,
    [switch]$EnablePages
)

$ErrorActionPreference = "Continue"

function Invoke-GhCheck {
    param([string]$Label, [scriptblock]$Action)
    Write-Host "`n==> $Label" -ForegroundColor Cyan
    & $Action
    if ($LASTEXITCODE -eq 0) {
        Write-Host "    [OK] $Label" -ForegroundColor Green
    } else {
        Write-Host "    [WARN] $Label returned exit code $LASTEXITCODE (may require public repo or higher plan)" -ForegroundColor Yellow
    }
}

# Verify gh auth
gh auth status | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Error "GitHub CLI is not authenticated. Run 'gh auth login' first."
    exit 1
}

# 1. Core Repository Settings
$repoPatch = @{
    has_issues                = $true
    has_projects              = $true
    has_wiki                  = $true
    has_discussions           = $true
    allow_squash_merge        = $true
    allow_merge_commit        = $false
    allow_rebase_merge        = $true
    allow_auto_merge          = $true
    delete_branch_on_merge    = $true
    allow_update_branch       = $true
    squash_merge_commit_title = "PR_TITLE"
    squash_merge_commit_message = "PR_BODY"
}
if ($AsTemplate) {
    $repoPatch["is_template"] = $true
}
$repoPatchJson = $repoPatch | ConvertTo-Json -Depth 4

Invoke-GhCheck "Configure repository settings (Discussions, Squash/Auto-Merge, Delete Branch on Merge)" {
    $repoPatchJson | gh api -X PATCH "repos/$Repo" --input - | Out-Null
}

# 2. Security Features (Dependabot Alerts + Automated Security Fixes + Secret Scanning)
Invoke-GhCheck "Enable Dependabot vulnerability alerts" {
    gh api -X PUT "repos/$Repo/vulnerability-alerts" | Out-Null
}

Invoke-GhCheck "Enable Dependabot automated security fixes" {
    gh api -X PUT "repos/$Repo/automated-security-fixes" | Out-Null
}

Invoke-GhCheck "Enable Private Vulnerability Reporting" {
    gh api -X PUT "repos/$Repo/private-vulnerability-reporting" | Out-Null
}

Invoke-GhCheck "Enable Secret Scanning & Push Protection (public/GHAS repos)" {
    $secJson = @{
        security_and_analysis = @{
            secret_scanning = @{ status = "enabled" }
            secret_scanning_push_protection = @{ status = "enabled" }
        }
    } | ConvertTo-Json -Depth 4
    $secJson | gh api -X PATCH "repos/$Repo" --input - | Out-Null
}

# 3. Standardized Labels
$labels = @(
    @{ name = "type: feature";    color = "0E8A16"; description = "New feature or enhancement" },
    @{ name = "type: bug";        color = "D73A4A"; description = "Something is broken" },
    @{ name = "type: chore";      color = "FBCA04"; description = "Maintenance, tooling, or refactoring" },
    @{ name = "type: security";   color = "B60205"; description = "Security vulnerability or hardening" },
    @{ name = "area: ci";         color = "1D76DB"; description = "GitHub Actions and CI/CD pipelines" },
    @{ name = "area: docs";       color = "0075CA"; description = "Documentation and guides" },
    @{ name = "area: deps";       color = "5319E7"; description = "Dependency updates (Dependabot)" },
    @{ name = "priority: high";   color = "D93F0B"; description = "High-priority item" },
    @{ name = "priority: medium"; color = "FBCA04"; description = "Medium-priority item" },
    @{ name = "priority: low";    color = "C2E0C6"; description = "Low-priority item" },
    @{ name = "breaking-change";  color = "B60205"; description = "Introduces backwards-incompatible changes" }
)

Invoke-GhCheck "Sync standardized issue & PR labels" {
    foreach ($lbl in $labels) {
        gh label create $lbl.name --repo $Repo --color $lbl.color --description $lbl.description --force | Out-Null
    }
}

# 4. Repository Ruleset for default branch (main)
Invoke-GhCheck "Create/Verify 'Protect main' Repository Ruleset" {
    $existing = gh api "repos/$Repo/rulesets" --jq '.[].name' 2>$null
    if ($existing -contains "Protect main") {
        Write-Host "    Ruleset 'Protect main' already exists; skipping." -ForegroundColor Gray
        $global:LASTEXITCODE = 0
    } else {
        $rulesetJson = @{
            name        = "Protect main"
            target      = "branch"
            enforcement = "active"
            conditions  = @{
                ref_name = @{
                    include = @("~DEFAULT_BRANCH")
                    exclude = @()
                }
            }
            rules       = @(
                @{ type = "deletion" },
                @{ type = "non_fast_forward" },
                @{ type = "required_linear_history" },
                @{
                    type       = "pull_request"
                    parameters = @{
                        dismiss_stale_reviews_on_push     = $true
                        require_code_owner_review         = $false
                        require_last_push_approval        = $false
                        required_approving_review_count   = 0
                        required_review_thread_resolution = $true
                    }
                }
            )
        } | ConvertTo-Json -Depth 6
        $rulesetJson | gh api -X POST "repos/$Repo/rulesets" --input - | Out-Null
    }
}

# 5. Optional: Enable GitHub Pages via GitHub Actions
if ($EnablePages) {
    Invoke-GhCheck "Enable GitHub Pages (GitHub Actions source)" {
        $pagesJson = @{ build_type = "workflow" } | ConvertTo-Json
        $pagesJson | gh api -X POST "repos/$Repo/pages" --input - | Out-Null
    }
}

Write-Host "`nGitHub power features bootstrap completed for $Repo!" -ForegroundColor Green
