# ==============================================================================
# Antigravity Engineer Suite - Remote One-Click Installer (Download & Install)
# ==============================================================================
# Usage:
#   irm https://raw.githubusercontent.com/<YOUR_USERNAME>/ag-engineer/main/setup.ps1 | iex
# ==============================================================================

param (
    [string]$RepoUrl = "https://github.com/QuangHung/ag-engineer.git",
    [string]$ZipUrl  = "https://github.com/QuangHung/ag-engineer/archive/refs/heads/main.zip"
)

$ErrorActionPreference = "Stop"

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "   Antigravity Engineer Suite - Remote 1-Click Downloader & Installer" -ForegroundColor Cyan
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host ""

$tempDir = Join-Path $env:TEMP "ag-engineer-installer-$([guid]::NewGuid().ToString().Substring(0,8))"
if (Test-Path $tempDir) { Remove-Item -Path $tempDir -Recurse -Force | Out-Null }

Write-Host "[1/3] Downloading latest Antigravity Engineer Suite..." -ForegroundColor Yellow

$downloadedSuccessfully = $false

# Strategy A: Use Git Clone if git is installed
if (Get-Command git -ErrorAction SilentlyContinue) {
    try {
        Write-Host "     + Attempting Git clone from: $RepoUrl" -ForegroundColor Gray
        $null = git clone --depth 1 $RepoUrl $tempDir 2>&1
        if (Test-Path (Join-Path $tempDir "install.ps1")) {
            $downloadedSuccessfully = $true
        }
    } catch {
        Write-Host "     ! Git clone failed, falling back to ZIP download..." -ForegroundColor Yellow
    }
}

# Strategy B: Download ZIP archive if Git failed or is not installed
if (-not $downloadedSuccessfully) {
    try {
        Write-Host "     + Downloading ZIP archive from: $ZipUrl" -ForegroundColor Gray
        $zipFile = Join-Path $env:TEMP "ag-engineer.zip"
        Invoke-WebRequest -Uri $ZipUrl -OutFile $zipFile -UseBasicParsing -ErrorAction Stop
        
        Write-Host "     + Extracting archive..." -ForegroundColor Gray
        Expand-Archive -Path $zipFile -DestinationPath $tempDir -Force
        Remove-Item -Path $zipFile -Force | Out-Null
        
        # Adjust path if extracted into subfolder
        $subFolder = Get-ChildItem -Path $tempDir -Directory | Select-Object -First 1
        if ($subFolder -and (Test-Path (Join-Path $subFolder.FullName "install.ps1"))) {
            $tempDir = $subFolder.FullName
        }
        $downloadedSuccessfully = $true
    } catch {
        Write-Host "     [NOTE] Repository URL is not reachable yet." -ForegroundColor Yellow
        Write-Host "     Make sure to push your repository to GitHub at: $RepoUrl" -ForegroundColor Gray
        return
    }
}

# [2/3] Execute Local Installer
Write-Host ""
Write-Host "[2/3] Running Installer Script..." -ForegroundColor Yellow
$localInstaller = Join-Path $tempDir "install.ps1"

if (Test-Path $localInstaller) {
    & $localInstaller
} else {
    Write-Host "     [ERROR] install.ps1 not found in downloaded package!" -ForegroundColor Red
}

# [3/3] Cleanup
Write-Host ""
Write-Host "[3/3] Cleaning up temporary download files..." -ForegroundColor Yellow
try {
    Remove-Item -Path $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "     + Temp files cleaned up." -ForegroundColor Gray
} catch {
    # Ignore temp cleanup errors
}

Write-Host ""
Write-Host "Done! All skills are ready to use in Antigravity AI." -ForegroundColor Green
