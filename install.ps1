# ==============================================================================
# Antigravity Engineer Suite & Skills Installer for Windows
# ==============================================================================

$ErrorActionPreference = "Stop"

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "   Antigravity Engineer Suite & Plugin Ecosystem Installer" -ForegroundColor Cyan
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Target Config Directory
$targetConfigDir = Join-Path $env:USERPROFILE ".gemini\config"
$targetPluginsDir = Join-Path $targetConfigDir "plugins"
$targetSkillsDir = Join-Path $targetConfigDir "skills"

Write-Host "[1/3] Checking Antigravity Configuration Directory..." -ForegroundColor Yellow
Write-Host "     Target Path: $targetConfigDir" -ForegroundColor Gray

if (!(Test-Path $targetPluginsDir)) {
    New-Item -ItemType Directory -Force -Path $targetPluginsDir | Out-Null
    Write-Host "     + Created plugins directory." -ForegroundColor Green
}

if (!(Test-Path $targetSkillsDir)) {
    New-Item -ItemType Directory -Force -Path $targetSkillsDir | Out-Null
    Write-Host "     + Created skills directory." -ForegroundColor Green
}

# 2. Copying Assets
$scriptRoot = $PSScriptRoot
if ([string]::IsNullOrEmpty($scriptRoot)) { $scriptRoot = Get-Location }

$srcPlugin = Join-Path $scriptRoot "plugins\antigravity-engineer"
$srcSkills = Join-Path $scriptRoot "skills"

Write-Host ""
Write-Host "[2/3] Installing Plugins & Standalone Skills..." -ForegroundColor Yellow

if (Test-Path $srcPlugin) {
    $destPlugin = Join-Path $targetPluginsDir "antigravity-engineer"
    Copy-Item -Path $srcPlugin -Destination $destPlugin -Recurse -Force
    Write-Host "     [OK] Installed plugin 'antigravity-engineer' (70+ engineering skills)." -ForegroundColor Green
} else {
    Write-Host "     [WARNING] Source plugin directory not found!" -ForegroundColor Red
}

if (Test-Path $srcSkills) {
    Get-ChildItem -Path $srcSkills -Directory | ForEach-Object {
        $skillName = $_.Name
        $destSkillFolder = Join-Path $targetSkillsDir $skillName
        Copy-Item -Path $_.FullName -Destination $destSkillFolder -Recurse -Force
        Write-Host "     [OK] Installed skill '$skillName'." -ForegroundColor Green
    }
}

# 3. Validation & Reporting
Write-Host ""
Write-Host "[3/3] Validating Installed Skills..." -ForegroundColor Yellow

$installedSkills = Get-ChildItem -Path $targetConfigDir -Filter "SKILL.md" -Recurse | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $hasName = $content -match '(?m)^name:\s*(.+)$'
    $nameVal = if ($hasName) { $matches[1].Trim() } else { $_.Directory.Name }
    [PSCustomObject]@{
        SkillName = $nameVal
        Location  = $_.DirectoryName.Replace($targetConfigDir, "~\.gemini\config")
        Status    = "Active"
    }
}

Write-Host ""
Write-Host "==================================================================" -ForegroundColor Green
Write-Host "   SUCCESS: $($installedSkills.Count) Skills installed successfully!" -ForegroundColor Green
Write-Host "==================================================================" -ForegroundColor Green
Write-Host ""
Write-Host "How to use in Antigravity:" -ForegroundColor Cyan
Write-Host " 1. Smart Auto-Trigger: Just ask Antigravity naturally (e.g., 'scan security', 'review code', 'draw architecture diagram')." -ForegroundColor White
Write-Host " 2. Explicit Trigger: Type '/' or '@' in chat to select any skill directly." -ForegroundColor White
Write-Host ""
