Write-Host "======================================" -ForegroundColor Cyan
Write-Host " Building LS-Windows Installer (WiX) " -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

# Get the directory of the script
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RootDir   = Split-Path -Parent $ScriptDir

$InstallerFile = Join-Path $RootDir "Installer\LSWindowsInstaller.wxs"
$BuildDir      = Join-Path $RootDir "build"
$OutputFile    = Join-Path $BuildDir "LS-Windows.msi"

# Ensure build folder exists
if (!(Test-Path $BuildDir)) {
    Write-Host "Creating build directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $BuildDir | Out-Null
}

# Check if WiX is installed
if (-not (Get-Command "wix" -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: WiX v4 is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Download: https://wixtoolset.org/releases/"
    exit 1
}

# Build the MSI
Write-Host "Building MSI..." -ForegroundColor Yellow
wix build $InstallerFile -o $OutputFile

if ($LASTEXITCODE -ne 0) {
    Write-Host "Build FAILED!" -ForegroundColor Red
    exit 1
}

Write-Host "Build succeeded!" -ForegroundColor Green
Write-Host "Output: $OutputFile"
