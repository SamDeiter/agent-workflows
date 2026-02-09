# Agent Workflows & Config - Central Hub
# migrate-all.ps1 - Clean-install shared agent config to ALL active projects
#
# Usage:
#   .\migrate-all.ps1          # Deploy to all projects (--clean mode)
#   .\migrate-all.ps1 --safe   # Deploy without cleaning (add-only)

param(
    [Parameter(Position = 0)]
    [string]$Flag
)

$Safe = $Flag -eq "--safe"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
if ([string]::IsNullOrEmpty($ScriptDir)) { $ScriptDir = "." }

$GitHubRoot = "C:\Users\Sam Deiter\Documents\GitHub"

# All active projects
$Projects = @(
    "UE5QuestionGenerator",
    "UE5LMSBlueprint",
    "UE5ScenarioTracker",
    "family-household-manager",
    "KitCheck"
)

Write-Host "`n============================================" -ForegroundColor Magenta
Write-Host "  Agent Config Migration - All Projects" -ForegroundColor Magenta
if ($Safe) {
    Write-Host "  Mode: SAFE (add-only, no cleanup)" -ForegroundColor Green
}
else {
    Write-Host "  Mode: CLEAN (backup + fresh deploy)" -ForegroundColor Yellow
}
Write-Host "============================================" -ForegroundColor Magenta

foreach ($Project in $Projects) {
    $ProjectPath = Join-Path $GitHubRoot $Project
    if (Test-Path $ProjectPath) {
        if ($Safe) {
            & "$ScriptDir\install.ps1" $ProjectPath
        }
        else {
            & "$ScriptDir\install.ps1" $ProjectPath "--clean"
        }
    }
    else {
        Write-Host "`n[SKIP] $Project - path not found" -ForegroundColor DarkGray
    }
}

Write-Host "`n============================================" -ForegroundColor Magenta
Write-Host "  Migration Complete!" -ForegroundColor Magenta
Write-Host "  Projects processed: $($Projects.Count)" -ForegroundColor Magenta
Write-Host "============================================`n" -ForegroundColor Magenta
