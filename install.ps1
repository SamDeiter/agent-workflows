# Agent Workflows & Config - Central Hub
# install.ps1 - Deploy shared agent config to a project
#
# Usage:
#   .\install.ps1 "C:\path\to\project"          # Add shared files (skip existing)
#   .\install.ps1 "C:\path\to\project" --clean   # Back up existing .agent, deploy fresh

param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$ProjectPath,
    
    [Parameter(Position=1)]
    [string]$Flag
)

$Clean = $Flag -eq "--clean"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
if ([string]::IsNullOrEmpty($ScriptDir)) { $ScriptDir = "." }

# Validate project path
if (!(Test-Path $ProjectPath)) {
    Write-Host "ERROR: Project path not found: $ProjectPath" -ForegroundColor Red
    exit 1
}

$ProjectName = Split-Path $ProjectPath -Leaf
Write-Host "`n==========================================" -ForegroundColor Cyan
Write-Host "  Agent Config Installer" -ForegroundColor Cyan
Write-Host "  Target: $ProjectName" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

$AgentDir = Join-Path $ProjectPath ".agent"
$WorkflowDir = Join-Path $AgentDir "workflows"
$RulesDir = Join-Path $AgentDir "rules"

$FilesCreated = 0
$FilesSkipped = 0

# ── Step 0: Clean mode - back up existing .agent ──
if ($Clean -and (Test-Path $AgentDir)) {
    $DateStamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $BackupDir = Join-Path $ProjectPath ".agent_backup_$DateStamp"
    Write-Host "`n[CLEAN MODE] Backing up existing .agent/ ..." -ForegroundColor Yellow
    Copy-Item -Path $AgentDir -Destination $BackupDir -Recurse -Force
    Write-Host "  Backed up to: .agent_backup_$DateStamp\" -ForegroundColor Yellow
    
    # Count files being backed up
    $BackedUpFiles = (Get-ChildItem $BackupDir -Recurse -File).Count
    Write-Host "  Files backed up: $BackedUpFiles" -ForegroundColor Yellow
    
    # Remove old .agent
    Remove-Item -Path $AgentDir -Recurse -Force
    Write-Host "  Old .agent/ removed" -ForegroundColor Yellow
}

# ── Step 1: Create directories ──
if (!(Test-Path $WorkflowDir)) { New-Item -ItemType Directory -Path $WorkflowDir -Force | Out-Null }
if (!(Test-Path $RulesDir)) { New-Item -ItemType Directory -Path $RulesDir -Force | Out-Null }

# ── Step 2: Deploy workflows ──
Write-Host "`nDeploying Workflows..." -ForegroundColor Green
$WorkflowSrc = Join-Path $ScriptDir ".agent\workflows"
if (Test-Path $WorkflowSrc) {
    Get-ChildItem -Path $WorkflowSrc -Filter "*.md" | ForEach-Object {
        $DestFile = Join-Path $WorkflowDir $_.Name
        if (!(Test-Path $DestFile)) {
            Copy-Item -Path $_.FullName -Destination $DestFile -Force
            Write-Host "  + $($_.Name)" -ForegroundColor Green
            $FilesCreated++
        } else {
            Write-Host "  ~ $($_.Name) (exists, skipped)" -ForegroundColor DarkGray
            $FilesSkipped++
        }
    }
}

# ── Step 3: Deploy rules ──
Write-Host "`nDeploying Rules..." -ForegroundColor Green
$RulesSrc = Join-Path $ScriptDir "rules"
if (Test-Path $RulesSrc) {
    Get-ChildItem -Path $RulesSrc -Filter "*.md" | ForEach-Object {
        $DestFile = Join-Path $RulesDir $_.Name
        if (!(Test-Path $DestFile)) {
            Copy-Item -Path $_.FullName -Destination $DestFile -Force
            Write-Host "  + $($_.Name)" -ForegroundColor Green
            $FilesCreated++
        } else {
            Write-Host "  ~ $($_.Name) (exists, skipped)" -ForegroundColor DarkGray
            $FilesSkipped++
        }
    }
}

# ── Step 4: Deploy global skills (one-time) ──
$GlobalSkillsDir = Join-Path $HOME ".gemini\antigravity\skills"
$SkillsSrc = Join-Path $ScriptDir "skills"
if (Test-Path $SkillsSrc) {
    Write-Host "`nDeploying Global Skills..." -ForegroundColor Green
    if (!(Test-Path $GlobalSkillsDir)) { New-Item -ItemType Directory -Path $GlobalSkillsDir -Force | Out-Null }
    Get-ChildItem -Path $SkillsSrc -Directory | ForEach-Object {
        $DestDir = Join-Path $GlobalSkillsDir $_.Name
        if (!(Test-Path $DestDir)) {
            Copy-Item -Path $_.FullName -Destination $DestDir -Recurse -Force
            Write-Host "  + $($_.Name)/" -ForegroundColor Green
            $FilesCreated++
        } else {
            Write-Host "  ~ $($_.Name)/ (exists, skipped)" -ForegroundColor DarkGray
            $FilesSkipped++
        }
    }
}

# ── Summary ──
Write-Host "`n==========================================" -ForegroundColor Cyan
Write-Host "  Done! $ProjectName" -ForegroundColor Cyan
Write-Host "  Files created: $FilesCreated" -ForegroundColor Green
Write-Host "  Files skipped: $FilesSkipped" -ForegroundColor DarkGray
Write-Host "==========================================" -ForegroundColor Cyan
